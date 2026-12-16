import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:interviewx/design_system/app_theme.dart';
import 'package:interviewx/features/admin/admin_screen.dart';
import 'package:interviewx/features/settings/demo_card.dart';
import 'package:interviewx/features/shell/app_shell.dart';
import 'package:interviewx/state/admin_state.dart';
import 'package:interviewx/state/demo_state.dart';
import 'package:interviewx_client/interviewx_client.dart';

import 'support/fakes.dart';

final otherUserId = UuidValue.fromString('22222222-2222-4222-8222-222222222222');

class FakeAdmin implements AdminRepository {
  int overviewCalls = 0;
  final List<String?> searches = [];
  final List<(UuidValue, UserRole)> roleChanges = [];
  final List<int> deletedReports = [];
  final List<int> deletedQuestions = [];
  final List<QuestionBank> saved = [];
  List<QuestionBank> bank;
  List<AdminReportRow> reportRows;
  Object? overviewError;

  FakeAdmin({List<QuestionBank>? bank, List<AdminReportRow>? reports})
      : bank = bank ?? [question(1, 'What is a clustered index in a database?')],
        reportRows = reports ?? [];

  @override
  Future<AdminOverview> overview() async {
    overviewCalls++;
    if (overviewError != null) throw overviewError!;
    return overviewData();
  }

  @override
  Future<AdminUserPage> users({String? search, required int limit}) async {
    searches.add(search);
    final all = [
      userRow(testUserId, 'Ada Admin', 'admin@example.com', UserRole.admin),
      userRow(otherUserId, 'Bob Builder', 'bob@example.com', UserRole.user, interviews: 3),
    ];
    final shown = search == null
        ? all
        : all.where((u) => u.fullName.toLowerCase().contains(search.toLowerCase())).toList();
    return AdminUserPage(items: shown, total: shown.length);
  }

  @override
  Future<AdminUserRow> setRole(UuidValue userId, UserRole role) async {
    roleChanges.add((userId, role));
    return userRow(userId, 'Bob Builder', 'bob@example.com', role);
  }

  @override
  Future<AdminReportPage> reports({required int limit}) async =>
      AdminReportPage(items: reportRows, total: reportRows.length);

  @override
  Future<void> deleteReport(int interviewId) async {
    deletedReports.add(interviewId);
    reportRows = [for (final r in reportRows) if (r.interviewId != interviewId) r];
  }

  @override
  Future<List<QuestionBank>> questions({String? text}) async => bank;

  @override
  Future<QuestionBank> saveQuestion(QuestionBank q) async {
    saved.add(q);
    return q;
  }

  @override
  Future<void> deleteQuestion(int id) async {
    deletedQuestions.add(id);
    bank = [for (final q in bank) if (q.id != id) q];
  }
}

class FakeDemo implements DemoRepository {
  bool loaded;
  int loads = 0;
  int removes = 0;
  FakeDemo({this.loaded = false});

  @override
  Future<bool> isLoaded() async => loaded;

  @override
  Future<void> load() async {
    loads++;
    loaded = true;
  }

  @override
  Future<int> remove() async {
    removes++;
    loaded = false;
    return 1;
  }
}

QuestionBank question(int id, String text) => QuestionBank(
      id: id,
      category: QuestionCategory.technical,
      subject: 'DBMS',
      difficulty: Difficulty.intermediate,
      text: text,
      tags: const [],
    );

AdminUserRow userRow(UuidValue id, String name, String email, UserRole role, {int interviews = 0}) =>
    AdminUserRow(
      userId: id,
      fullName: name,
      email: email,
      role: role,
      createdAt: DateTime(2026, 2, 3),
      interviewCount: interviews,
    );

AdminReportRow reportRow(int id, String title) => AdminReportRow(
      interviewId: id,
      interviewTitle: title,
      ownerName: 'Bob Builder',
      ownerEmail: 'bob@example.com',
      overallScore: 66,
      source: ContentSource.computed,
      createdAt: DateTime(2026, 3, 4),
    );

AdminOverview overviewData({bool ai = false}) => AdminOverview(
      totalUsers: 12,
      newUsers7d: 3,
      adminCount: 2,
      activeUsers7d: 5,
      totalInterviews: 40,
      completedInterviews: 31,
      inProgressInterviews: 4,
      reportsCount: 27,
      answersEvaluated: 150,
      codingSubmissions: 9,
      aiRequests30d: ai ? 77 : 0,
      aiFailures30d: ai ? 2 : 0,
      aiPromptTokens30d: ai ? 12345 : 0,
      aiCompletionTokens30d: ai ? 6789 : 0,
      aiAverageLatencyMs: ai ? 850 : null,
      aiRequestsByTask: ai ? {'evaluation': 60, 'questionGeneration': 17} : {},
      activityByAction7d: {'interview_created': 8},
      databaseOk: true,
      databaseLatencyMs: 4,
      aiConfigured: ai,
      aiProviderHost: ai ? 'api.example.test' : null,
      aiModel: ai ? 'model-x' : null,
      codeExecutionConfigured: false,
      questionBankTotal: 90,
      questionBankActive: 88,
      serverTime: DateTime.utc(2026, 5, 1, 12),
    );

MyProfile profileWithRole(UserRole role) {
  final base = sampleProfile();
  return MyProfile(
      profile: base.profile.copyWith(role: role),
      settings: base.settings,
      skills: base.skills);
}

Future<void> pumpScreen(
  WidgetTester tester,
  Widget home,
  List<Override> extra, {
  Size size = const Size(1200, 2400),
  UserRole role = UserRole.admin,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  final base = await baseOverrides(profile: profileWithRole(role));
  final router = GoRouter(initialLocation: '/', routes: [
    GoRoute(path: '/', builder: (_, _) => Scaffold(body: home)),
  ]);
  await tester.pumpWidget(ProviderScope(
    overrides: [...base, ...extra],
    child: MaterialApp.router(routerConfig: router, theme: buildTheme(Brightness.dark)),
  ));
  await tester.pumpAndSettle();
}

Future<void> openSection(WidgetTester tester, String label) async {
  await tester.tap(find.descendant(
      of: find.byType(SegmentedButton<AdminSection>), matching: find.text(label)));
  await tester.pumpAndSettle();
}

void main() {
  group('admin panel access', () {
    testWidgets('a regular user sees a refusal and no admin call is made', (tester) async {
      final repo = FakeAdmin();
      await pumpScreen(tester, const AdminScreen(), [adminRepositoryProvider.overrideWithValue(repo)],
          role: UserRole.user);
      expect(find.text('Administrators only'), findsOneWidget);
      expect(find.text('Overview'), findsNothing);
      expect(repo.overviewCalls, 0);
    });

    testWidgets('an admin sees the panel with its four sections', (tester) async {
      final repo = FakeAdmin();
      await pumpScreen(tester, const AdminScreen(), [adminRepositoryProvider.overrideWithValue(repo)]);
      for (final l in ['Overview', 'Users', 'Question bank', 'Reports']) {
        expect(find.text(l), findsWidgets);
      }
      expect(find.text('Administrators only'), findsNothing);
    });
  });

  group('overview', () {
    testWidgets('shows real platform figures and says AI and code execution are not set up', (tester) async {
      final repo = FakeAdmin();
      await pumpScreen(tester, const AdminScreen(), [adminRepositoryProvider.overrideWithValue(repo)]);
      expect(find.text('12'), findsOneWidget); // registered users
      expect(find.text('31'), findsOneWidget); // completed interviews
      expect(find.text('27'), findsOneWidget); // reports
      expect(find.text('No AI requests were made.'), findsOneWidget);
      expect(find.text('Interviews use the question bank'), findsOneWidget);
      expect(find.text('Coding is practice-only'), findsOneWidget);
      expect(find.text('88 active of 90'), findsOneWidget);
      expect(find.text('interview created'), findsOneWidget);
    });

    testWidgets('shows AI usage with tokens and per-task counts when requests were made', (tester) async {
      final repo = _OverviewWithAi();
      await pumpScreen(tester, const AdminScreen(), [adminRepositoryProvider.overrideWithValue(repo)]);
      expect(find.text('77'), findsOneWidget);
      expect(find.text('12345'), findsOneWidget);
      expect(find.text('850 ms'), findsOneWidget);
      expect(find.text('evaluation'), findsOneWidget);
      expect(find.textContaining('api.example.test'), findsOneWidget);
    });

    testWidgets('a failing server shows an error with a retry, not made-up zeros', (tester) async {
      final repo = FakeAdmin()..overviewError = Exception('boom');
      await pumpScreen(tester, const AdminScreen(), [adminRepositoryProvider.overrideWithValue(repo)]);
      expect(find.text('Try again'), findsOneWidget);
      expect(find.text('Registered users'), findsNothing);
    });
  });

  group('users', () {
    testWidgets('lists accounts, marks yours, and changes another role only after confirming', (tester) async {
      final repo = FakeAdmin();
      await pumpScreen(tester, const AdminScreen(), [adminRepositoryProvider.overrideWithValue(repo)]);
      await openSection(tester, 'Users');
      expect(find.text('Ada Admin'), findsOneWidget);
      expect(find.text('Bob Builder'), findsOneWidget);
      expect(find.text('You'), findsOneWidget);
      // Your own row offers no role button, so you cannot demote yourself here.
      expect(find.text('Remove admin'), findsNothing);
      expect(find.textContaining('3 interviews'), findsOneWidget);

      await tester.tap(find.text('Make admin'));
      await tester.pumpAndSettle();
      expect(find.text('Make Bob Builder an administrator?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(repo.roleChanges, isEmpty);

      await tester.tap(find.text('Make admin'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Make admin').last);
      await tester.pumpAndSettle();
      expect(repo.roleChanges, [(otherUserId, UserRole.admin)]);
    });

    testWidgets('searching sends the text to the server', (tester) async {
      final repo = FakeAdmin();
      await pumpScreen(tester, const AdminScreen(), [adminRepositoryProvider.overrideWithValue(repo)]);
      await openSection(tester, 'Users');
      await tester.enterText(find.byType(TextField), 'bob');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(repo.searches.last, 'bob');
      expect(find.text('Ada Admin'), findsNothing);
      expect(find.text('Bob Builder'), findsOneWidget);
    });
  });

  group('question bank management', () {
    testWidgets('lists questions and deletes one only after confirming', (tester) async {
      final repo = FakeAdmin();
      await pumpScreen(tester, const AdminScreen(), [adminRepositoryProvider.overrideWithValue(repo)]);
      await openSection(tester, 'Question bank');
      expect(find.text('What is a clustered index in a database?'), findsOneWidget);
      await tester.tap(find.byTooltip('Delete question'));
      await tester.pumpAndSettle();
      expect(find.text('Delete this question?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(repo.deletedQuestions, isEmpty);
      await tester.tap(find.byTooltip('Delete question'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Delete').last);
      await tester.pumpAndSettle();
      expect(repo.deletedQuestions, [1]);
      expect(find.text('No questions'), findsOneWidget);
    });

    testWidgets('the editor validates before saving, then saves a trimmed question', (tester) async {
      final repo = FakeAdmin();
      await pumpScreen(tester, const AdminScreen(), [adminRepositoryProvider.overrideWithValue(repo)]);
      await openSection(tester, 'Question bank');
      await tester.tap(find.text('Add question'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Write at least 10 characters.'), findsOneWidget);
      expect(find.text('Required.'), findsOneWidget);
      expect(repo.saved, isEmpty);

      await tester.enterText(find.widgetWithText(TextFormField, 'Question'), '  Explain what a deadlock is.  ');
      await tester.enterText(find.widgetWithText(TextFormField, 'Subject'), 'Operating Systems');
      await tester.enterText(find.widgetWithText(TextFormField, 'Tags, separated by commas'), 'os, locks , ');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(repo.saved, hasLength(1));
      expect(repo.saved.single.text, 'Explain what a deadlock is.');
      expect(repo.saved.single.subject, 'Operating Systems');
      expect(repo.saved.single.tags, ['os', 'locks']);
      expect(repo.saved.single.id, isNull);
    });
  });

  group('reports', () {
    testWidgets('lists who owns what, never report text, and deletes after confirming', (tester) async {
      final repo = FakeAdmin(reports: [reportRow(7, 'Mock round')]);
      await pumpScreen(tester, const AdminScreen(), [adminRepositoryProvider.overrideWithValue(repo)]);
      await openSection(tester, 'Reports');
      expect(find.text('Mock round'), findsOneWidget);
      expect(find.textContaining('bob@example.com'), findsOneWidget);
      expect(find.textContaining('private to its owner'), findsOneWidget);
      await tester.tap(find.byTooltip('Delete report'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Delete report').last);
      await tester.pumpAndSettle();
      expect(repo.deletedReports, [7]);
      expect(find.text('No reports yet'), findsOneWidget);
    });
  });

  group('navigation', () {
    Future<void> pumpShell(WidgetTester tester, UserRole role, Size size) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      final base = await baseOverrides(profile: profileWithRole(role));
      final router = GoRouter(initialLocation: '/app', routes: [
        GoRoute(
            path: '/app',
            builder: (_, _) => const AppShell(location: '/app', child: Text('page body'))),
      ]);
      await tester.pumpWidget(ProviderScope(
          overrides: base,
          child: MaterialApp.router(routerConfig: router, theme: buildTheme(Brightness.dark))));
      await tester.pumpAndSettle();
    }

    Future<void> scrollSidebar(WidgetTester tester) async {
      await tester.drag(find.byType(ListView).first, const Offset(0, -2000));
      await tester.pumpAndSettle();
    }

    testWidgets('administrators get an Admin entry in the sidebar', (tester) async {
      await pumpShell(tester, UserRole.admin, const Size(1300, 500));
      await scrollSidebar(tester);
      expect(find.text('Admin'), findsOneWidget);
    });

    testWidgets('regular users never see an Admin entry', (tester) async {
      await pumpShell(tester, UserRole.user, const Size(1300, 500));
      await scrollSidebar(tester);
      expect(find.text('Security'), findsOneWidget);
      expect(find.text('Admin'), findsNothing);
    });

    testWidgets('on a phone the Admin entry is under More for admins only', (tester) async {
      await pumpShell(tester, UserRole.admin, const Size(400, 800));
      await tester.tap(find.text('More'));
      await tester.pumpAndSettle();
      await tester.drag(find.byType(ListView).last, const Offset(0, -2000));
      await tester.pumpAndSettle();
      expect(find.text('Admin'), findsOneWidget);
    });
  });

  group('demo data card', () {
    testWidgets('says what the demo data is and loads it on request', (tester) async {
      final demo = FakeDemo();
      await pumpScreen(tester, const SingleChildScrollView(child: DemoCard()),
          [demoRepositoryProvider.overrideWithValue(demo)]);
      expect(find.textContaining('[Demo sample]'), findsOneWidget);
      expect(find.textContaining('not AI output'), findsOneWidget);
      await tester.tap(find.text('Load demo data'));
      await tester.pumpAndSettle();
      expect(demo.loads, 1);
      expect(find.textContaining('Demo data loaded'), findsOneWidget);
      expect(find.text('Remove demo data'), findsOneWidget);
    });

    testWidgets('removing asks first and deletes only on confirm', (tester) async {
      final demo = FakeDemo(loaded: true);
      await pumpScreen(tester, const SingleChildScrollView(child: DemoCard()),
          [demoRepositoryProvider.overrideWithValue(demo)]);
      await tester.tap(find.text('Remove demo data'));
      await tester.pumpAndSettle();
      expect(find.text('Remove the demo data?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(demo.removes, 0);
      await tester.tap(find.text('Remove demo data'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Remove').last);
      await tester.pumpAndSettle();
      expect(demo.removes, 1);
      expect(find.text('Load demo data'), findsOneWidget);
    });
  });
}

class _OverviewWithAi extends FakeAdmin {
  @override
  Future<AdminOverview> overview() async => overviewData(ai: true);
}
