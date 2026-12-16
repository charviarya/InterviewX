import 'package:serverpod/serverpod.dart' show Session;
import 'package:test/test.dart';

import 'package:interviewx_server/src/generated/protocol.dart';
import 'seed_results.dart';
import 'test_helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given analytics and history', (sessionBuilder, endpoints) {
    initAuthServicesForTests();

    Session db() => sessionBuilder.build();
    Future<TestUser> user(String email) => createTestUser(sessionBuilder, email: email);
    DateTime daysAgo(int d) => DateTime.now().toUtc().subtract(Duration(days: d));

    group('analytics', () {
      test('requires sign-in', () async {
        await expectLater(endpoints.analytics.getAnalytics(sessionBuilder, AnalyticsRange.allTime),
            throwsA(anything));
      });

      test('a new account gets nothing invented: nulls, zeros and empty lists', () async {
        final alice = await user('a@example.com');
        final d = await endpoints.analytics.getAnalytics(alice.session, AnalyticsRange.allTime);
        expect(d.interviewsStarted, 0);
        expect(d.completionRate, isNull);
        expect(d.averageInterviewScore, isNull);
        expect(d.averageAnswerScore, isNull);
        expect(d.technicalScore, isNull);
        expect(d.hrScore, isNull);
        expect(d.communicationScore, isNull);
        expect(d.topics, isEmpty);
        expect(d.weakestTopics, isEmpty);
        expect(d.strongestTopics, isEmpty);
        expect(d.performance, isEmpty);
        expect(d.scoreDistribution.map((b) => b.count), [0, 0, 0, 0]);
        expect(d.activity.every((p) => p.interviewCount == 0 && p.practiceMinutes == 0), isTrue);
      });

      test('every figure is computed from the stored rows', () async {
        final alice = await user('a@example.com');
        final i1 = await seedInterview(db(), alice.id,
            finalScore: 80, elapsedSeconds: 600, startedAt: daysAgo(2));
        final i2 = await seedInterview(db(), alice.id,
            status: SessionStatus.abandoned, finalScore: 40, elapsedSeconds: 300, startedAt: daysAgo(1));
        await seedInterview(db(), alice.id,
            status: SessionStatus.inProgress, elapsedSeconds: 60, startedAt: daysAgo(0));
        await seedScored(db(), alice.id, i1,
            category: QuestionCategory.technical, topic: 'SQL', score: 90, communication: 80);
        await seedScored(db(), alice.id, i1,
            category: QuestionCategory.technical, topic: 'SQL', score: 70, communication: 60, index: 1);
        await seedScored(db(), alice.id, i2,
            category: QuestionCategory.behavioral, topic: 'Teamwork', score: 50, communication: 70);
        await seedScored(db(), alice.id, i2,
            category: QuestionCategory.technical, topic: 'Networking', score: 30, communication: 70, index: 1);

        final d = await endpoints.analytics.getAnalytics(alice.session, AnalyticsRange.allTime);
        expect(d.interviewsStarted, 3);
        expect(d.interviewsCompleted, 1);
        expect(d.completionRate, 33.3);
        expect(d.scoredInterviews, 2);
        expect(d.averageInterviewScore, 60);
        expect(d.practiceSeconds, 960);
        expect(d.questionsAnswered, 4);
        expect(d.answersEvaluated, 4);
        expect(d.averageAnswerScore, 60);
        expect(d.technicalScore, 63.3);
        expect(d.technicalAnswers, 3);
        expect(d.hrScore, 50);
        expect(d.hrAnswers, 1);
        expect(d.communicationScore, 70);
        expect(d.scoreDistribution.map((b) => b.count), [1, 1, 1, 1]);
        expect(d.scoreDistribution.map((b) => b.label), ['0-39', '40-59', '60-79', '80-100']);
        expect(d.topics.map((t) => '${t.topic}:${t.averageScore}:${t.answerCount}'),
            ['Networking:30.0:1', 'Teamwork:50.0:1', 'SQL:80.0:2']);
        expect(d.weakestTopics.map((t) => t.topic), ['Networking']);
        expect(d.strongestTopics.map((t) => t.topic), ['SQL']);
        // Chronological, only interviews that have a score.
        expect(d.performance.map((p) => p.averageScore), [80, 40]);
      });

      test('with a single topic there is nothing to call strongest or weakest', () async {
        final alice = await user('a@example.com');
        final i = await seedInterview(db(), alice.id, finalScore: 70);
        await seedScored(db(), alice.id, i,
            category: QuestionCategory.technical, topic: 'SQL', score: 70);
        final d = await endpoints.analytics.getAnalytics(alice.session, AnalyticsRange.allTime);
        expect(d.topics, hasLength(1));
        expect(d.weakestTopics, isEmpty);
        expect(d.strongestTopics, isEmpty);
      });

      test('a question without a topic is grouped under its category', () async {
        final alice = await user('a@example.com');
        final i = await seedInterview(db(), alice.id, finalScore: 70, type: InterviewType.hr);
        await seedScored(db(), alice.id, i, category: QuestionCategory.hr, score: 70);
        final d = await endpoints.analytics.getAnalytics(alice.session, AnalyticsRange.allTime);
        expect(d.topics.single.topic, 'HR');
      });

      test('the date range filters interviews and answers, with day or week bars', () async {
        final alice = await user('a@example.com');
        final recent = await seedInterview(db(), alice.id, finalScore: 90, startedAt: daysAgo(2));
        final old = await seedInterview(db(), alice.id, finalScore: 30, startedAt: daysAgo(40));
        await seedScored(db(), alice.id, recent,
            category: QuestionCategory.technical, topic: 'SQL', score: 90, createdAt: daysAgo(2));
        await seedScored(db(), alice.id, old,
            category: QuestionCategory.technical, topic: 'SQL', score: 30, createdAt: daysAgo(40));

        Future<AnalyticsData> get(AnalyticsRange r) => endpoints.analytics.getAnalytics(alice.session, r);
        final d7 = await get(AnalyticsRange.days7);
        final d30 = await get(AnalyticsRange.days30);
        final d90 = await get(AnalyticsRange.days90);
        final all = await get(AnalyticsRange.allTime);
        expect([d7.interviewsStarted, d30.interviewsStarted, d90.interviewsStarted, all.interviewsStarted],
            [1, 1, 2, 2]);
        expect([d7.answersEvaluated, d30.answersEvaluated, d90.answersEvaluated], [1, 1, 2]);
        expect(d7.averageAnswerScore, 90);
        expect(d90.averageAnswerScore, 60);
        expect([d7.activity.length, d30.activity.length, d90.activity.length, all.activity.length],
            [7, 30, 13, 26]);
        expect([d7.activityUnit, d30.activityUnit, d90.activityUnit, all.activityUnit],
            ['day', 'day', 'week', 'week']);
        expect(d7.activity.fold<int>(0, (n, p) => n + p.interviewCount), 1);
      });

      test('says how many answers were scored by an AI and how many were calculated', () async {
        final alice = await user('a@example.com');
        final i = await seedInterview(db(), alice.id, finalScore: 70);
        await seedScored(db(), alice.id, i,
            category: QuestionCategory.technical, topic: 'SQL', score: 70, source: ContentSource.ai);
        await seedScored(db(), alice.id, i,
            category: QuestionCategory.technical, topic: 'SQL', score: 60, index: 1);
        final d = await endpoints.analytics.getAnalytics(alice.session, AnalyticsRange.allTime);
        expect(d.aiScoredAnswers, 1);
        expect(d.calculatedAnswers, 1);
      });

      test('never includes another user\'s data', () async {
        final alice = await user('a@example.com');
        final bob = await user('b@example.com');
        final i = await seedInterview(db(), bob.id, finalScore: 99);
        await seedScored(db(), bob.id, i,
            category: QuestionCategory.technical, topic: 'SQL', score: 99);
        final d = await endpoints.analytics.getAnalytics(alice.session, AnalyticsRange.allTime);
        expect(d.interviewsStarted, 0);
        expect(d.answersEvaluated, 0);
        expect(d.topics, isEmpty);
      });
    });

    group('history', () {
      Future<void> three(TestUser u) async {
        await seedInterview(db(), u.id,
            title: 'Java basics', jobRole: 'Backend Developer', finalScore: 50,
            startedAt: daysAgo(3), type: InterviewType.technical, difficulty: Difficulty.beginner);
        await seedInterview(db(), u.id,
            title: 'Culture fit', jobRole: 'Data Analyst', finalScore: 90,
            startedAt: daysAgo(2), type: InterviewType.hr, difficulty: Difficulty.advanced);
        await seedInterview(db(), u.id,
            title: 'Unscored run', jobRole: 'Cloud Engineer',
            status: SessionStatus.inProgress, startedAt: daysAgo(1));
      }

      test('requires sign-in', () async {
        await expectLater(endpoints.history.listInterviews(sessionBuilder), throwsA(anything));
        await expectLater(endpoints.history.deleteInterview(sessionBuilder, 1), throwsA(anything));
      });

      test('lists the newest first with answer counts and report flag', () async {
        final alice = await user('a@example.com');
        await three(alice);
        final first = (await endpoints.history.listInterviews(alice.session)).items.first;
        expect(first.title, 'Unscored run');
        final i = await seedInterview(db(), alice.id, title: 'With report', finalScore: 66,
            startedAt: daysAgo(0));
        await seedScored(db(), alice.id, i, category: QuestionCategory.technical, topic: 'SQL', score: 66);
        await InterviewReport.db.insertRow(
            db(),
            InterviewReport(
                authUserId: alice.id,
                interviewId: i.id!,
                overallScore: 66,
                topicScores: {'SQL': 66},
                summary: 's',
                strengths: const [],
                weaknesses: const [],
                recommendations: const [],
                source: ContentSource.computed));
        final page = await endpoints.history.listInterviews(alice.session);
        expect(page.total, 4);
        final item = page.items.first;
        expect(item.title, 'With report');
        expect(item.hasReport, isTrue);
        expect(item.answeredCount, 1);
        expect(item.questionCount, 1);
        expect(page.items.last.hasReport, isFalse);
      });

      test('searches title, role and interview id, case-insensitively', () async {
        final alice = await user('a@example.com');
        await three(alice);
        Future<List<String>> titles(String q) async =>
            [for (final i in (await endpoints.history.listInterviews(alice.session, search: q)).items) i.title];
        expect(await titles('JAVA'), ['Java basics']);
        expect(await titles('analyst'), ['Culture fit']);
        expect(await titles('zzz'), isEmpty);
        final all = await endpoints.history.listInterviews(alice.session);
        final id = all.items.firstWhere((i) => i.title == 'Culture fit').id;
        expect(await titles('#$id'), contains('Culture fit'));
      });

      test('search text is matched literally, not as a LIKE pattern', () async {
        final alice = await user('a@example.com');
        await seedInterview(db(), alice.id, title: 'Reach 100% uptime');
        await seedInterview(db(), alice.id, title: 'Reach 1000 uptime');
        await seedInterview(db(), alice.id, title: 'snake_case review');
        await seedInterview(db(), alice.id, title: 'snakeXcase review');
        Future<List<String>> titles(String q) async =>
            [for (final i in (await endpoints.history.listInterviews(alice.session, search: q)).items) i.title];
        expect(await titles('100%'), ['Reach 100% uptime']);
        expect(await titles('snake_case'), ['snake_case review']);
        expect(await titles('%'), ['Reach 100% uptime']);
      });

      test('filters by type, status and difficulty', () async {
        final alice = await user('a@example.com');
        await three(alice);
        Future<List<String>> titles({InterviewType? type, SessionStatus? status, Difficulty? difficulty}) async => [
              for (final i in (await endpoints.history
                      .listInterviews(alice.session, type: type, status: status, difficulty: difficulty))
                  .items)
                i.title
            ];
        expect(await titles(type: InterviewType.hr), ['Culture fit']);
        expect(await titles(status: SessionStatus.inProgress), ['Unscored run']);
        expect(await titles(difficulty: Difficulty.beginner), ['Java basics']);
        expect(await titles(type: InterviewType.hr, difficulty: Difficulty.beginner), isEmpty);
      });

      test('sorts by date and score, keeping unscored interviews last', () async {
        final alice = await user('a@example.com');
        await three(alice);
        Future<List<String>> order(HistorySort s) async =>
            [for (final i in (await endpoints.history.listInterviews(alice.session, sort: s)).items) i.title];
        expect(await order(HistorySort.newest), ['Unscored run', 'Culture fit', 'Java basics']);
        expect(await order(HistorySort.oldest), ['Java basics', 'Culture fit', 'Unscored run']);
        expect(await order(HistorySort.highestScore), ['Culture fit', 'Java basics', 'Unscored run']);
        expect(await order(HistorySort.lowestScore), ['Java basics', 'Culture fit', 'Unscored run']);
      });

      test('pages the results and reports the total', () async {
        final alice = await user('a@example.com');
        await three(alice);
        final p1 = await endpoints.history.listInterviews(alice.session, limit: 2);
        final p2 = await endpoints.history.listInterviews(alice.session, limit: 2, offset: 2);
        expect(p1.items, hasLength(2));
        expect(p2.items, hasLength(1));
        expect(p1.total, 3);
        expect(p2.total, 3);
      });

      test('rejects an over-long search and a negative offset', () async {
        final alice = await user('a@example.com');
        await expectLater(
            endpoints.history.listInterviews(alice.session, search: 'x' * 101), appException('validation'));
        await expectLater(
            endpoints.history.listInterviews(alice.session, offset: -1), appException('validation'));
      });

      test('shows only the caller\'s own interviews', () async {
        final alice = await user('a@example.com');
        final bob = await user('b@example.com');
        await three(bob);
        final page = await endpoints.history.listInterviews(alice.session);
        expect(page.total, 0);
        expect(page.items, isEmpty);
      });

      test('deleting removes the interview with its answers and evaluations', () async {
        final alice = await user('a@example.com');
        final i = await seedInterview(db(), alice.id, finalScore: 70);
        await seedScored(db(), alice.id, i, category: QuestionCategory.technical, topic: 'SQL', score: 70);
        await endpoints.history.deleteInterview(alice.session, i.id!);
        expect(await InterviewSession.db.count(db()), 0);
        expect(await InterviewQuestion.db.count(db()), 0);
        expect(await InterviewAnswer.db.count(db()), 0);
        expect(await AnswerEvaluation.db.count(db()), 0);
        final log = await ActivityLog.db.find(db(), where: (t) => t.action.equals('interview_deleted'));
        expect(log, hasLength(1));
      });

      test('someone else\'s interview, or a missing one, cannot be deleted', () async {
        final alice = await user('a@example.com');
        final bob = await user('b@example.com');
        final theirs = await seedInterview(db(), bob.id);
        await expectLater(endpoints.history.deleteInterview(alice.session, theirs.id!), appException('notFound'));
        await expectLater(endpoints.history.deleteInterview(alice.session, 999999), appException('notFound'));
        expect(await InterviewSession.db.count(db()), 1);
      });
    });
  });
}
