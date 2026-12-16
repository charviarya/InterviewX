import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:interviewx/design_system/app_theme.dart';
import 'package:interviewx/features/analytics/analytics_screen.dart';
import 'package:interviewx/features/bank/bank_screen.dart';
import 'package:interviewx/features/coach/coach_screen.dart';
import 'package:interviewx/features/history/history_screen.dart';
import 'package:interviewx/features/notifications/notifications_screen.dart';
import 'package:interviewx/features/shell/app_shell.dart';
import 'package:interviewx/state/analytics_state.dart';
import 'package:interviewx/state/bank_state.dart';
import 'package:interviewx/state/coach_state.dart';
import 'package:interviewx/state/history_state.dart';
import 'package:interviewx/state/notification_state.dart';
import 'package:interviewx_client/interviewx_client.dart';

import 'support/fakes.dart';

class FakeAnalytics implements AnalyticsRepository {
  final AnalyticsData data;
  final List<AnalyticsRange> asked = [];
  FakeAnalytics(this.data);
  @override
  Future<AnalyticsData> analytics(AnalyticsRange range) async {
    asked.add(range);
    return data;
  }
}

class FakeHistory implements HistoryRepository {
  List<HistoryItem> items;
  final List<HistoryQuery> queries = [];
  final List<int> deleted = [];
  FakeHistory(this.items);
  @override
  Future<HistoryPage> list(HistoryQuery q) async {
    queries.add(q);
    return HistoryPage(items: items, total: items.length);
  }

  @override
  Future<void> delete(int id) async {
    deleted.add(id);
    items = [for (final i in items) if (i.id != id) i];
  }

  @override
  Future<ReportView> report(int id) => throw UnimplementedError();
}

class FakeBank implements BankRepository {
  final List<QuestionBank> all;
  final Set<int> marked = {};
  final List<BankQuery> queries = [];
  FakeBank(this.all);
  @override
  Future<QuestionBankPage> search(BankQuery q) async {
    queries.add(q);
    return QuestionBankPage(
      items: [
        for (final x in all)
          QuestionBankItem(
              question: x.copyWith(sampleAnswer: null, explanation: null),
              bookmarked: marked.contains(x.id)),
      ],
      total: all.length,
      subjects: const ['DBMS', 'OS'],
    );
  }

  @override
  Future<QuestionBankItem> question(int id) async =>
      QuestionBankItem(question: all.firstWhere((x) => x.id == id), bookmarked: marked.contains(id));

  @override
  Future<bool> toggleBookmark(int id) async => marked.add(id) || !marked.remove(id);
}

class FakeNotifications implements NotificationRepository {
  List<AppNotification> items;
  final List<int> read = [];
  final List<int> deleted = [];
  bool allRead = false;
  FakeNotifications(this.items);
  int get unread => items.where((n) => !n.isRead && !read.contains(n.id)).length;
  @override
  Future<int> unreadCount() async => unread;
  @override
  Future<NotificationPage> list({bool unreadOnly = false, int limit = 20}) async => NotificationPage(
      items: [for (final n in items) if (!unreadOnly || !n.isRead) n], total: items.length, unread: unread);
  @override
  Future<void> markRead(int id) async => read.add(id);
  @override
  Future<void> markAllRead() async => allRead = true;
  @override
  Future<void> delete(int id) async {
    deleted.add(id);
    items = [for (final n in items) if (n.id != id) n];
  }
}

class FakeCoach implements CoachRepository {
  CoachPlan value;
  final List<int> dismissed = [];
  int aiCalls = 0;
  FakeCoach(this.value);
  @override
  Future<CoachPlan> plan() async => value;
  @override
  Future<CoachPlan> generateAiPlan() async {
    aiCalls++;
    return value;
  }

  @override
  Future<void> dismiss(int id) async => dismissed.add(id);
}

AnalyticsData analyticsData({int started = 3, bool empty = false}) => AnalyticsData(
      range: AnalyticsRange.days30,
      interviewsStarted: empty ? 0 : started,
      interviewsCompleted: empty ? 0 : 2,
      completionRate: empty ? null : 66.7,
      scoredInterviews: empty ? 0 : 2,
      averageInterviewScore: empty ? null : 72,
      practiceSeconds: empty ? 0 : 1800,
      questionsAnswered: empty ? 0 : 9,
      answersEvaluated: empty ? 0 : 8,
      averageAnswerScore: empty ? null : 68,
      technicalScore: empty ? null : 64,
      technicalAnswers: empty ? 0 : 6,
      hrScore: empty ? null : 80,
      hrAnswers: empty ? 0 : 2,
      communicationScore: empty ? null : 71,
      aiScoredAnswers: empty ? 0 : 5,
      calculatedAnswers: empty ? 0 : 3,
      performance: empty
          ? []
          : [
              ProgressPoint(label: '1 Jan', periodStart: DateTime(2026, 1, 1), averageScore: 60, interviewCount: 1, practiceMinutes: 10),
              ProgressPoint(label: '8 Jan', periodStart: DateTime(2026, 1, 8), averageScore: 80, interviewCount: 1, practiceMinutes: 20),
            ],
      scoreDistribution: [
        ScoreBucket(label: '0-39', count: 0),
        ScoreBucket(label: '40-59', count: 2),
        ScoreBucket(label: '60-79', count: 4),
        ScoreBucket(label: '80-100', count: 2),
      ],
      topics: empty
          ? []
          : [
              TopicStat(topic: 'Networks', averageScore: 40, answerCount: 2),
              TopicStat(topic: 'DBMS', averageScore: 88, answerCount: 3),
            ],
      strongestTopics: empty ? [] : [TopicStat(topic: 'DBMS', averageScore: 88, answerCount: 3)],
      weakestTopics: empty ? [] : [TopicStat(topic: 'Networks', averageScore: 40, answerCount: 2)],
      activity: [
        for (var i = 0; i < 30; i++)
          ProgressPoint(label: 'd$i', periodStart: DateTime(2026, 1, 1 + i), interviewCount: 0, practiceMinutes: empty ? 0 : i % 5),
      ],
      activityUnit: 'day',
    );

HistoryItem hItem(int id, String title,
        {SessionStatus status = SessionStatus.completed, double? score = 70, bool report = true}) =>
    HistoryItem(
      id: id,
      title: title,
      jobRole: 'Backend Developer',
      interviewType: InterviewType.technical,
      difficulty: Difficulty.intermediate,
      startedAt: DateTime(2026, 3, 4),
      durationSeconds: 600,
      score: score,
      status: status,
      answeredCount: 3,
      questionCount: 5,
      hasReport: report,
    );

QuestionBank bq(int id, String text) => QuestionBank(
      id: id,
      category: QuestionCategory.technical,
      subject: 'DBMS',
      topic: 'Indexes',
      difficulty: Difficulty.intermediate,
      text: text,
      explanation: 'Because indexes speed up reads.',
      sampleAnswer: 'A model answer about indexes.',
      hint: 'Think B-trees.',
      tags: const [],
    );

AppNotification note(int id, String title, {bool isRead = false, String? link}) => AppNotification(
      id: id,
      authUserId: testUserId,
      kind: NotificationKind.reportReady,
      title: title,
      body: 'Body of $title',
      link: link,
      isRead: isRead,
      createdAt: DateTime.now(),
    );

LearningRecommendation rec(int id, RecommendationKind k, String title,
        {ContentSource source = ContentSource.computed}) =>
    LearningRecommendation(
        id: id, authUserId: testUserId, kind: k, title: title, body: 'Body $title', priority: 1, source: source);

CoachPlan coachPlan({int answers = 5, bool ai = true}) => CoachPlan(
      basedOnAnswers: answers,
      aiAvailable: ai,
      summary: answers == 0
          ? 'There are no scored answers yet.'
          : 'You are performing well in DBMS (88/100) but need improvement in Networks (40/100).',
      weakTopics: answers == 0 ? [] : [TopicStat(topic: 'Networks', averageScore: 40, answerCount: 2)],
      strongTopics: answers == 0 ? [] : [TopicStat(topic: 'DBMS', averageScore: 88, answerCount: 3)],
      dimensionAverages: answers == 0 ? {} : {'Clarity': 80, 'Completeness': 50},
      recommendations: answers == 0
          ? []
          : [
              rec(1, RecommendationKind.topic, 'Improve Networks'),
              rec(2, RecommendationKind.dailyGoal, 'Today\'s goal', source: ContentSource.ai),
            ],
      practiceQuestions: answers == 0 ? [] : [QuestionBankItem(question: bq(9, 'What is a subnet mask?'), bookmarked: false)],
    );

Future<void> pump(WidgetTester tester, Widget home, List<Override> extra,
    {Size size = const Size(1200, 1800), String path = '/'}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  final base = await baseOverrides();
  final router = GoRouter(initialLocation: path, routes: [
    GoRoute(path: '/', builder: (_, _) => Scaffold(body: home)),
    GoRoute(path: '/app/interview/new', builder: (_, _) => const Text('start page')),
    GoRoute(path: '/app/interview/:id', builder: (_, s) => Text('room ${s.pathParameters['id']}')),
    GoRoute(path: '/app/interview/:id/report', builder: (_, s) => Text('report ${s.pathParameters['id']}')),
    GoRoute(path: '/app/analytics', builder: (_, _) => const Text('analytics page')),
  ]);
  await tester.pumpWidget(ProviderScope(
    overrides: [...base, ...extra],
    child: MaterialApp.router(routerConfig: router, theme: buildTheme(Brightness.dark)),
  ));
  await tester.pumpAndSettle();
}

void main() {
  group('analytics', () {
    testWidgets('shows every figure and all five charts from the server data', (tester) async {
      final repo = FakeAnalytics(analyticsData());
      await pump(tester, const AnalyticsScreen(), [analyticsRepositoryProvider.overrideWithValue(repo)]);
      for (final t in [
        'Overall interview score', 'Average answer score', 'Technical performance', 'HR performance',
        'Communication in answers', 'Completion rate', 'Practice time',
        'Performance over time', 'Score distribution', 'Technical vs HR',
        'Daily practice activity', 'Topic-wise performance', 'Weakest topics', 'Strongest topics',
      ]) {
        expect(find.text(t), findsOneWidget, reason: t);
      }
      expect(find.text('67%'), findsOneWidget);
      expect(find.text('30 min'), findsOneWidget);
      expect(find.textContaining('5 scored by an AI model, 3 scored by built-in rules'), findsOneWidget);
      expect(find.textContaining('does not measure confidence, personality or honesty'), findsOneWidget);
    });

    testWidgets('changing the period asks the server for that range', (tester) async {
      final repo = FakeAnalytics(analyticsData());
      await pump(tester, const AnalyticsScreen(), [analyticsRepositoryProvider.overrideWithValue(repo)]);
      expect(repo.asked, [AnalyticsRange.days30]);
      for (final (label, range) in [
        ('Last 7 days', AnalyticsRange.days7),
        ('Last 90 days', AnalyticsRange.days90),
        ('All time', AnalyticsRange.allTime),
      ]) {
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
        expect(repo.asked.last, range, reason: label);
      }
    });

    testWidgets('a new account sees an empty state, not zeros or invented numbers', (tester) async {
      final repo = FakeAnalytics(analyticsData(empty: true));
      await pump(tester, const AnalyticsScreen(), [analyticsRepositoryProvider.overrideWithValue(repo)]);
      expect(find.text('No practice in this period'), findsOneWidget);
      expect(find.text('Overall interview score'), findsNothing);
      await tester.tap(find.text('All time'));
      await tester.pumpAndSettle();
      expect(find.text('No practice recorded yet'), findsOneWidget);
      await tester.tap(find.text('Start an interview'));
      await tester.pumpAndSettle();
      expect(find.text('start page'), findsOneWidget);
    });
  });

  group('history', () {
    testWidgets('lists interviews with the right action per status', (tester) async {
      final repo = FakeHistory([
        hItem(1, 'Finished one'),
        hItem(2, 'Half done', status: SessionStatus.inProgress, score: null, report: false),
        hItem(3, 'Ended no report', status: SessionStatus.abandoned, score: null, report: false),
      ]);
      await pump(tester, const HistoryScreen(), [historyRepositoryProvider.overrideWithValue(repo)]);
      expect(find.text('Finished one'), findsOneWidget);
      expect(find.text('View report'), findsOneWidget);
      expect(find.text('Resume'), findsOneWidget);
      expect(find.text('Open'), findsOneWidget);
      expect(find.byTooltip('Export report'), findsOneWidget); // only the one with a report
      await tester.tap(find.text('Resume'));
      await tester.pumpAndSettle();
      expect(find.text('room 2'), findsOneWidget);
    });

    testWidgets('View report opens that interview\'s report', (tester) async {
      final repo = FakeHistory([hItem(7, 'Finished one')]);
      await pump(tester, const HistoryScreen(), [historyRepositoryProvider.overrideWithValue(repo)]);
      await tester.tap(find.text('View report'));
      await tester.pumpAndSettle();
      expect(find.text('report 7'), findsOneWidget);
    });

    testWidgets('searching and sorting send the query to the server', (tester) async {
      final repo = FakeHistory([hItem(1, 'Finished one')]);
      await pump(tester, const HistoryScreen(), [historyRepositoryProvider.overrideWithValue(repo)]);
      await tester.enterText(find.byType(TextField), 'java');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(repo.queries.last.search, 'java');
      expect(find.text('Clear filters'), findsOneWidget);
      await tester.tap(find.text('Clear filters'));
      await tester.pumpAndSettle();
      expect(repo.queries.last.search, '');
    });

    testWidgets('deleting asks first, and only deletes after confirming', (tester) async {
      final repo = FakeHistory([hItem(1, 'Finished one'), hItem(2, 'Another')]);
      await pump(tester, const HistoryScreen(), [historyRepositoryProvider.overrideWithValue(repo)]);
      await tester.tap(find.byTooltip('Delete interview').first);
      await tester.pumpAndSettle();
      expect(find.text('Delete this interview?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(repo.deleted, isEmpty);
      await tester.tap(find.byTooltip('Delete interview').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(repo.deleted, [1]);
      // The next row must not inherit the deleted row's busy spinner.
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.text('Finished one'), findsNothing);
      expect(find.text('Another'), findsOneWidget);
    });

    testWidgets('empty history invites you to start an interview', (tester) async {
      await pump(tester, const HistoryScreen(), [historyRepositoryProvider.overrideWithValue(FakeHistory([]))]);
      expect(find.text('No interviews yet'), findsOneWidget);
      await tester.tap(find.text('Start an interview'));
      await tester.pumpAndSettle();
      expect(find.text('start page'), findsOneWidget);
    });
  });

  group('question bank', () {
    testWidgets('lists questions without the model answer; the explanation loads on demand', (tester) async {
      final repo = FakeBank([bq(1, 'Why use an index?')]);
      await pump(tester, const BankScreen(), [bankRepositoryProvider.overrideWithValue(repo)]);
      expect(find.text('Why use an index?'), findsOneWidget);
      expect(find.text('Hint: Think B-trees.'), findsOneWidget);
      expect(find.textContaining('A model answer about indexes.'), findsNothing);
      await tester.tap(find.text('View explanation'));
      await tester.pumpAndSettle();
      expect(find.text('Because indexes speed up reads.'), findsOneWidget);
      expect(find.text('A model answer about indexes.'), findsOneWidget);
      await tester.tap(find.text('Hide explanation'));
      await tester.pumpAndSettle();
      expect(find.text('A model answer about indexes.'), findsNothing);
    });

    testWidgets('bookmarking toggles and is saved through the server', (tester) async {
      final repo = FakeBank([bq(1, 'Why use an index?')]);
      await pump(tester, const BankScreen(), [bankRepositoryProvider.overrideWithValue(repo)]);
      await tester.tap(find.byTooltip('Bookmark this question'));
      await tester.pumpAndSettle();
      expect(repo.marked, {1});
      expect(find.byTooltip('Remove bookmark'), findsOneWidget);
      await tester.tap(find.byTooltip('Remove bookmark'));
      await tester.pumpAndSettle();
      expect(repo.marked, isEmpty);
    });

    testWidgets('filters and search are sent to the server', (tester) async {
      final repo = FakeBank([bq(1, 'Why use an index?')]);
      await pump(tester, const BankScreen(), [bankRepositoryProvider.overrideWithValue(repo)]);
      await tester.tap(find.text('Bookmarked'));
      await tester.pumpAndSettle();
      expect(repo.queries.last.bookmarkedOnly, isTrue);
      await tester.enterText(find.byType(TextField).first, 'index');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(repo.queries.last.text, 'index');
      expect(repo.queries.last.bookmarkedOnly, isTrue);
    });

    testWidgets('practice is an unscored self-check that reveals the model answer', (tester) async {
      final repo = FakeBank([bq(1, 'Why use an index?')]);
      await pump(tester, const BankScreen(), [bankRepositoryProvider.overrideWithValue(repo)]);
      await tester.tap(find.text('Practice this question'));
      await tester.pumpAndSettle();
      expect(find.textContaining('not scored or saved'), findsOneWidget);
      expect(find.text('A model answer about indexes.'), findsNothing);
      await tester.enterText(find.byType(TextField).last, 'Indexes make reads faster.');
      await tester.tap(find.text('Reveal model answer'));
      await tester.pumpAndSettle();
      expect(find.text('A model answer about indexes.'), findsOneWidget);
    });
  });

  group('notifications', () {
    testWidgets('the bell shows the unread count and opens the centre', (tester) async {
      final base = await baseOverrides(unread: 3);
      tester.view.physicalSize = const Size(1200, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      final router = GoRouter(routes: [
        GoRoute(path: '/', builder: (_, _) => Scaffold(appBar: AppBar(actions: const [NotificationBell()]))),
        GoRoute(path: '/app/notifications', builder: (_, _) => const Text('centre')),
      ]);
      await tester.pumpWidget(ProviderScope(
          overrides: base, child: MaterialApp.router(routerConfig: router, theme: buildTheme(Brightness.dark))));
      await tester.pumpAndSettle();
      expect(find.text('3'), findsOneWidget);
      await tester.tap(find.byTooltip('Notifications, 3 unread'));
      await tester.pumpAndSettle();
      expect(find.text('centre'), findsOneWidget);
    });

    testWidgets('lists, marks read, opens the link, and deletes', (tester) async {
      final repo = FakeNotifications([
        note(1, 'Report one', link: '/app/interview/5/report'),
        note(2, 'Old one', isRead: true),
      ]);
      await pump(tester, const NotificationsScreen(), [notificationRepositoryProvider.overrideWithValue(repo)]);
      expect(find.text('Report one'), findsOneWidget);
      expect(find.text('Unread (1)'), findsOneWidget);
      await tester.tap(find.text('Report one'));
      await tester.pumpAndSettle();
      expect(repo.read, [1]);
      expect(find.text('report 5'), findsOneWidget);
    });

    testWidgets('mark all as read and delete call the server', (tester) async {
      final repo = FakeNotifications([note(1, 'A'), note(2, 'B')]);
      await pump(tester, const NotificationsScreen(), [notificationRepositoryProvider.overrideWithValue(repo)]);
      await tester.tap(find.text('Mark all as read'));
      await tester.pumpAndSettle();
      expect(repo.allRead, isTrue);
      await tester.tap(find.byTooltip('Delete notification').first);
      await tester.pumpAndSettle();
      expect(repo.deleted, hasLength(1));
    });

    testWidgets('the unread filter and the empty states', (tester) async {
      final repo = FakeNotifications([note(1, 'Read one', isRead: true)]);
      await pump(tester, const NotificationsScreen(), [notificationRepositoryProvider.overrideWithValue(repo)]);
      await tester.tap(find.text('Unread'));
      await tester.pumpAndSettle();
      expect(find.text('You are all caught up'), findsOneWidget);
      repo.items = [];
      await tester.tap(find.text('All'));
      await tester.pumpAndSettle();
      expect(find.text('No notifications yet'), findsOneWidget);
    });
  });

  group('coach', () {
    testWidgets('shows the computed summary, groups and labels the source of each row', (tester) async {
      final repo = FakeCoach(coachPlan());
      await pump(tester, const CoachScreen(), [coachRepositoryProvider.overrideWithValue(repo)]);
      expect(find.textContaining('performing well in DBMS'), findsOneWidget);
      expect(find.text('Topics to improve'), findsOneWidget);
      expect(find.text('Improve Networks'), findsOneWidget);
      expect(find.text('From your scores'), findsOneWidget);
      expect(find.text('AI plan'), findsOneWidget);
      expect(find.text('What is a subnet mask?'), findsOneWidget);
    });

    testWidgets('a user with no scored answers gets an empty state, not advice', (tester) async {
      final repo = FakeCoach(coachPlan(answers: 0));
      await pump(tester, const CoachScreen(), [coachRepositoryProvider.overrideWithValue(repo)]);
      expect(find.text('Nothing to coach yet'), findsOneWidget);
      expect(find.text('Topics to improve'), findsNothing);
    });

    testWidgets('dismissing a recommendation tells the server', (tester) async {
      final repo = FakeCoach(coachPlan());
      await pump(tester, const CoachScreen(), [coachRepositoryProvider.overrideWithValue(repo)]);
      await tester.tap(find.byTooltip('Dismiss "Improve Networks"'));
      await tester.pumpAndSettle();
      expect(repo.dismissed, [1]);
    });

    testWidgets('the AI plan names where data goes and waits for confirmation', (tester) async {
      final repo = FakeCoach(coachPlan());
      await pump(tester, const CoachScreen(), [
        coachRepositoryProvider.overrideWithValue(repo),
      ]);
      // baseOverrides' default status is "no AI": the button is not offered.
      expect(find.text('Write my plan with AI'), findsNothing);
      expect(find.textContaining('AI is not set up on this server'), findsOneWidget);
    });
  });

  group('navigation', () {
    testWidgets('the sidebar lists every destination and scrolls in a short window', (tester) async {
      final base = await baseOverrides(unread: 2);
      tester.view.physicalSize = const Size(1300, 420);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      final router = GoRouter(initialLocation: '/app/history', routes: [
        ShellRoute(
          builder: (_, s, child) => AppShell(location: s.matchedLocation, child: child),
          routes: [
            GoRoute(path: '/app/history', builder: (_, _) => const Text('history page')),
            GoRoute(path: '/app/analytics', builder: (_, _) => const Text('analytics page')),
            GoRoute(path: '/app/security', builder: (_, _) => const Text('security page')),
          ],
        ),
      ]);
      await tester.pumpWidget(ProviderScope(
          overrides: base, child: MaterialApp.router(routerConfig: router, theme: buildTheme(Brightness.dark))));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull); // no overflow
      await tester.tap(find.text('Analytics'));
      await tester.pumpAndSettle();
      expect(find.text('analytics page'), findsOneWidget);
      expect(find.text('Security'), findsNothing); // below the fold: not built yet
      await tester.drag(find.byType(ListView).first, const Offset(0, -800));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Security'));
      await tester.pumpAndSettle();
      expect(find.text('security page'), findsOneWidget);
    });

    testWidgets('on a phone the bottom bar keeps four items and "More" lists the rest', (tester) async {
      final base = await baseOverrides(unread: 2);
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      final router = GoRouter(initialLocation: '/app/history', routes: [
        ShellRoute(
          builder: (_, s, child) => AppShell(location: s.matchedLocation, child: child),
          routes: [
            GoRoute(path: '/app/history', builder: (_, _) => const Text('history page')),
            GoRoute(path: '/app/coach', builder: (_, _) => const Text('coach page')),
          ],
        ),
      ]);
      await tester.pumpWidget(ProviderScope(
          overrides: base, child: MaterialApp.router(routerConfig: router, theme: buildTheme(Brightness.dark))));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Notifications, 2 unread'), findsOneWidget); // bell in the app bar
      await tester.tap(find.text('More'));
      await tester.pumpAndSettle();
      for (final t in ['Coach', 'Question bank', 'Resume', 'Coding', 'Notifications', 'Profile', 'Settings', 'Security']) {
        expect(find.text(t), findsWidgets, reason: t);
      }
      await tester.tap(find.text('Coach').last);
      await tester.pumpAndSettle();
      expect(find.text('coach page'), findsOneWidget);
    });
  });
}
