import '../../generated/protocol.dart';
import 'prompts.dart';

/// Prompts for scoring answers and writing the final report.
///
/// The rubric is spelled out so scores mean the same thing every time, and the
/// model is told to judge what is written, not the person.
class EvaluationPrompts {
  static const rubric = '''
Score each dimension from 0 to 100 using these bands:
  0-19   no real attempt, or unrelated to the question
  20-39  major gaps or errors
  40-59  partly correct or partly complete
  60-79  solid, with noticeable gaps
  80-89  strong, minor gaps only
  90-100 excellent; rarely given
Expectations rise with difficulty and seniority. Do not reward length for its own sake.

Dimensions:
  relevance         - does the answer address what was asked?
  technicalAccuracy - are the facts and technical claims correct? Use null for HR and behavioural questions.
  completeness      - are the key points an interviewer would expect covered? For behavioural answers, count how much of Situation, Task, Action and Result is present.
  clarity           - is it organised and easy to follow?
  communication     - observable qualities of the written answer only: precise wording, structure, a fitting level of detail, use of examples. This is NOT a judgement of confidence, personality, honesty or intelligence.
  problemSolving    - is the reasoning shown (steps, trade-offs, alternatives)? Use null if the question does not call for it.''';

  static String evaluationSystem() =>
      'You are a rigorous, fair interview evaluator. You assess the written answer, '
      'never the person. Reply with one JSON object only, no prose. '
      '${Prompts.untrustedNotice}';

  static bool isPeopleQuestion(QuestionCategory c) =>
      c == QuestionCategory.hr || c == QuestionCategory.behavioral;

  static String evaluationUser({
    required InterviewSession interview,
    required InterviewQuestion question,
    required String answer,
    String? referencePoints,
  }) {
    final people = isPeopleQuestion(question.category);
    final b = StringBuffer()
      ..writeln('Role: ${interview.jobRole}')
      ..writeln('Experience level: ${interview.experienceLevel.name}')
      ..writeln('Difficulty: ${interview.difficulty.name}')
      ..writeln('Question category: ${question.category.name}')
      ..writeln()
      ..writeln(rubric)
      ..writeln();
    if (people) {
      b.writeln(
          'This is a ${question.category.name} question. Set technicalAccuracy and problemSolving to null. '
          'Also assess the STAR method: for situation, task, action and result give 0 (missing), '
          '1 (partly covered) or 2 (clearly covered), plus one sentence of feedback on how to improve the structure.');
    }
    if (referencePoints != null && referencePoints.trim().isNotEmpty) {
      b
        ..writeln('Reference points a strong answer covers (they may be incomplete, and a correct answer can differ):')
        ..writeln(referencePoints.trim());
    }
    b
      ..writeln()
      ..writeln('<question>')
      ..writeln(question.text)
      ..writeln('</question>')
      ..writeln('<answer>')
      ..writeln(answer)
      ..writeln('</answer>')
      ..writeln()
      ..writeln(
          'Write: basis (2-3 sentences explaining why you gave these scores), feedback (what was good '
          'and what to change), positives, missingConcepts, mistakes, suggestions (concrete ways to improve), '
          'improvedAnswer (an interview-ready answer of at most 180 words), studyTopics (up to 4). '
          'Use empty lists where nothing applies. Never invent mistakes.')
      ..writeln(people
          ? 'Return JSON exactly like: {"scores":{"relevance":0,"technicalAccuracy":null,"completeness":0,"clarity":0,"communication":0,"problemSolving":null},'
              '"basis":"","feedback":"","positives":[],"missingConcepts":[],"mistakes":[],"suggestions":[],"improvedAnswer":"","studyTopics":[],'
              '"star":{"situation":0,"task":0,"action":0,"result":0,"feedback":""}}'
          : 'Return JSON exactly like: {"scores":{"relevance":0,"technicalAccuracy":0,"completeness":0,"clarity":0,"communication":0,"problemSolving":0},'
              '"basis":"","feedback":"","positives":[],"missingConcepts":[],"mistakes":[],"suggestions":[],"improvedAnswer":"","studyTopics":[]}');
    return b.toString();
  }

  static String reportSystem() =>
      'You write the summary of a mock-interview report from scores that were already '
      'calculated. Use only the data you are given: never change or invent scores, and never '
      'comment on personality, confidence, honesty or intelligence. Reply with one JSON object only. '
      '${Prompts.untrustedNotice}';

  static String reportUser({
    required InterviewSession interview,
    required int answered,
    required int total,
    required double overall,
    required Map<String, double> dimensions,
    required Map<String, double> topics,
    required List<String> perQuestion,
  }) {
    final b = StringBuffer()
      ..writeln('Role: ${interview.jobRole}')
      ..writeln('Interview: ${interview.interviewType.name}, ${interview.difficulty.name}')
      ..writeln('Questions answered: $answered of $total')
      ..writeln('Overall score: ${overall.toStringAsFixed(1)} / 100')
      ..writeln('Dimension averages:');
    dimensions.forEach((k, v) => b.writeln('  $k: ${v.toStringAsFixed(1)}'));
    if (topics.isNotEmpty) {
      b.writeln('Topic averages:');
      topics.forEach((k, v) => b.writeln('  $k: ${v.toStringAsFixed(1)}'));
    }
    b
      ..writeln('Per question:')
      ..writeAll(perQuestion.map((l) => '  $l\n'))
      ..writeln()
      ..writeln('Write: summary (3-4 sentences on how the interview went), strengths (up to 4), '
          'weaknesses (up to 4), recommendations (up to 5 concrete next steps). Keep each item under 200 characters.')
      ..writeln('Return JSON exactly like: {"summary":"","strengths":[],"weaknesses":[],"recommendations":[]}');
    return b.toString();
  }
}
