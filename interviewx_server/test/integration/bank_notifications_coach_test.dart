import 'dart:convert';

import 'package:serverpod/serverpod.dart' show Session;
import 'package:test/test.dart';

import 'package:interviewx_server/src/generated/protocol.dart';
import 'package:interviewx_server/src/services/ai/ai_service.dart';
import 'package:interviewx_server/src/services/coach/coach_service.dart';
import 'package:interviewx_server/src/services/interview/question_bank_service.dart';
import 'package:interviewx_server/src/services/notifications/notification_service.dart';
import 'fake_llm.dart';
import 'seed_results.dart';
import 'test_helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given the question bank, notifications and coach', (sessionBuilder, endpoints) {
    initAuthServicesForTests();

    late FakeLlm llm;
    setUp(() {
      llm = FakeLlm();
      AiService.testClient = llm;
      AiService.testRatePerHour = null;
    });
    tearDown(() {
      AiService.testClient = null;
      AiService.testRatePerHour = null;
    });

    Session db() => sessionBuilder.build();
    Future<TestUser> user(String email) => createTestUser(sessionBuilder, email: email);
    DateTime daysAgo(int d) => DateTime.now().toUtc().subtract(Duration(days: d));
    Future<TestUser> admin() async {
      final a = await user('admin@example.com');
      final me = await endpoints.profile.getMyProfile(a.session);
      await AppUserProfile.db.updateRow(db(), me.profile.copyWith(role: UserRole.admin));
      return a;
    }

    QuestionBank draft({int? id, String text = 'Explain how a hash map handles collisions.'}) =>
        QuestionBank(
          id: id,
          category: QuestionCategory.technical,
          subject: 'DSA',
          topic: 'Hashing',
          difficulty: Difficulty.intermediate,
          text: text,
          explanation: 'Chaining or open addressing.',
          sampleAnswer: 'A model answer.',
          tags: const ['hash'],
        );

    group('question bank', () {
      test('requires sign-in', () async {
        await expectLater(endpoints.questionBank.searchQuestions(sessionBuilder), throwsA(anything));
        await expectLater(endpoints.questionBank.toggleBookmark(sessionBuilder, 1), throwsA(anything));
      });

      test('lists questions without model answers and offers the subject list', () async {
        final alice = await user('a@example.com');
        await QuestionBankService.seedIfEmpty(db());
        final page = await endpoints.questionBank.searchQuestions(alice.session, limit: 10);
        expect(page.total, greaterThan(50));
        expect(page.items, hasLength(10));
        expect(page.items.every((i) => i.question.sampleAnswer == null && i.question.explanation == null),
            isTrue);
        expect(page.subjects, isNotEmpty);
      });

      test('filters by category, difficulty, subject and text', () async {
        final alice = await user('a@example.com');
        await QuestionBankService.seedIfEmpty(db());
        final hr = await endpoints.questionBank
            .searchQuestions(alice.session, category: QuestionCategory.hr, limit: 50);
        expect(hr.items, isNotEmpty);
        expect(hr.items.every((i) => i.question.category == QuestionCategory.hr), isTrue);
        final adv = await endpoints.questionBank
            .searchQuestions(alice.session, difficulty: Difficulty.advanced, limit: 50);
        expect(adv.items.every((i) => i.question.difficulty == Difficulty.advanced), isTrue);
        final subject = hr.subjects.first;
        final bySubject =
            await endpoints.questionBank.searchQuestions(alice.session, subject: subject, limit: 50);
        expect(bySubject.items.every((i) => i.question.subject == subject), isTrue);
        final word = hr.items.first.question.text.split(' ').firstWhere((w) => w.length > 4);
        final byText = await endpoints.questionBank
            .searchQuestions(alice.session, text: word.toUpperCase(), limit: 50);
        expect(byText.total, greaterThan(0));
        final none = await endpoints.questionBank.searchQuestions(alice.session, text: 'qqqzzzxxx');
        expect(none.total, 0);
      });

      test('getQuestion returns the explanation and model answer', () async {
        final alice = await user('a@example.com');
        final admin1 = await admin();
        final saved = await endpoints.questionBank.adminSaveQuestion(admin1.session, draft());
        final item = await endpoints.questionBank.getQuestion(alice.session, saved.id!);
        expect(item.question.sampleAnswer, 'A model answer.');
        expect(item.question.explanation, isNotNull);
        expect(item.bookmarked, isFalse);
        await expectLater(endpoints.questionBank.getQuestion(alice.session, 999999), appException('notFound'));
      });

      test('bookmarks toggle per user and can be filtered', () async {
        final alice = await user('a@example.com');
        final bob = await user('b@example.com');
        await QuestionBankService.seedIfEmpty(db());
        final first = (await endpoints.questionBank.searchQuestions(alice.session, limit: 1)).items.first;
        expect(await endpoints.questionBank.toggleBookmark(alice.session, first.question.id!), isTrue);
        final mine = await endpoints.questionBank
            .searchQuestions(alice.session, bookmarkedOnly: true);
        expect(mine.items.map((i) => i.question.id), [first.question.id]);
        expect(mine.items.single.bookmarked, isTrue);
        // Bob sees none of Alice's bookmarks.
        final theirs = await endpoints.questionBank.searchQuestions(bob.session, bookmarkedOnly: true);
        expect(theirs.total, 0);
        expect(await endpoints.questionBank.toggleBookmark(alice.session, first.question.id!), isFalse);
        expect(await BookmarkedQuestion.db.count(db()), 0);
        await expectLater(endpoints.questionBank.toggleBookmark(alice.session, 999999), appException('notFound'));
      });

      test('a normal user cannot manage questions', () async {
        final alice = await user('a@example.com');
        await expectLater(endpoints.questionBank.adminSaveQuestion(alice.session, draft()), appException('forbidden'));
        await expectLater(endpoints.questionBank.adminDeleteQuestion(alice.session, 1), appException('forbidden'));
        await expectLater(endpoints.questionBank.adminListQuestions(alice.session), appException('forbidden'));
      });

      test('an admin can create, edit, deactivate and delete, with validation', () async {
        final a = await admin();
        final saved = await endpoints.questionBank.adminSaveQuestion(a.session, draft());
        expect(saved.id, isNotNull);
        expect(saved.isDemo, isFalse);
        final edited = await endpoints.questionBank
            .adminSaveQuestion(a.session, saved.copyWith(text: 'Explain hash map resizing in detail.'));
        expect(edited.id, saved.id);
        expect(edited.text, startsWith('Explain hash map resizing'));
        expect(edited.createdAt, saved.createdAt);
        // Inactive questions disappear from the learner list but stay in the admin list.
        await endpoints.questionBank.adminSaveQuestion(a.session, edited.copyWith(isActive: false));
        expect((await endpoints.questionBank.searchQuestions(a.session)).total, 0);
        expect(await endpoints.questionBank.adminListQuestions(a.session), hasLength(1));
        await expectLater(
            endpoints.questionBank.adminSaveQuestion(a.session, draft(text: 'Too short')), appException('validation'));
        await expectLater(
            endpoints.questionBank.adminSaveQuestion(a.session, draft().copyWith(subject: '  ')),
            appException('validation'));
        await expectLater(
            endpoints.questionBank.adminSaveQuestion(a.session, draft(id: 999999)), appException('notFound'));
        await endpoints.questionBank.adminDeleteQuestion(a.session, saved.id!);
        expect(await QuestionBank.db.count(db()), 0);
        await expectLater(endpoints.questionBank.adminDeleteQuestion(a.session, saved.id!), appException('notFound'));
        final log = await ActivityLog.db.find(db(), where: (t) => t.action.like('question_%'));
        expect(log.map((l) => l.action), containsAll(['question_created', 'question_updated', 'question_deleted']));
      });
    });

    group('notifications', () {
      test('requires sign-in', () async {
        await expectLater(endpoints.notification.getUnreadCount(sessionBuilder), throwsA(anything));
      });

      test('a brand-new account has none: no reminders before the first interview', () async {
        final alice = await user('a@example.com');
        expect(await endpoints.notification.getUnreadCount(alice.session), 0);
        expect((await endpoints.notification.listNotifications(alice.session)).total, 0);
      });

      test('completing an interview adds one notification, even if completion repeats', () async {
        final alice = await user('a@example.com');
        final i = await seedInterview(db(), alice.id, title: 'Mock', status: SessionStatus.completed);
        await NotificationService.interviewCompleted(db(), alice.id, i);
        await NotificationService.interviewCompleted(db(), alice.id, i);
        final page = await endpoints.notification.listNotifications(alice.session, limit: 50);
        final done = page.items.where((n) => n.kind == NotificationKind.interviewCompleted);
        expect(done, hasLength(1));
        expect(done.single.link, '/app/interview/${i.id}');
      });

      test('mark read, mark all read, delete and the unread count', () async {
        final alice = await user('a@example.com');
        for (var n = 0; n < 3; n++) {
          await NotificationService.notify(db(), alice.id,
              kind: NotificationKind.system, title: 'N$n', body: 'b');
        }
        var page = await endpoints.notification.listNotifications(alice.session);
        expect(page.unread, 3);
        expect(page.items.first.title, 'N2'); // newest first
        await endpoints.notification.markRead(alice.session, page.items.first.id!);
        expect(await endpoints.notification.getUnreadCount(alice.session), 2);
        await endpoints.notification.markAllRead(alice.session);
        expect(await endpoints.notification.getUnreadCount(alice.session), 0);
        final unreadOnly = await endpoints.notification.listNotifications(alice.session, unreadOnly: true);
        expect(unreadOnly.items, isEmpty);
        await endpoints.notification.deleteNotification(alice.session, page.items.first.id!);
        page = await endpoints.notification.listNotifications(alice.session);
        expect(page.total, 2);
      });

      test('a user cannot read, mark or delete someone else\'s notification', () async {
        final alice = await user('a@example.com');
        final bob = await user('b@example.com');
        final n = await NotificationService.notify(db(), bob.id,
            kind: NotificationKind.system, title: 'Private', body: 'b');
        await expectLater(endpoints.notification.markRead(alice.session, n!.id!), appException('notFound'));
        await expectLater(endpoints.notification.deleteNotification(alice.session, n.id!), appException('notFound'));
        expect((await endpoints.notification.listNotifications(alice.session)).total, 0);
        expect((await AppNotification.db.findById(db(), n.id!))!.isRead, isFalse);
      });

      test('respects the user\'s notification switches', () async {
        final alice = await user('a@example.com');
        await endpoints.profile.getMyProfile(alice.session);
        final s = await UserSettings.db.findFirstRow(db(), where: (t) => t.authUserId.equals(alice.id));
        if (s == null) {
          await UserSettings.db.insertRow(db(), UserSettings(authUserId: alice.id, notifyInterviewComplete: false));
        } else {
          await UserSettings.db.updateRow(db(), s.copyWith(notifyInterviewComplete: false));
        }
        final i = await seedInterview(db(), alice.id);
        await NotificationService.interviewCompleted(db(), alice.id, i);
        await NotificationService.reportReady(db(), alice.id, i, 70);
        expect(await AppNotification.db.count(db()), 0);
      });

      test('a daily reminder appears once for a user who has not practised today', () async {
        final alice = await user('a@example.com');
        // 10 days ago, so no weekly summary is due as well.
        await seedInterview(db(), alice.id, startedAt: daysAgo(10), finalScore: 70);
        expect(await endpoints.notification.getUnreadCount(alice.session), 1);
        expect(await endpoints.notification.getUnreadCount(alice.session), 1); // not duplicated
        final n = (await endpoints.notification.listNotifications(alice.session)).items.single;
        expect(n.kind, NotificationKind.dailyReminder);
        expect(n.link, '/app/interview/new');
      });

      test('no daily reminder when the user already practised today', () async {
        final alice = await user('a@example.com');
        await seedInterview(db(), alice.id, startedAt: DateTime.now().toUtc());
        await endpoints.notification.getUnreadCount(alice.session);
        final kinds = (await endpoints.notification.listNotifications(alice.session)).items.map((n) => n.kind);
        expect(kinds, isNot(contains(NotificationKind.dailyReminder)));
      });

      test('the weekly summary uses real counts and is not repeated within a week', () async {
        final alice = await user('a@example.com');
        await seedInterview(db(), alice.id, startedAt: daysAgo(1), finalScore: 80, elapsedSeconds: 600);
        await seedInterview(db(), alice.id, startedAt: daysAgo(3), finalScore: 60, elapsedSeconds: 300,
            status: SessionStatus.abandoned);
        await endpoints.notification.getUnreadCount(alice.session);
        await endpoints.notification.getUnreadCount(alice.session);
        final weekly = (await endpoints.notification.listNotifications(alice.session, limit: 50))
            .items
            .where((n) => n.kind == NotificationKind.weeklySummary)
            .toList();
        expect(weekly, hasLength(1));
        expect(weekly.single.body, contains('started 2 interviews'));
        expect(weekly.single.body, contains('(1 completed)'));
        expect(weekly.single.body, contains('15 minutes'));
      });

      test('no weekly summary when nothing was practised in the last 7 days', () async {
        final alice = await user('a@example.com');
        await seedInterview(db(), alice.id, startedAt: daysAgo(20), finalScore: 80);
        await endpoints.notification.getUnreadCount(alice.session);
        final kinds = (await endpoints.notification.listNotifications(alice.session)).items.map((n) => n.kind);
        expect(kinds, isNot(contains(NotificationKind.weeklySummary)));
      });

      test('keeps at most 200 per user, dropping the oldest', () async {
        final alice = await user('a@example.com');
        for (var n = 0; n < NotificationService.maxPerUser + 3; n++) {
          await NotificationService.notify(db(), alice.id,
              kind: NotificationKind.system, title: 'N$n', body: 'b');
        }
        expect(await AppNotification.db.count(db()), NotificationService.maxPerUser);
        final titles = (await AppNotification.db.find(db())).map((n) => n.title);
        expect(titles, isNot(contains('N0')));
        expect(titles, contains('N${NotificationService.maxPerUser + 2}'));
      });
    });

    group('coach', () {
      /// Alice is strong in DBMS and weak in OS and Networks.
      Future<TestUser> scored() async {
        final alice = await user('a@example.com');
        final i = await seedInterview(db(), alice.id, finalScore: 65);
        var n = 0;
        Future<void> add(String topic, double score, {List<String> study = const []}) =>
            seedScored(db(), alice.id, i,
                category: QuestionCategory.technical, topic: topic, score: score,
                studyTopics: study, index: n++);
        await add('DBMS', 90);
        await add('DBMS', 80);
        await add('Operating Systems', 40, study: ['Process scheduling']);
        await add('Operating Systems', 50, study: ['Process scheduling', 'Deadlocks']);
        await add('Computer Networks', 30, study: ['TCP/IP']);
        return alice;
      }

      test('requires sign-in', () async {
        await expectLater(endpoints.coach.getPlan(sessionBuilder), throwsA(anything));
        await expectLater(endpoints.coach.generateAiPlan(sessionBuilder), throwsA(anything));
      });

      test('with no scored answers it says so and recommends nothing', () async {
        final alice = await user('a@example.com');
        final plan = await endpoints.coach.getPlan(alice.session);
        expect(plan.basedOnAnswers, 0);
        expect(plan.summary, contains('no scored answers'));
        expect(plan.recommendations, isEmpty);
        expect(plan.weakTopics, isEmpty);
        expect(plan.practiceQuestions, isEmpty);
      });

      test('with one scored topic it says so instead of inventing a weak and a strong one', () async {
        final alice = await user('a@example.com');
        final i = await seedInterview(db(), alice.id, finalScore: 60);
        await seedScored(db(), alice.id, i, category: QuestionCategory.technical, topic: 'SQL', score: 60);
        final plan = await endpoints.coach.getPlan(alice.session);
        expect(plan.summary,
            'Based on 1 scored answer: your only scored topic so far is SQL (60/100). '
            'Answer questions on other topics to see where you are strongest and weakest.');
        expect(plan.summary, isNot(contains('  ')));
      });

      test('names the strong and weak topics from the real scores', () async {
        final alice = await scored();
        final plan = await endpoints.coach.getPlan(alice.session);
        expect(plan.basedOnAnswers, 5);
        expect(plan.weakTopics.map((t) => t.topic), ['Computer Networks', 'Operating Systems']);
        expect(plan.strongTopics.map((t) => t.topic), ['DBMS']);
        expect(plan.summary,
            'Based on 5 scored answers: You are performing well in DBMS (85/100) but need improvement in '
            'Computer Networks (30/100) and Operating Systems (45/100). Practise Process scheduling next.');
      });

      test('builds topic, study, skill, daily goal and weekly plan rows labelled computed', () async {
        final alice = await scored();
        final plan = await endpoints.coach.getPlan(alice.session);
        List<LearningRecommendation> of(RecommendationKind k) =>
            plan.recommendations.where((r) => r.kind == k).toList();
        expect(of(RecommendationKind.topic).map((r) => r.topic), ['Computer Networks', 'Operating Systems']);
        expect(of(RecommendationKind.resource).map((r) => r.topic), contains('Process scheduling'));
        expect(of(RecommendationKind.dailyGoal), hasLength(1));
        expect(of(RecommendationKind.dailyGoal).single.body, contains('Computer Networks'));
        expect(of(RecommendationKind.weeklyPlan), hasLength(5));
        expect(plan.recommendations.every((r) => r.source == ContentSource.computed), isTrue);
        // Nothing is made up about resources: only topic names, no links.
        expect(plan.recommendations.any((r) => r.body.contains('http')), isFalse);
      });

      test('refreshing does not pile up duplicate rows', () async {
        final alice = await scored();
        final first = (await endpoints.coach.getPlan(alice.session)).recommendations.length;
        final second = (await endpoints.coach.getPlan(alice.session)).recommendations.length;
        expect(second, first);
        expect(await LearningRecommendation.db.count(db()), first);
      });

      test('a dismissed recommendation stays dismissed after a refresh', () async {
        final alice = await scored();
        final plan = await endpoints.coach.getPlan(alice.session);
        final target = plan.recommendations.firstWhere((r) => r.kind == RecommendationKind.topic);
        await endpoints.coach.dismissRecommendation(alice.session, target.id!);
        final after = await endpoints.coach.getPlan(alice.session);
        expect(after.recommendations.any((r) => r.title == target.title && r.kind == target.kind), isFalse);
      });

      test('cannot dismiss someone else\'s recommendation', () async {
        final alice = await scored();
        final bob = await user('b@example.com');
        final plan = await endpoints.coach.getPlan(alice.session);
        await expectLater(
            endpoints.coach.dismissRecommendation(bob.session, plan.recommendations.first.id!),
            appException('notFound'));
        expect((await endpoints.coach.getPlan(bob.session)).recommendations, isEmpty);
      });

      test('suggests bank questions for weak subjects that have not been asked', () async {
        final alice = await scored();
        await QuestionBank.db.insertRow(
            db(),
            draft().copyWith(subject: 'Operating Systems', topic: 'Scheduling', text: 'What is a context switch really?'));
        final plan = await endpoints.coach.getPlan(alice.session);
        expect(plan.practiceQuestions.map((q) => q.question.subject), contains('Operating Systems'));
        expect(plan.practiceQuestions.every((q) => q.question.sampleAnswer == null), isTrue);
      });

      test('the AI plan fails clearly when AI is not set up', () async {
        final alice = await scored();
        AiService.testClient = null;
        await expectLater(endpoints.coach.generateAiPlan(alice.session), throwsA(isA<AppException>()));
      });

      test('the AI plan needs scored answers', () async {
        final alice = await user('a@example.com');
        await expectLater(endpoints.coach.generateAiPlan(alice.session), appException('validation'));
        expect(llm.calls, 0);
      });

      test('the AI plan sends only topic names and averages, then stores labelled AI rows', () async {
        final alice = await scored();
        llm.reply(jsonEncode({
          'dailyGoal': 'Spend 20 minutes on TCP/IP handshakes.',
          'weeklyPlan': [
            {'title': 'Mon: Networks', 'body': 'Review the three-way handshake.'},
            {'title': 'Tue: OS', 'body': 'Practise round-robin scheduling.'},
            {'title': 'Wed: Mock', 'body': 'Take a 10-minute interview.'},
          ],
        }));
        final plan = await endpoints.coach.generateAiPlan(alice.session);
        final sent = llm.requests.single;
        expect(sent.user, contains('Computer Networks'));
        expect(sent.user, isNot(contains('An answer written by the user.')));
        expect(sent.user, isNot(contains('a@example.com')));
        final ai = plan.recommendations.where((r) => r.source == ContentSource.ai).toList();
        expect(ai.where((r) => r.kind == RecommendationKind.weeklyPlan), hasLength(3));
        expect(ai.where((r) => r.kind == RecommendationKind.dailyGoal).single.body, contains('TCP/IP'));
        // The rule-based daily goal and weekly plan were replaced, topic rows kept.
        expect(
            plan.recommendations
                .where((r) => r.source == ContentSource.computed && r.kind == RecommendationKind.weeklyPlan),
            isEmpty);
        expect(plan.recommendations.any((r) => r.kind == RecommendationKind.topic), isTrue);
        // A later refresh does not overwrite the AI plan.
        final again = await endpoints.coach.getPlan(alice.session);
        expect(again.recommendations.where((r) => r.source == ContentSource.ai), hasLength(4));
      });

      test('an unusable AI reply stores nothing and says so', () async {
        final alice = await scored();
        await endpoints.coach.getPlan(alice.session);
        final before = await LearningRecommendation.db.count(db());
        llm.reply('{"dailyGoal": "", "weeklyPlan": []}');
        await expectLater(endpoints.coach.generateAiPlan(alice.session), appException('aiFailure'));
        expect(await LearningRecommendation.db.count(db()), before);
      });

      test('the AI plan is refused when the user switched AI processing off', () async {
        final alice = await scored();
        await endpoints.profile.getMyProfile(alice.session);
        final s = await UserSettings.db.findFirstRow(db(), where: (t) => t.authUserId.equals(alice.id));
        if (s == null) {
          await UserSettings.db.insertRow(db(), UserSettings(authUserId: alice.id, allowAiProcessing: false));
        } else {
          await UserSettings.db.updateRow(db(), s.copyWith(allowAiProcessing: false));
        }
        await expectLater(endpoints.coach.generateAiPlan(alice.session), appException('aiDisabled'));
        expect(llm.calls, 0);
      });

      test('building a report refreshes the coach and notifies the user', () async {
        // The coach reads evaluations; CoachService.refreshQuietly is what the report calls.
        final alice = await scored();
        await CoachService.refreshQuietly(db(), alice.id);
        expect(await LearningRecommendation.db.count(db()), greaterThan(0));
        final kinds = (await AppNotification.db.find(db())).map((n) => n.kind);
        expect(kinds, contains(NotificationKind.recommendedChallenge));
      });
    });
  });
}
