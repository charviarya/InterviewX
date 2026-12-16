import 'dart:convert';

import 'package:serverpod/serverpod.dart' show UuidValue;
import 'package:test/test.dart';

import 'package:interviewx_server/src/generated/protocol.dart';
import 'package:interviewx_server/src/services/ai/llm_client.dart';
import 'package:interviewx_server/src/services/reports/evaluation_parser.dart';
import 'package:interviewx_server/src/services/reports/report_builder.dart';

final owner = UuidValue.fromString('00000000-0000-4000-8000-000000000001');

String evalJson({
  Object? relevance = 80,
  Object? accuracy = 70,
  Object? completeness = 60,
  Object? clarity = 90,
  Object? communication = 75,
  Object? solving = 50,
  String basis = 'Covers the idea but misses detail.',
  String feedback = 'Good start; add examples.',
  Map<String, Object?>? star,
  String improved = 'A fuller answer.',
}) =>
    jsonEncode({
      'scores': {
        'relevance': relevance,
        'technicalAccuracy': accuracy,
        'completeness': completeness,
        'clarity': clarity,
        'communication': communication,
        'problemSolving': solving,
      },
      'basis': basis,
      'feedback': feedback,
      'positives': ['Clear definition'],
      'missingConcepts': ['Inheritance', 'Inheritance', 'Polymorphism'],
      'mistakes': [],
      'suggestions': ['Give an example'],
      'improvedAnswer': improved,
      'studyTopics': ['OOP'],
      'star': ?star,
    });

const fullAnswer = 'Objects bundle data and behaviour, and classes define them.';

ParsedEvaluation parse(String reply,
        {QuestionCategory category = QuestionCategory.technical,
        String answer = fullAnswer}) =>
    EvaluationParser.parse(reply, category: category, answer: answer);

AnswerEvaluation eval(double overall,
        {int communication = 70, int? accuracy = 70, List<String> study = const [], List<String> missing = const []}) =>
    AnswerEvaluation(
      authUserId: owner,
      interviewId: 1,
      answerId: 1,
      relevance: 70,
      technicalAccuracy: accuracy,
      completeness: 70,
      clarity: 70,
      communication: communication,
      problemSolving: null,
      overallScore: overall,
      scoreRationale: 'x',
      feedback: 'x',
      positives: const [],
      missingConcepts: missing,
      mistakes: const [],
      suggestions: const [],
      improvedAnswer: 'x',
      studyTopics: study,
      source: ContentSource.ai,
    );

InterviewQuestion question(QuestionCategory c, String topic) => InterviewQuestion(
      authUserId: owner,
      interviewId: 1,
      orderIndex: 0,
      category: c,
      topic: topic,
      text: 'Question?',
      source: ContentSource.questionBank,
      isFollowUp: false,
    );

void main() {
  group('overall score formula', () {
    test('is the weighted average of the six dimensions', () {
      // 80*.20 + 70*.25 + 60*.20 + 90*.10 + 75*.10 + 50*.15 = 69.5
      expect(
        EvaluationParser.overallOf(
            relevance: 80,
            technicalAccuracy: 70,
            completeness: 60,
            clarity: 90,
            communication: 75,
            problemSolving: 50),
        69.5,
      );
    });

    test('re-weights over the dimensions that apply', () {
      // HR answer: no accuracy, no problem solving. Weights .20 .20 .10 .10 = .60
      // (80*.20 + 60*.20 + 90*.10 + 75*.10) / .60 = 44.5 / .60 = 74.2
      expect(
        EvaluationParser.overallOf(
            relevance: 80, completeness: 60, clarity: 90, communication: 75),
        74.2,
      );
    });

    test('equal scores give that same score', () {
      expect(
        EvaluationParser.overallOf(
            relevance: 63,
            technicalAccuracy: 63,
            completeness: 63,
            clarity: 63,
            communication: 63,
            problemSolving: 63),
        63.0,
      );
    });

    test('weights add up to one', () {
      expect(EvaluationParser.weights.values.reduce((a, b) => a + b), closeTo(1.0, 1e-9));
    });
  });

  group('EvaluationParser', () {
    test('reads a valid technical evaluation and computes the overall itself', () {
      final e = parse(evalJson());
      expect(e.relevance, 80);
      expect(e.technicalAccuracy, 70);
      expect(e.overall, 69.5);
      expect(e.basis, contains('misses detail'));
      expect(e.improvedAnswer, 'A fuller answer.');
      expect(e.star, isNull);
      expect(e.capped, isFalse);
    });

    test('ignores an overall score the model made up', () {
      final j = jsonDecode(evalJson()) as Map<String, dynamic>;
      j['overall'] = 99;
      j['overallScore'] = 99;
      expect(parse(jsonEncode(j)).overall, 69.5);
    });

    test('clamps out-of-range scores and rounds decimals', () {
      final e = parse(evalJson(relevance: 140, clarity: -5, completeness: 59.6));
      expect(e.relevance, 100);
      expect(e.clarity, 0);
      expect(e.completeness, 60);
    });

    test('removes duplicate list items', () {
      expect(parse(evalJson()).missingConcepts, ['Inheritance', 'Polymorphism']);
    });

    test('accepts fenced JSON and surrounding prose', () {
      final e = parse('Here you go:\n```json\n${evalJson()}\n```');
      expect(e.relevance, 80);
    });

    test('rejects a missing or non-numeric required score', () {
      expect(() => parse(evalJson(relevance: null)), throwsA(isA<LlmException>()));
      expect(() => parse(evalJson(clarity: 'high')), throwsA(isA<LlmException>()));
    });

    test('technical questions require technicalAccuracy; coding also problemSolving', () {
      expect(() => parse(evalJson(accuracy: null)), throwsA(isA<LlmException>()));
      expect(() => parse(evalJson(solving: null), category: QuestionCategory.coding),
          throwsA(isA<LlmException>()));
      // A technical question may leave problem solving out.
      expect(parse(evalJson(solving: null)).problemSolving, isNull);
    });

    test('rejects a reply with no scores, explanation or improved answer', () {
      expect(() => parse('{"basis":"x"}'), throwsA(isA<LlmException>()));
      expect(() => parse(evalJson(basis: '')), throwsA(isA<LlmException>()));
      expect(() => parse(evalJson(improved: '')), throwsA(isA<LlmException>()));
      expect(() => parse('not json at all'), throwsA(isA<LlmException>()));
    });

    test('HR answers drop accuracy and problem solving even if the model gave them', () {
      final e = parse(
        evalJson(star: {'situation': 2, 'task': 1, 'action': 2, 'result': 0, 'feedback': 'Add the outcome.'}),
        category: QuestionCategory.hr,
      );
      expect(e.technicalAccuracy, isNull);
      expect(e.problemSolving, isNull);
      expect(e.star, isNotNull);
      expect(e.star!.situation, 2);
      expect(e.star!.result, 0);
      expect(e.star!.feedback, 'Add the outcome.');
      // Re-weighted over four dimensions: (80*.2 + 60*.2 + 90*.1 + 75*.1)/.6
      expect(e.overall, 74.2);
    });

    test('STAR parts are clamped to 0-2 and ignored when incomplete', () {
      final clamped = parse(
        evalJson(star: {'situation': 9, 'task': -1, 'action': 1, 'result': 2}),
        category: QuestionCategory.behavioral,
      );
      expect(clamped.star!.situation, 2);
      expect(clamped.star!.task, 0);

      final partial = parse(
        evalJson(star: {'situation': 1, 'task': 1}),
        category: QuestionCategory.behavioral,
      );
      expect(partial.star, isNull);
    });

    test('technical questions never carry STAR data', () {
      final e = parse(evalJson(star: {'situation': 2, 'task': 2, 'action': 2, 'result': 2}));
      expect(e.star, isNull);
    });

    test('a very short answer is capped and says so', () {
      final e = parse(evalJson(relevance: 95, accuracy: 90, completeness: 90, clarity: 95, communication: 95, solving: 90),
          answer: 'idk');
      // "idk" is one word, below the 3-word minimum.
      expect(e.capped, isTrue);
      expect(e.relevance, EvaluationParser.cappedScore);
      expect(e.technicalAccuracy, EvaluationParser.cappedScore);
      expect(e.overall, lessThanOrEqualTo(EvaluationParser.cappedScore.toDouble()));
      expect(e.basis, contains('capped'));
    });

    test('an answer of exactly the minimum length is not capped', () {
      final e = parse(evalJson(), answer: 'It hides state');
      expect(e.capped, isFalse);
      expect(e.relevance, 80);
    });

    test('word count ignores extra whitespace', () {
      expect(EvaluationParser.wordCount('  one   two\nthree  '), 3);
      expect(EvaluationParser.wordCount('   '), 0);
    });
  });

  group('ReportBuilder statistics', () {
    final scored = [
      ScoredAnswer(question(QuestionCategory.technical, 'DBMS'), eval(80)),
      ScoredAnswer(question(QuestionCategory.technical, 'DBMS'), eval(60)),
      ScoredAnswer(question(QuestionCategory.coding, 'Arrays'), eval(40)),
      ScoredAnswer(question(QuestionCategory.hr, 'Self'), eval(90, communication: 90, accuracy: null)),
    ];

    test('overall, technical and HR means', () {
      final s = ReportBuilder.stats(scored);
      expect(s.overall, 67.5); // (80+60+40+90)/4
      expect(s.technical, 60.0); // (80+60+40)/3
      expect(s.hr, 90.0);
    });

    test('technical and HR are null when that kind was not asked', () {
      final s = ReportBuilder.stats([ScoredAnswer(question(QuestionCategory.hr, 'Self'), eval(70))]);
      expect(s.technical, isNull);
      expect(s.hr, 70.0);
    });

    test('topic scores average per topic', () {
      final s = ReportBuilder.stats(scored);
      expect(s.topics['DBMS'], 70.0);
      expect(s.topics['Arrays'], 40.0);
      expect(s.topics['Self'], 90.0);
    });

    test('dimension averages skip answers where the dimension does not apply', () {
      final avg = ReportBuilder.dimensionAverages(scored.map((s) => s.evaluation));
      expect(avg['technicalAccuracy'], 70.0); // three answers, the HR one has none
      expect(avg.containsKey('problemSolving'), isFalse);
      expect(avg['communication'], 75.0); // (70+70+70+90)/4
    });
  });

  group('ReportBuilder narrative', () {
    test('computed summary is honest about where it came from', () {
      final scored = [
        ScoredAnswer(question(QuestionCategory.technical, 'DBMS'), eval(85, study: ['Indexes'], missing: ['B-trees'])),
        ScoredAnswer(question(QuestionCategory.technical, 'OS'), eval(35, study: ['Indexes', 'Scheduling'])),
      ];
      final stats = ReportBuilder.stats(scored);
      final n = ReportBuilder.computedNarrative(stats, scored.map((s) => s.evaluation).toList(),
          answered: 2, total: 3);
      expect(n.summary, contains('2 of 3'));
      expect(n.summary, contains('not written by an AI'));
      expect(n.strengths.join(' '), contains('DBMS'));
      expect(n.weaknesses.join(' '), contains('OS'));
      expect(n.recommendations.first, 'Study Indexes'); // most frequent first
      expect(n.recommendations, contains('Review B-trees'));
    });

    test('always offers at least one recommendation', () {
      final scored = [ScoredAnswer(question(QuestionCategory.technical, 'DBMS'), eval(70))];
      final n = ReportBuilder.computedNarrative(
          ReportBuilder.stats(scored), [scored.single.evaluation],
          answered: 1, total: 1);
      expect(n.recommendations, isNotEmpty);
    });

    test('parseNarrative validates the model summary', () {
      final n = ReportBuilder.parseNarrative(jsonEncode({
        'summary': 'A solid start.',
        'strengths': ['Clear', 'Clear'],
        'weaknesses': ['Depth'],
        'recommendations': ['Practise SQL'],
      }));
      expect(n.summary, 'A solid start.');
      expect(n.strengths, ['Clear']);
      expect(() => ReportBuilder.parseNarrative('{"summary":""}'), throwsA(isA<LlmException>()));
      expect(() => ReportBuilder.parseNarrative('nope'), throwsA(isA<LlmException>()));
    });
  });
}
