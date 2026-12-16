import 'package:serverpod/serverpod.dart' show Session;
import 'package:test/test.dart';

import 'package:interviewx_server/src/generated/protocol.dart';
import 'seed_results.dart';
import 'test_helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given the admin panel and demo data', (sessionBuilder, endpoints) {
    initAuthServicesForTests();

    Session db() => sessionBuilder.build();
    Future<TestUser> user(String email, {String name = 'Test User'}) =>
        createTestUser(sessionBuilder, email: email, fullName: name);
    Future<TestUser> admin() async {
      final a = await user('admin@example.com', name: 'Ada Admin');
      final me = await endpoints.profile.getMyProfile(a.session);
      await AppUserProfile.db.updateRow(db(), me.profile.copyWith(role: UserRole.admin));
      return a;
    }

    group('admin authorization', () {
      test('every admin method refuses a normal user and an anonymous caller', () async {
        final alice = await user('a@example.com');
        await endpoints.profile.getMyProfile(alice.session);
        final calls = <Future<Object?> Function(TestSessionBuilder)>[
          (s) => endpoints.admin.getOverview(s),
          (s) => endpoints.admin.listUsers(s),
          (s) => endpoints.admin.setUserRole(s, alice.id, UserRole.admin),
          (s) => endpoints.admin.listReports(s),
          (s) => endpoints.admin.deleteReport(s, 1),
        ];
        for (final call in calls) {
          await expectLater(call(alice.session), appException('forbidden'));
          await expectLater(call(sessionBuilder), throwsA(anything));
        }
        // And nothing changed: Alice is still a normal user.
        final me = await endpoints.profile.getMyProfile(alice.session);
        expect(me.profile.role, UserRole.user);
      });

      test('the role is read from the database on every call, so a demotion bites at once', () async {
        final a = await admin();
        final other = await user('b@example.com');
        await endpoints.profile.getMyProfile(other.session);
        await endpoints.admin.setUserRole(a.session, other.id, UserRole.admin);
        await endpoints.admin.getOverview(other.session); // allowed now
        await endpoints.admin.setUserRole(a.session, other.id, UserRole.user);
        await expectLater(endpoints.admin.getOverview(other.session), appException('forbidden'));
      });
    });

    group('overview', () {
      test('counts real rows and exposes no secrets', () async {
        final a = await admin();
        final alice = await user('a@example.com');
        await endpoints.profile.getMyProfile(alice.session);
        final done = await seedInterview(db(), alice.id, finalScore: 80);
        await seedInterview(db(), alice.id, status: SessionStatus.inProgress);
        await seedScored(db(), alice.id, done,
            category: QuestionCategory.technical, topic: 'SQL', score: 80);
        await AiUsageLog.db.insertRow(
            db(),
            AiUsageLog(
                authUserId: alice.id,
                task: AiTask.evaluation,
                model: 'm',
                promptTokens: 100,
                completionTokens: 40,
                latencyMs: 300,
                success: true));
        await AiUsageLog.db.insertRow(
            db(),
            AiUsageLog(
                authUserId: alice.id,
                task: AiTask.evaluation,
                model: 'm',
                latencyMs: 0,
                success: false,
                errorCode: 'timeout'));
        final o = await endpoints.admin.getOverview(a.session);
        expect(o.totalUsers, 2);
        expect(o.adminCount, 1);
        expect(o.totalInterviews, 2);
        expect(o.completedInterviews, 1);
        expect(o.inProgressInterviews, 1);
        expect(o.answersEvaluated, 1);
        expect(o.aiRequests30d, 2);
        expect(o.aiFailures30d, 1);
        expect(o.aiPromptTokens30d, 100);
        expect(o.aiCompletionTokens30d, 40);
        expect(o.aiAverageLatencyMs, 300);
        expect(o.aiRequestsByTask, {'evaluation': 2});
        expect(o.databaseOk, isTrue);
        expect(o.activeUsers7d, 1);
        expect(o.aiConfigured, isFalse); // no provider in tests
        expect(o.codeExecutionConfigured, isFalse);
        expect(o.toString(), isNot(contains('apiKey')));
      });
    });

    group('users', () {
      test('lists and searches accounts with interview counts, never answers', () async {
        final a = await admin();
        final alice = await user('alice@example.com', name: 'Alice Smith');
        await endpoints.profile.getMyProfile(alice.session);
        await seedInterview(db(), alice.id);
        await seedInterview(db(), alice.id);
        final all = await endpoints.admin.listUsers(a.session);
        expect(all.total, 2);
        final row = all.items.firstWhere((r) => r.email == 'alice@example.com');
        expect(row.interviewCount, 2);
        expect(row.lastInterviewAt, isNotNull);
        final found = await endpoints.admin.listUsers(a.session, search: 'SMITH');
        expect(found.items.map((r) => r.email), ['alice@example.com']);
        await expectLater(endpoints.admin.listUsers(a.session, search: 'x' * 101), appException('validation'));
      });

      test('can change another user\'s role, but not its own', () async {
        final a = await admin();
        final alice = await user('alice@example.com');
        await endpoints.profile.getMyProfile(alice.session);
        final r = await endpoints.admin.setUserRole(a.session, alice.id, UserRole.admin);
        expect(r.role, UserRole.admin);
        final log = await ActivityLog.db.find(db(), where: (t) => t.action.equals('admin_role_changed'));
        expect(log, hasLength(1));
        await expectLater(
            endpoints.admin.setUserRole(a.session, a.id, UserRole.user), appException('validation'));
        await expectLater(
            endpoints.admin.setUserRole(a.session, (await user('ghost@example.com')).id, UserRole.admin),
            appException('notFound'));
      });
    });

    group('reports', () {
      test('lists who and what but never the report text, and can delete one', () async {
        final a = await admin();
        final alice = await user('alice@example.com', name: 'Alice Smith');
        await endpoints.profile.getMyProfile(alice.session);
        final i = await seedInterview(db(), alice.id, title: 'Mock', finalScore: 66);
        await InterviewReport.db.insertRow(
            db(),
            InterviewReport(
                authUserId: alice.id,
                interviewId: i.id!,
                overallScore: 66,
                topicScores: {'SQL': 66},
                summary: 'PRIVATE SUMMARY TEXT',
                strengths: const [],
                weaknesses: const [],
                recommendations: const [],
                source: ContentSource.computed));
        final page = await endpoints.admin.listReports(a.session);
        expect(page.total, 1);
        final row = page.items.single;
        expect(row.ownerEmail, 'alice@example.com');
        expect(row.interviewTitle, 'Mock');
        expect(row.toString(), isNot(contains('PRIVATE SUMMARY TEXT')));
        await endpoints.admin.deleteReport(a.session, i.id!);
        expect(await InterviewReport.db.count(db()), 0);
        // The interview itself stays, its score is cleared so it can be rebuilt.
        final kept = await InterviewSession.db.findById(db(), i.id!);
        expect(kept, isNotNull);
        expect(kept!.finalScore, isNull);
        await expectLater(endpoints.admin.deleteReport(a.session, i.id!), appException('notFound'));
      });
    });

    group('demo data', () {
      test('requires sign-in', () async {
        await expectLater(endpoints.demo.loadDemoData(sessionBuilder), throwsA(anything));
      });

      test('loads labelled sample data once and the analytics say it is demo', () async {
        final alice = await user('a@example.com');
        expect(await endpoints.demo.isLoaded(alice.session), isFalse);
        await endpoints.demo.loadDemoData(alice.session);
        expect(await endpoints.demo.isLoaded(alice.session), isTrue);
        await expectLater(endpoints.demo.loadDemoData(alice.session), appException('conflict'));
        final history = await endpoints.history.listInterviews(alice.session);
        expect(history.items.single.title, startsWith('[Demo sample]'));
        final evals = await AnswerEvaluation.db.find(db());
        expect(evals, hasLength(3));
        expect(evals.every((e) => e.source == ContentSource.demo), isTrue);
        final report = await InterviewReport.db.find(db());
        expect(report.single.source, ContentSource.demo);
        final a = await endpoints.analytics.getAnalytics(alice.session, AnalyticsRange.allTime);
        expect(a.demoAnswers, 3);
        expect(a.calculatedAnswers, 0);
        expect(a.aiScoredAnswers, 0);
      });

      test('removing deletes only the demo interview', () async {
        final alice = await user('a@example.com');
        final real = await seedInterview(db(), alice.id, title: 'Real one', finalScore: 70);
        await seedScored(db(), alice.id, real,
            category: QuestionCategory.technical, topic: 'SQL', score: 70);
        await endpoints.demo.loadDemoData(alice.session);
        expect(await endpoints.demo.removeDemoData(alice.session), 1);
        expect(await endpoints.demo.isLoaded(alice.session), isFalse);
        final history = await endpoints.history.listInterviews(alice.session);
        expect(history.items.map((i) => i.title), ['Real one']);
        expect(await AnswerEvaluation.db.count(db()), 1);
      });

      test('one user\'s demo data is invisible to another', () async {
        final alice = await user('a@example.com');
        final bob = await user('b@example.com');
        await endpoints.demo.loadDemoData(alice.session);
        expect(await endpoints.demo.isLoaded(bob.session), isFalse);
        expect((await endpoints.history.listInterviews(bob.session)).total, 0);
        expect(await endpoints.demo.removeDemoData(bob.session), 0);
        expect(await endpoints.demo.isLoaded(alice.session), isTrue);
      });
    });
  });
}
