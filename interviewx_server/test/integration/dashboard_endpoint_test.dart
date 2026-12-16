import 'package:test/test.dart';

import 'package:interviewx_server/src/generated/protocol.dart';
import 'package:interviewx_server/src/services/analytics/dashboard_service.dart';
import 'package:serverpod/serverpod.dart';
import 'test_helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

Future<InterviewSession> _session(
  Session s,
  TestUser user, {
  required SessionStatus status,
  double? score,
  int elapsed = 600,
  DateTime? at,
  String title = 'Backend practice',
}) {
  final when = at ?? DateTime.now().toUtc();
  return InterviewSession.db.insertRow(
    s,
    InterviewSession(
      authUserId: user.id,
      title: title,
      jobRole: 'Backend Developer',
      experienceLevel: ExperienceLevel.fresher,
      interviewType: InterviewType.technical,
      difficulty: Difficulty.intermediate,
      durationMinutes: 20,
      plannedQuestionCount: 5,
      answerMode: AnswerMode.text,
      subjects: ['Java'],
      questionSource: ContentSource.demo,
      status: status,
      finalScore: score,
      elapsedSeconds: elapsed,
      startedAt: when,
      completedAt: status == SessionStatus.completed ? when : null,
    ),
  );
}

Future<void> _answer(Session s, TestUser user, InterviewSession interview,
    {required bool skipped}) async {
  final q = await InterviewQuestion.db.insertRow(
    s,
    InterviewQuestion(
      authUserId: user.id,
      interviewId: interview.id!,
      orderIndex: 0,
      text: 'What is polymorphism?',
      category: QuestionCategory.technical,
      source: ContentSource.demo,
    ),
  );
  await InterviewAnswer.db.insertRow(
    s,
    InterviewAnswer(
      authUserId: user.id,
      interviewId: interview.id!,
      questionId: q.id!,
      text: skipped ? '' : 'Many forms.',
      skipped: skipped,
    ),
  );
}

void main() {
  withServerpod('Given the Dashboard endpoint', (sessionBuilder, endpoints) {
    initAuthServicesForTests();

    test('rejects unauthenticated callers', () async {
      await expectLater(endpoints.dashboard.getDashboard(sessionBuilder),
          throwsA(isA<ServerpodUnauthenticatedException>()));
    });

    test('a brand-new account gets zeros and empty lists, not invented data',
        () async {
      final alice = await createTestUser(sessionBuilder, email: 'a@example.com');
      final d = await endpoints.dashboard.getDashboard(alice.session);
      expect(d.stats.totalInterviews, 0);
      expect(d.stats.averageScore, isNull);
      expect(d.stats.bestScore, isNull);
      expect(d.stats.practiceSeconds, 0);
      expect(d.stats.questionsAnswered, 0);
      expect(d.scoreTrend, isEmpty);
      expect(d.recentInterviews, isEmpty);
      expect(d.recommendations, isEmpty);
      expect(d.weeklyProgress.length, 8);
      expect(d.monthlyProgress.length, 6);
      expect(d.weeklyProgress.every((p) => p.interviewCount == 0 && p.averageScore == null),
          isTrue);
    });

    test('statistics are computed from the stored interview records', () async {
      final alice = await createTestUser(sessionBuilder, email: 'a@example.com');
      final s = sessionBuilder.build();
      final first = await _session(s, alice,
          status: SessionStatus.completed, score: 80, elapsed: 1200);
      await _session(s, alice,
          status: SessionStatus.completed, score: 60, elapsed: 600);
      await _session(s, alice,
          status: SessionStatus.inProgress, elapsed: 300); // no score yet
      await _answer(s, alice, first, skipped: false);
      await _answer(s, alice, first, skipped: false);
      await _answer(s, alice, first, skipped: true); // skipped is not "answered"

      final d = await endpoints.dashboard.getDashboard(alice.session);
      expect(d.stats.totalInterviews, 3);
      expect(d.stats.completedInterviews, 2);
      expect(d.stats.averageScore, 70.0);
      expect(d.stats.bestScore, 80.0);
      expect(d.stats.practiceSeconds, 2100);
      expect(d.stats.questionsAnswered, 2);
      expect(d.scoreTrend.length, 2);
      expect(d.recentInterviews.length, 3);
      expect(d.weeklyProgress.last.interviewCount, 3); // all started "now"
      expect(d.weeklyProgress.last.averageScore, 70.0);
    });

    test("another user's interviews never leak into the dashboard", () async {
      final alice = await createTestUser(sessionBuilder, email: 'a@example.com');
      final bob = await createTestUser(sessionBuilder, email: 'b@example.com');
      final s = sessionBuilder.build();
      await _session(s, bob, status: SessionStatus.completed, score: 95);
      final d = await endpoints.dashboard.getDashboard(alice.session);
      expect(d.stats.totalInterviews, 0);
      expect(d.stats.bestScore, isNull);
      final bobs = await endpoints.dashboard.getDashboard(bob.session);
      expect(bobs.stats.bestScore, 95.0);
    });

    test('buckets interviews into the right week and month', () async {
      final alice = await createTestUser(sessionBuilder, email: 'a@example.com');
      final s = sessionBuilder.build();
      final now = DateTime.now().toUtc();
      await _session(s, alice,
          status: SessionStatus.completed,
          score: 50,
          at: now.subtract(const Duration(days: 21)));
      final d = await DashboardService.build(s, alice.id);
      final weeksWithData =
          d.weeklyProgress.where((p) => p.interviewCount > 0).toList();
      expect(weeksWithData.length, 1);
      expect(weeksWithData.single.averageScore, 50.0);
      expect(d.monthlyProgress.fold<int>(0, (a, p) => a + p.interviewCount), 1);
    });

    test('recent activity is shown to its owner in readable form', () async {
      final alice = await createTestUser(sessionBuilder, email: 'a@example.com');
      await endpoints.profile.getMyProfile(alice.session); // logs user_registered
      final d = await endpoints.dashboard.getDashboard(alice.session);
      expect(d.recentActivity.map((a) => a.description), contains('Joined InterviewX'));
    });
  });
}
