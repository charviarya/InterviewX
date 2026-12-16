import '../../generated/protocol.dart';
import '../ai/evaluation_prompts.dart';
import '../ai/json_utils.dart';
import '../ai/llm_client.dart';

class ParsedStar {
  final int situation, task, action, result;
  final String? feedback;
  const ParsedStar(this.situation, this.task, this.action, this.result, this.feedback);
}

/// A model's evaluation after it has been checked, clamped and cleaned.
class ParsedEvaluation {
  final int relevance;
  final int? technicalAccuracy;
  final int completeness;
  final int clarity;
  final int communication;
  final int? problemSolving;
  final double overall;
  final String basis;
  final String feedback;
  final List<String> positives;
  final List<String> missingConcepts;
  final List<String> mistakes;
  final List<String> suggestions;
  final String improvedAnswer;
  final List<String> studyTopics;
  final ParsedStar? star;

  /// True when the answer was too short to assess and the scores were capped.
  final bool capped;

  const ParsedEvaluation({
    required this.relevance,
    required this.technicalAccuracy,
    required this.completeness,
    required this.clarity,
    required this.communication,
    required this.problemSolving,
    required this.overall,
    required this.basis,
    required this.feedback,
    required this.positives,
    required this.missingConcepts,
    required this.mistakes,
    required this.suggestions,
    required this.improvedAnswer,
    required this.studyTopics,
    required this.star,
    required this.capped,
  });
}

/// Validates the model's evaluation and calculates the overall score here,
/// so the number a user sees follows a fixed formula and not the model's mood.
class EvaluationParser {
  /// Weight of each dimension in the overall answer score. Dimensions that do
  /// not apply to a question are left out and the rest are re-weighted.
  static const weights = <String, double>{
    'relevance': 0.20,
    'technicalAccuracy': 0.25,
    'completeness': 0.20,
    'clarity': 0.10,
    'communication': 0.10,
    'problemSolving': 0.15,
  };

  /// Answers shorter than this are too thin to assess.
  static const minWords = 3;

  /// The most a dimension can score for an answer shorter than [minWords].
  static const cappedScore = 15;

  static int wordCount(String text) =>
      text.trim().isEmpty ? 0 : text.trim().split(RegExp(r'\s+')).length;

  /// Weighted average of the dimensions that apply, rounded to one decimal.
  static double overallOf({
    required int relevance,
    int? technicalAccuracy,
    required int completeness,
    required int clarity,
    required int communication,
    int? problemSolving,
  }) {
    final parts = <String, int?>{
      'relevance': relevance,
      'technicalAccuracy': technicalAccuracy,
      'completeness': completeness,
      'clarity': clarity,
      'communication': communication,
      'problemSolving': problemSolving,
    };
    var total = 0.0, weightSum = 0.0;
    parts.forEach((k, v) {
      if (v == null) return;
      total += v * weights[k]!;
      weightSum += weights[k]!;
    });
    return (total / weightSum * 10).round() / 10;
  }

  static ParsedEvaluation parse(
    String reply, {
    required QuestionCategory category,
    required String answer,
  }) {
    final json = extractJsonObject(reply);
    final scores = json['scores'];
    if (scores is! Map) _bad('The evaluation had no scores.');

    final people = EvaluationPrompts.isPeopleQuestion(category);
    final needsAccuracy =
        category == QuestionCategory.technical || category == QuestionCategory.coding;
    final needsProblemSolving = category == QuestionCategory.coding;

    int? score(String key, {required bool required}) {
      final v = scores[key];
      if (v == null) {
        if (required) _bad('The evaluation was missing "$key".');
        return null;
      }
      if (v is! num) _bad('"$key" was not a number.');
      return v.round().clamp(0, 100).toInt();
    }

    var relevance = score('relevance', required: true)!;
    var completeness = score('completeness', required: true)!;
    var clarity = score('clarity', required: true)!;
    var communication = score('communication', required: true)!;
    // Not applicable to HR and behavioural questions whatever the model says.
    int? accuracy =
        people ? null : score('technicalAccuracy', required: needsAccuracy);
    int? solving =
        people ? null : score('problemSolving', required: needsProblemSolving);

    final capped = wordCount(answer) < minWords;
    if (capped) {
      int cap(int v) => v > cappedScore ? cappedScore : v;
      relevance = cap(relevance);
      completeness = cap(completeness);
      clarity = cap(clarity);
      communication = cap(communication);
      if (accuracy != null) accuracy = cap(accuracy);
      if (solving != null) solving = cap(solving);
    }

    var basis = cleanModelText(json['basis'], maxLength: 500);
    final feedback = cleanModelText(json['feedback'], maxLength: 700);
    if (basis.isEmpty || feedback.isEmpty) {
      _bad('The evaluation had no explanation.');
    }
    if (capped) {
      basis = '$basis (Scores were capped because the answer was too short to assess.)';
    }
    final improved = cleanModelText(json['improvedAnswer'], maxLength: 1500);
    if (improved.isEmpty) _bad('The evaluation had no improved answer.');

    return ParsedEvaluation(
      relevance: relevance,
      technicalAccuracy: accuracy,
      completeness: completeness,
      clarity: clarity,
      communication: communication,
      problemSolving: solving,
      overall: overallOf(
        relevance: relevance,
        technicalAccuracy: accuracy,
        completeness: completeness,
        clarity: clarity,
        communication: communication,
        problemSolving: solving,
      ),
      basis: basis,
      feedback: feedback,
      positives: _list(json['positives'], 6, 220),
      missingConcepts: _list(json['missingConcepts'], 8, 120),
      mistakes: _list(json['mistakes'], 6, 220),
      suggestions: _list(json['suggestions'], 6, 220),
      improvedAnswer: improved,
      studyTopics: _list(json['studyTopics'], 5, 80),
      star: people ? _star(json['star']) : null,
      capped: capped,
    );
  }

  static ParsedStar? _star(Object? raw) {
    if (raw is! Map) return null;
    int? part(String k) {
      final v = raw[k];
      return v is num ? v.round().clamp(0, 2).toInt() : null;
    }

    final s = part('situation'), t = part('task'), a = part('action'), r = part('result');
    if (s == null || t == null || a == null || r == null) return null;
    final fb = cleanModelText(raw['feedback'], maxLength: 400);
    return ParsedStar(s, t, a, r, fb.isEmpty ? null : fb);
  }

  static List<String> _list(Object? raw, int maxItems, int maxLength) {
    if (raw is! List) return const [];
    final out = <String>[];
    for (final item in raw) {
      final t = cleanModelText(item, maxLength: maxLength);
      if (t.isNotEmpty && !out.contains(t)) out.add(t);
      if (out.length >= maxItems) break;
    }
    return out;
  }

  static Never _bad(String message) => throw LlmException('badResponse', message);
}
