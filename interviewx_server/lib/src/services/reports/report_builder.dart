import '../../generated/protocol.dart';
import '../ai/json_utils.dart';
import '../ai/llm_client.dart';

class ScoredAnswer {
  final InterviewQuestion question;
  final AnswerEvaluation evaluation;
  const ScoredAnswer(this.question, this.evaluation);
}

class ReportStats {
  final double overall;
  final double? technical;
  final double? hr;
  final double communication;
  final Map<String, double> topics;
  final Map<String, double> dimensions;
  const ReportStats({
    required this.overall,
    required this.technical,
    required this.hr,
    required this.communication,
    required this.topics,
    required this.dimensions,
  });
}

class Narrative {
  final String summary;
  final List<String> strengths;
  final List<String> weaknesses;
  final List<String> recommendations;
  const Narrative(this.summary, this.strengths, this.weaknesses, this.recommendations);
}

/// Report numbers and the fallback summary. Everything here is calculated from
/// the stored evaluations, so the figures never depend on a model's wording.
class ReportBuilder {
  static const dimensionLabels = <String, String>{
    'relevance': 'Relevance',
    'technicalAccuracy': 'Technical accuracy',
    'completeness': 'Completeness',
    'clarity': 'Clarity',
    'communication': 'Communication',
    'problemSolving': 'Problem solving',
  };

  static double round1(double v) => (v * 10).round() / 10;

  static double _mean(Iterable<num> values) =>
      values.fold<double>(0, (a, b) => a + b) / values.length;

  static bool isTechnical(QuestionCategory c) =>
      c == QuestionCategory.technical || c == QuestionCategory.coding;

  static bool isPeople(QuestionCategory c) =>
      c == QuestionCategory.hr || c == QuestionCategory.behavioral;

  /// Mean of each dimension over the answers it applies to.
  static Map<String, double> dimensionAverages(Iterable<AnswerEvaluation> evals) {
    final byKey = <String, List<int>>{};
    void add(String k, int? v) {
      if (v != null) byKey.putIfAbsent(k, () => []).add(v);
    }

    for (final e in evals) {
      add('relevance', e.relevance);
      add('technicalAccuracy', e.technicalAccuracy);
      add('completeness', e.completeness);
      add('clarity', e.clarity);
      add('communication', e.communication);
      add('problemSolving', e.problemSolving);
    }
    return {
      for (final k in dimensionLabels.keys)
        if (byKey[k] != null) k: round1(_mean(byKey[k]!)),
    };
  }

  static String topicOf(InterviewQuestion q) {
    final t = q.topic?.trim();
    final key = (t == null || t.isEmpty) ? q.category.name : t;
    return key.length > 60 ? key.substring(0, 60) : key;
  }

  static ReportStats stats(List<ScoredAnswer> scored) {
    assert(scored.isNotEmpty);
    double? meanOf(bool Function(QuestionCategory) test) {
      final xs = scored.where((s) => test(s.question.category));
      return xs.isEmpty ? null : round1(_mean(xs.map((s) => s.evaluation.overallScore)));
    }

    final byTopic = <String, List<double>>{};
    for (final s in scored) {
      byTopic.putIfAbsent(topicOf(s.question), () => []).add(s.evaluation.overallScore);
    }
    return ReportStats(
      overall: round1(_mean(scored.map((s) => s.evaluation.overallScore))),
      technical: meanOf(isTechnical),
      hr: meanOf(isPeople),
      communication:
          round1(_mean(scored.map((s) => s.evaluation.communication))),
      topics: {for (final e in byTopic.entries) e.key: round1(_mean(e.value))},
      dimensions: dimensionAverages(scored.map((s) => s.evaluation)),
    );
  }

  /// One short line per answered question, for the summary prompt.
  static List<String> perQuestionLines(List<ScoredAnswer> scored) => [
        for (var i = 0; i < scored.length; i++)
          '${i + 1}. [${scored[i].question.category.name}] ${topicOf(scored[i].question)}: '
              '${scored[i].evaluation.overallScore.round()}/100'
              '${scored[i].evaluation.missingConcepts.isEmpty ? '' : '; missed: ${scored[i].evaluation.missingConcepts.take(2).join(', ')}'}',
      ];

  // ------------------------------------------------------------- narrative

  /// Used when no model summary is available. Built only from the scores and
  /// the evaluations' own lists, and labelled "computed" wherever it is shown.
  static Narrative computedNarrative(
    ReportStats stats,
    List<AnswerEvaluation> evals, {
    required int answered,
    required int total,
  }) {
    final summary = 'You answered $answered of $total questions with an average score of '
        '${stats.overall.toStringAsFixed(1)} out of 100. This summary was calculated from '
        'your per-answer scores, not written by an AI.';

    String dim(MapEntry<String, double> e) =>
        '${dimensionLabels[e.key]} (average ${e.value.round()})';
    final dims = stats.dimensions.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final topics = stats.topics.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final strengths = [
      for (final e in dims.where((e) => e.value >= 70).take(3)) dim(e),
      for (final e in topics.where((e) => e.value >= 70).take(2))
        'Strong on ${e.key} (average ${e.value.round()})',
    ];
    final weaknesses = [
      for (final e in dims.reversed.where((e) => e.value < 60).take(3)) dim(e),
      for (final e in topics.reversed.where((e) => e.value < 60).take(2))
        'Weaker on ${e.key} (average ${e.value.round()})',
    ];

    List<String> topFrequent(Iterable<String> items, int n) {
      final counts = <String, int>{};
      for (final i in items) {
        counts[i] = (counts[i] ?? 0) + 1;
      }
      final sorted = counts.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
      return sorted.take(n).map((e) => e.key).toList();
    }

    final recommendations = [
      for (final t in topFrequent(evals.expand((e) => e.studyTopics), 4)) 'Study $t',
      for (final c in topFrequent(evals.expand((e) => e.missingConcepts), 3))
        'Review $c',
    ];
    if (recommendations.isEmpty) {
      recommendations.add('Practise another interview to see how your scores change.');
    }
    return Narrative(summary, strengths, weaknesses, recommendations);
  }

  /// Validates a model-written summary. Public for testing.
  static Narrative parseNarrative(String reply) {
    final json = extractJsonObject(reply);
    final summary = cleanModelText(json['summary'], maxLength: 900);
    if (summary.isEmpty) {
      throw const LlmException('badResponse', 'The summary was empty.');
    }
    List<String> list(Object? raw, int max) {
      if (raw is! List) return const [];
      final out = <String>[];
      for (final i in raw) {
        final t = cleanModelText(i, maxLength: 220);
        if (t.isNotEmpty && !out.contains(t)) out.add(t);
        if (out.length >= max) break;
      }
      return out;
    }

    return Narrative(
      summary,
      list(json['strengths'], 5),
      list(json['weaknesses'], 5),
      list(json['recommendations'], 6),
    );
  }
}
