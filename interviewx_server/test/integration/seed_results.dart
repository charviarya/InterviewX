import 'package:serverpod/serverpod.dart';

import 'package:interviewx_server/src/generated/protocol.dart';

/// Inserts finished-interview data straight into the database, so tests of
/// analytics, history, notifications and the coach do not depend on the
/// interview flow.
Future<InterviewSession> seedInterview(
  Session s,
  UuidValue userId, {
  String title = 'Backend practice',
  String jobRole = 'Backend Developer',
  SessionStatus status = SessionStatus.completed,
  double? finalScore,
  DateTime? startedAt,
  int elapsedSeconds = 600,
  InterviewType type = InterviewType.technical,
  Difficulty difficulty = Difficulty.intermediate,
}) {
  final at = startedAt ?? DateTime.now().toUtc();
  return InterviewSession.db.insertRow(
    s,
    InterviewSession(
      authUserId: userId,
      title: title,
      jobRole: jobRole,
      experienceLevel: ExperienceLevel.fresher,
      interviewType: type,
      difficulty: difficulty,
      durationMinutes: 20,
      plannedQuestionCount: 5,
      answerMode: AnswerMode.text,
      subjects: const [],
      questionSource: ContentSource.questionBank,
      status: status,
      elapsedSeconds: elapsedSeconds,
      finalScore: finalScore,
      startedAt: at,
      completedAt: status == SessionStatus.inProgress ? null : at,
      createdAt: at,
    ),
  );
}

/// One question, one answer and its evaluation. [score] becomes `overallScore`.
Future<AnswerEvaluation> seedScored(
  Session s,
  UuidValue userId,
  InterviewSession interview, {
  required QuestionCategory category,
  String? topic,
  required double score,
  ContentSource source = ContentSource.computed,
  List<String> studyTopics = const [],
  int communication = 70,
  int completeness = 70,
  int? bankQuestionId,
  String answerText = 'An answer written by the user.',
  DateTime? createdAt,
  int index = 0,
}) async {
  final q = await InterviewQuestion.db.insertRow(
    s,
    InterviewQuestion(
      authUserId: userId,
      interviewId: interview.id!,
      orderIndex: index,
      text: 'A question about ${topic ?? category.name}?',
      category: category,
      topic: topic,
      bankQuestionId: bankQuestionId,
      source: ContentSource.questionBank,
    ),
  );
  final a = await InterviewAnswer.db.insertRow(
    s,
    InterviewAnswer(
      authUserId: userId,
      interviewId: interview.id!,
      questionId: q.id!,
      text: answerText,
      submittedAt: createdAt ?? DateTime.now().toUtc(),
    ),
  );
  return AnswerEvaluation.db.insertRow(
    s,
    AnswerEvaluation(
      authUserId: userId,
      interviewId: interview.id!,
      answerId: a.id!,
      relevance: score.round(),
      technicalAccuracy: category == QuestionCategory.hr ? null : score.round(),
      completeness: completeness,
      clarity: score.round(),
      communication: communication,
      problemSolving: null,
      overallScore: score,
      scoreRationale: 'Seeded for a test.',
      feedback: 'Seeded feedback.',
      positives: const [],
      missingConcepts: const [],
      mistakes: const [],
      suggestions: const [],
      improvedAnswer: 'Seeded improved answer.',
      studyTopics: studyTopics,
      source: source,
      createdAt: createdAt ?? DateTime.now().toUtc(),
    ),
  );
}
