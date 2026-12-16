import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../common/activity_logger.dart';
import '../common/app_errors.dart';

/// Sample data so a new user can explore the analytics, history and coach
/// without doing a full interview. Every row is labelled: the interview title
/// starts with [demoPrefix] and its question, evaluation and report sources
/// are `demo`, so the app never presents it as the user's real practice or as
/// AI output. Removing it deletes only these rows.
class DemoService {
  static const demoPrefix = '[Demo sample] ';

  static const _samples = [
    (
      category: QuestionCategory.technical,
      topic: 'DBMS',
      text: 'What is the difference between a clustered and a non-clustered index?',
      answer: 'A clustered index decides how rows are stored on disk, so there is only one per table. '
          'A non-clustered index is a separate structure with pointers to the rows.',
      scores: [90, 88, 82, 88, 85, 80],
      overall: 86.0,
    ),
    (
      category: QuestionCategory.technical,
      topic: 'Operating Systems',
      text: 'Explain how round-robin process scheduling works.',
      answer: 'Each process gets a fixed time slice in turn.',
      scores: [70, 55, 40, 65, 60, 45],
      overall: 56.0,
    ),
    (
      category: QuestionCategory.hr,
      topic: 'Introduction',
      text: 'Tell me about yourself.',
      answer: 'I am a final-year student who built a web app for my college and I want to work on backend systems.',
      scores: [80, 70, 55, 78, 72, 60],
      overall: 70.0,
    ),
  ];

  static Future<bool> isLoaded(Session session, UuidValue userId) async =>
      await InterviewSession.db.count(session,
          where: (t) =>
              t.authUserId.equals(userId) &
              t.questionSource.equals(ContentSource.demo),
          limit: 1) >
      0;

  static Future<void> load(Session session, UuidValue userId) async {
    if (await isLoaded(session, userId)) {
      throw Errors.conflict('Demo data is already loaded.');
    }
    final at = DateTime.now().toUtc().subtract(const Duration(days: 1));
    await session.db.transaction((tx) async {
      final interview = await InterviewSession.db.insertRow(
        session,
        InterviewSession(
          authUserId: userId,
          title: '${demoPrefix}Backend Developer interview',
          jobRole: 'Backend Developer',
          experienceLevel: ExperienceLevel.fresher,
          interviewType: InterviewType.mixed,
          difficulty: Difficulty.intermediate,
          durationMinutes: 20,
          plannedQuestionCount: _samples.length,
          answerMode: AnswerMode.text,
          subjects: const [],
          questionSource: ContentSource.demo,
          status: SessionStatus.completed,
          elapsedSeconds: 900,
          finalScore: 70.7,
          startedAt: at,
          completedAt: at.add(const Duration(minutes: 15)),
          createdAt: at,
        ),
        transaction: tx,
      );
      for (var i = 0; i < _samples.length; i++) {
        final s = _samples[i];
        final q = await InterviewQuestion.db.insertRow(
          session,
          InterviewQuestion(
            authUserId: userId,
            interviewId: interview.id!,
            orderIndex: i,
            text: s.text,
            category: s.category,
            topic: s.topic,
            source: ContentSource.demo,
          ),
          transaction: tx,
        );
        final a = await InterviewAnswer.db.insertRow(
          session,
          InterviewAnswer(
            authUserId: userId,
            interviewId: interview.id!,
            questionId: q.id!,
            text: s.answer,
            timeSpentSeconds: 120,
            submittedAt: at.add(Duration(minutes: 3 * (i + 1))),
          ),
          transaction: tx,
        );
        final sc = s.scores;
        await AnswerEvaluation.db.insertRow(
          session,
          AnswerEvaluation(
            authUserId: userId,
            interviewId: interview.id!,
            answerId: a.id!,
            relevance: sc[0],
            technicalAccuracy: s.category == QuestionCategory.hr ? null : sc[1],
            completeness: sc[2],
            clarity: sc[3],
            communication: sc[4],
            problemSolving: s.category == QuestionCategory.hr ? null : sc[5],
            overallScore: s.overall,
            scoreRationale: 'Sample scores for the demo. This is not a real evaluation.',
            feedback: 'Demo sample: this feedback was written for the demo, not produced by an AI.',
            positives: const ['Clear and on topic'],
            missingConcepts: const [],
            mistakes: const [],
            suggestions: const ['Add an example'],
            improvedAnswer: 'Demo sample: a fuller answer would add an example and a trade-off.',
            studyTopics: s.overall < 75 ? [s.topic] : const [],
            source: ContentSource.demo,
            createdAt: at.add(Duration(minutes: 3 * (i + 1))),
          ),
          transaction: tx,
        );
      }
      await InterviewReport.db.insertRow(
        session,
        InterviewReport(
          authUserId: userId,
          interviewId: interview.id!,
          overallScore: 70.7,
          technicalScore: 71,
          hrScore: 70,
          communicationScore: 72.3,
          topicScores: {
            for (final s in _samples) s.topic: s.overall,
          },
          summary: 'Demo sample report: strong on DBMS, weaker on operating systems. '
              'These figures are sample data, not your own practice.',
          strengths: const ['Clear explanation of indexes'],
          weaknesses: const ['Short answer on scheduling'],
          recommendations: const ['Practise process scheduling'],
          source: ContentSource.demo,
        ),
        transaction: tx,
      );
    });
    await ActivityLogger.log(session,
        action: 'demo_loaded', userId: userId, entityType: 'demo');
  }

  /// Deletes the user's demo interview (questions, answers, scores and report
  /// go with it) and nothing else.
  static Future<int> remove(Session session, UuidValue userId) async {
    final rows = await InterviewSession.db.find(session,
        where: (t) =>
            t.authUserId.equals(userId) &
            t.questionSource.equals(ContentSource.demo));
    if (rows.isEmpty) return 0;
    await InterviewSession.db.delete(session, rows);
    await ActivityLogger.log(session,
        action: 'demo_removed', userId: userId, entityType: 'demo');
    return rows.length;
  }
}
