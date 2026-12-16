import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:interviewx/design_system/app_theme.dart';
import 'package:interviewx/features/coding/code_editor.dart';
import 'package:interviewx/features/coding/coding_challenge_screen.dart';
import 'package:interviewx/features/coding/coding_list_screen.dart';
import 'package:interviewx/state/coding_state.dart';
import 'package:interviewx_client/interviewx_client.dart';

import 'support/fakes.dart';

final sandbox = CodingStatus(
  executionAvailable: true,
  providerHost: 'judge.example.test',
  languages: ['python', 'java', 'cpp'],
  message: 'Your code is sent to judge.example.test and run in a sandbox.',
);
final practice = CodingStatus(
  executionAvailable: false,
  languages: [],
  message: 'Code execution is not set up on this server, so Run and Submit are unavailable.',
);

CodingChallenge mkChallenge(int id, String title, Difficulty d, List<String> tags) => CodingChallenge(
      id: id,
      slug: title.toLowerCase().replaceAll(' ', '-'),
      title: title,
      statement: 'Add two numbers.\n\nInput\nTwo integers a and b.\n\nOutput\nTheir sum.',
      difficulty: d,
      tags: tags,
      starterCode: {
        'python': '# python starter for $title\n',
        'java': '// java starter for $title\n',
        'cpp': '// cpp starter for $title\n',
        'javascript': '// js starter\n',
      },
      sampleTests: [CodingTestCase(input: '1 2\n', expectedOutput: '3')],
    );

CodingChallengeView view(CodingChallenge c, {bool solved = false, int attempts = 0, int tests = 4}) =>
    CodingChallengeView(challenge: c, testCount: tests, solved: solved, attempts: attempts);

CodingSubmission attempt(int id, String code, SubmissionStatus status,
        {String language = 'python', int passed = 4, int total = 4, ExecutionMode mode = ExecutionMode.sandbox}) =>
    CodingSubmission(
      id: id,
      authUserId: testUserId,
      challengeId: 1,
      language: language,
      code: code,
      status: status,
      executionMode: mode,
      passedCount: passed,
      totalCount: total,
      runtimeMs: mode == ExecutionMode.sandbox ? 15 : null,
      createdAt: DateTime.now().subtract(const Duration(minutes: 3)),
    );

class FakeCoding implements CodingRepository {
  CodingStatus statusValue;
  List<CodingChallengeView> items;
  List<CodingSubmission> history;
  CodingRunResult? runResult;
  CodingRunResult? submitResult;
  Object? error;
  final runs = <({int id, String language, String code})>[];
  final submits = <({int id, String language, String code})>[];

  FakeCoding({
    CodingStatus? statusValue,
    List<CodingChallengeView>? items,
    this.history = const [],
    this.runResult,
    this.submitResult,
    this.error,
  })  : statusValue = statusValue ?? sandbox,
        items = items ?? [view(mkChallenge(1, 'Add Numbers', Difficulty.beginner, ['math']))];

  @override
  Future<CodingStatus> status() async => statusValue;

  @override
  Future<List<CodingChallengeView>> challenges() async => items;

  @override
  Future<CodingChallengeView> challenge(int id) async =>
      items.firstWhere((v) => v.challenge.id == id);

  @override
  Future<CodingRunResult> run({required int challengeId, required String language, required String code}) async {
    runs.add((id: challengeId, language: language, code: code));
    if (error != null) throw error!;
    return runResult!;
  }

  @override
  Future<CodingRunResult> submit({required int challengeId, required String language, required String code}) async {
    submits.add((id: challengeId, language: language, code: code));
    if (error != null) throw error!;
    return submitResult!;
  }

  @override
  Future<List<CodingSubmission>> submissions(int challengeId) async => history;
}

CodingRunResult accepted({int total = 1}) => CodingRunResult(
      status: SubmissionStatus.accepted,
      mode: ExecutionMode.sandbox,
      passed: total,
      total: total,
      runtimeMs: 12,
      cases: [
        CodingCaseResult(
            index: 0,
            isHidden: false,
            passed: true,
            verdict: 'passed',
            input: '1 2',
            expectedOutput: '3',
            actualOutput: '3',
            timeMs: 12),
      ],
      message: 'All $total test case${total == 1 ? '' : 's'} passed.',
      providerHost: 'judge.example.test',
    );

Future<FakeCoding> pumpList(WidgetTester tester, FakeCoding repo) async {
  tester.view.physicalSize = const Size(1300, 2000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final base = await baseOverrides(profile: sampleProfile(complete: true));
  final router = GoRouter(initialLocation: '/app/coding', routes: [
    GoRoute(path: '/app/coding', builder: (_, _) => const Scaffold(body: CodingListScreen())),
    GoRoute(path: '/app/coding/:id', builder: (_, s) => Scaffold(body: Text('CHALLENGE ${s.pathParameters['id']}'))),
  ]);
  await tester.pumpWidget(ProviderScope(
    overrides: [...base, codingRepositoryProvider.overrideWithValue(repo)],
    child: MaterialApp.router(theme: buildTheme(Brightness.dark), routerConfig: router),
  ));
  await tester.pumpAndSettle();
  return repo;
}

Future<void> pumpChallenge(WidgetTester tester, FakeCoding repo, {double width = 1300}) async {
  tester.view.physicalSize = Size(width, 3200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final base = await baseOverrides(profile: sampleProfile(complete: true));
  final List<Override> overrides = [...base, codingRepositoryProvider.overrideWithValue(repo)];
  final router = GoRouter(initialLocation: '/app/coding/1', routes: [
    GoRoute(path: '/app/coding', builder: (_, _) => const Scaffold(body: Text('LIST PAGE'))),
    GoRoute(
        path: '/app/coding/:id',
        builder: (_, _) => const Scaffold(body: CodingChallengeScreen(challengeId: 1))),
  ]);
  await tester.pumpWidget(ProviderScope(
    overrides: overrides,
    child: MaterialApp.router(theme: buildTheme(Brightness.dark), routerConfig: router),
  ));
  await tester.pumpAndSettle();
}

String editorText(WidgetTester tester) =>
    tester.widget<TextField>(find.byType(TextField).last).controller!.text;

void main() {
  group('challenge list', () {
    final many = [
      view(mkChallenge(1, 'Add Numbers', Difficulty.beginner, ['math']), solved: true, attempts: 2),
      view(mkChallenge(2, 'Binary Search', Difficulty.intermediate, ['search', 'array'])),
      view(mkChallenge(3, 'Coin Change', Difficulty.advanced, ['dynamic programming']), attempts: 1),
    ];

    testWidgets('shows each challenge with its level, topics, solved mark and attempts', (tester) async {
      await pumpList(tester, FakeCoding(items: many));
      expect(find.text('Add Numbers'), findsOneWidget);
      expect(find.text('Beginner'), findsWidgets);
      expect(find.text('dynamic programming'), findsOneWidget);
      expect(find.byIcon(Icons.check_circle), findsOneWidget, reason: 'only the solved challenge is marked');
      expect(find.text('4 tests · 2 attempts'), findsOneWidget);
      expect(find.text('4 tests · 1 attempt'), findsOneWidget);
      expect(find.text('4 tests · not tried yet'), findsOneWidget);
      expect(find.text('1 of 3 solved'), findsOneWidget);
    });

    testWidgets('search, level and "not solved" filters narrow the list', (tester) async {
      await pumpList(tester, FakeCoding(items: many));
      await tester.enterText(find.byType(TextField), 'binary');
      await tester.pumpAndSettle();
      expect(find.text('Binary Search'), findsOneWidget);
      expect(find.text('Add Numbers'), findsNothing);

      await tester.enterText(find.byType(TextField), 'array'); // matches a topic
      await tester.pumpAndSettle();
      expect(find.text('Binary Search'), findsOneWidget);

      await tester.enterText(find.byType(TextField), '');
      await tester.tap(find.widgetWithText(ChoiceChip, 'Advanced'));
      await tester.pumpAndSettle();
      expect(find.text('Coin Change'), findsOneWidget);
      expect(find.text('Binary Search'), findsNothing);

      await tester.tap(find.widgetWithText(ChoiceChip, 'All levels'));
      await tester.tap(find.widgetWithText(FilterChip, 'Not solved yet'));
      await tester.pumpAndSettle();
      expect(find.text('Add Numbers'), findsNothing);
      expect(find.text('Binary Search'), findsOneWidget);
    });

    testWidgets('a filter that matches nothing says so', (tester) async {
      await pumpList(tester, FakeCoding(items: many));
      await tester.enterText(find.byType(TextField), 'zzzz');
      await tester.pumpAndSettle();
      expect(find.text('Nothing matches'), findsOneWidget);
    });

    testWidgets('tapping a challenge opens it', (tester) async {
      await pumpList(tester, FakeCoding(items: many));
      await tester.tap(find.text('Binary Search'));
      await tester.pumpAndSettle();
      expect(find.text('CHALLENGE 2'), findsOneWidget);
    });

    testWidgets('says plainly when code cannot be run, and where it goes when it can', (tester) async {
      await pumpList(tester, FakeCoding(items: many, statusValue: practice));
      expect(find.text('Practice-only editor'), findsOneWidget);
      expect(find.textContaining('not set up'), findsOneWidget);
    });

    testWidgets('names the sandbox host when execution is available', (tester) async {
      await pumpList(tester, FakeCoding(items: many));
      expect(find.text('Code runs in a sandbox'), findsOneWidget);
      expect(find.textContaining('judge.example.test'), findsOneWidget);
    });
  });

  group('challenge page', () {
    testWidgets('shows the problem, samples, the hidden-test note and the starter code', (tester) async {
      await pumpChallenge(tester, FakeCoding());
      expect(find.text('Add Numbers'), findsWidgets);
      expect(find.text('Add two numbers.'), findsOneWidget);
      expect(find.text('Sample 1'), findsOneWidget);
      expect(find.textContaining('hidden test'), findsOneWidget);
      expect(find.text('Beginner'), findsOneWidget);
      expect(editorText(tester), '# python starter for Add Numbers\n');
      expect(find.text('Run samples'), findsOneWidget);
      expect(find.text('Submit'), findsOneWidget);
      expect(find.text('Save as practice (not run)'), findsNothing);
    });

    testWidgets('the narrow layout stacks the problem above the editor', (tester) async {
      await pumpChallenge(tester, FakeCoding(), width: 700);
      expect(find.text('Sample 1'), findsOneWidget);
      expect(find.text('Run samples'), findsOneWidget);
      expect(tester.getTopLeft(find.text('Sample 1')).dy,
          lessThan(tester.getTopLeft(find.text('Run samples')).dy));
    });

    testWidgets('switching language keeps each language\'s draft; reset restores the starter', (tester) async {
      await pumpChallenge(tester, FakeCoding());
      await tester.enterText(find.byType(TextField).last, 'print(42)');
      await tester.pump();
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Java').last);
      await tester.pumpAndSettle();
      expect(editorText(tester), '// java starter for Add Numbers\n');

      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Python 3').last);
      await tester.pumpAndSettle();
      expect(editorText(tester), 'print(42)');

      await tester.tap(find.text('Reset to starter'));
      await tester.pumpAndSettle();
      expect(editorText(tester), '# python starter for Add Numbers\n');
    });

    testWidgets('only languages the execution service can run are offered', (tester) async {
      await pumpChallenge(tester, FakeCoding());
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      expect(find.text('Python 3'), findsWidgets);
      expect(find.text('Java'), findsWidgets);
      expect(find.text('C++'), findsWidgets);
      expect(find.text('JavaScript (Node.js)'), findsNothing, reason: 'the service did not list it');
      expect(find.text('C'), findsNothing);
    });

    testWidgets('Run sends the language and code, shows the sample detail and saves nothing', (tester) async {
      final repo = FakeCoding(runResult: accepted());
      await pumpChallenge(tester, repo);
      await tester.enterText(find.byType(TextField).last, 'print(3)');
      await tester.tap(find.text('Run samples'));
      await tester.pumpAndSettle();
      expect(repo.runs.single, (id: 1, language: 'python', code: 'print(3)'));
      expect(repo.submits, isEmpty);
      expect(find.text('Accepted'), findsOneWidget);
      expect(find.text('1 of 1 tests passed'), findsOneWidget);
      expect(find.text('Run by judge.example.test'), findsOneWidget);
      expect(find.text('Sample test 1'), findsOneWidget);
    });

    testWidgets('a failed sample is expanded with input, expected and actual output', (tester) async {
      final repo = FakeCoding(
          runResult: CodingRunResult(
        status: SubmissionStatus.wrongAnswer,
        mode: ExecutionMode.sandbox,
        passed: 0,
        total: 1,
        cases: [
          CodingCaseResult(
              index: 0,
              isHidden: false,
              passed: false,
              verdict: 'wrongAnswer',
              input: '1 2',
              expectedOutput: '3',
              actualOutput: '12'),
        ],
        message: 'Passed 0 of 1. The output was wrong on sample test case 1.',
      ));
      await pumpChallenge(tester, repo);
      await tester.tap(find.text('Run samples'));
      await tester.pumpAndSettle();
      expect(find.text('Wrong answer'), findsWidgets);
      expect(find.text('Expected output'), findsWidgets);
      expect(find.text('Your output'), findsOneWidget);
      expect(find.text('12'), findsOneWidget);
    });

    testWidgets('Submit shows hidden tests as verdicts only and refreshes the attempts', (tester) async {
      final result = CodingRunResult(
        status: SubmissionStatus.wrongAnswer,
        mode: ExecutionMode.sandbox,
        passed: 1,
        total: 3,
        runtimeMs: 9,
        cases: [
          CodingCaseResult(
              index: 0, isHidden: false, passed: true, verdict: 'passed', input: '1 2', expectedOutput: '3', actualOutput: '3'),
          CodingCaseResult(index: 1, isHidden: true, passed: false, verdict: 'wrongAnswer', timeMs: 5),
          CodingCaseResult(index: 2, isHidden: true, passed: true, verdict: 'passed', timeMs: 4),
        ],
        message: 'Passed 1 of 3. The output was wrong on a hidden test case.',
        submissionId: 77,
      );
      final repo = FakeCoding(submitResult: result);
      await pumpChallenge(tester, repo);
      expect(find.text('No attempts yet. Your submissions will appear here.'), findsOneWidget);
      repo.history = [attempt(77, 'print(1)', SubmissionStatus.wrongAnswer, passed: 1, total: 3)];
      final inputsBefore = find.text('Input').evaluate().length;
      await tester.tap(find.text('Submit'));
      await tester.pumpAndSettle();
      expect(repo.submits, hasLength(1));
      expect(find.text('1 of 3 tests passed'), findsOneWidget);
      expect(find.text('Hidden test 2'), findsOneWidget);
      expect(find.text('Hidden test 3'), findsOneWidget);
      expect(find.text('Input').evaluate().length, inputsBefore,
          reason: 'a hidden test adds no input block');
      expect(find.text('Your output'), findsNothing);
      expect(find.text('No attempts yet. Your submissions will appear here.'), findsNothing);
      expect(find.text('1/3'), findsOneWidget);
    });

    testWidgets('a compile error shows the compiler output and no test cases', (tester) async {
      final repo = FakeCoding(
          submitResult: CodingRunResult(
        status: SubmissionStatus.runtimeError,
        mode: ExecutionMode.sandbox,
        passed: 0,
        total: 4,
        cases: [CodingCaseResult(index: 0, isHidden: false, passed: false, verdict: 'compileError')],
        message: 'Your code did not compile, so no test case was run.',
        compileOutput: 'Main.java:3: error: missing semicolon',
      ));
      await pumpChallenge(tester, repo);
      await tester.tap(find.text('Submit'));
      await tester.pumpAndSettle();
      expect(find.text('Compiler output'), findsOneWidget);
      expect(find.text('Main.java:3: error: missing semicolon'), findsOneWidget);
      expect(find.text('Sample test 1'), findsNothing);
    });

    testWidgets('empty code is refused without calling the server', (tester) async {
      final repo = FakeCoding(runResult: accepted());
      await pumpChallenge(tester, repo);
      await tester.enterText(find.byType(TextField).last, '   ');
      await tester.tap(find.text('Run samples'));
      await tester.pumpAndSettle();
      expect(find.text('Write some code first.'), findsOneWidget);
      expect(repo.runs, isEmpty);
    });

    testWidgets('a server error is shown in plain words and the editor stays usable', (tester) async {
      final repo = FakeCoding(
          error: AppException(code: 'codeExecutionFailed', message: 'Could not reach the code execution service.'));
      await pumpChallenge(tester, repo);
      await tester.tap(find.text('Run samples'));
      await tester.pumpAndSettle();
      expect(find.text('Could not reach the code execution service.'), findsOneWidget);
      expect(tester.widget<TextField>(find.byType(TextField).last).enabled, isTrue);
      expect(find.text('Run samples'), findsOneWidget);
    });

    testWidgets('Load code puts an earlier attempt back in the editor, in its language', (tester) async {
      final repo = FakeCoding(history: [
        attempt(5, 'class Main {}', SubmissionStatus.accepted, language: 'java'),
        attempt(4, 'print(1)', SubmissionStatus.wrongAnswer, passed: 2),
      ]);
      await pumpChallenge(tester, repo);
      expect(find.text('Accepted'), findsOneWidget);
      expect(find.text('Wrong answer'), findsOneWidget);
      await tester.tap(find.text('Load code').first);
      await tester.pumpAndSettle();
      expect(editorText(tester), 'class Main {}');
      expect(find.text('Java'), findsWidgets);
    });

    testWidgets('the Tab key inserts four spaces instead of moving focus', (tester) async {
      await pumpChallenge(tester, FakeCoding());
      await tester.enterText(find.byType(TextField).last, 'x');
      await tester.pump();
      await tester.tap(find.byType(TextField).last);
      await tester.pump();
      final c = tester.widget<TextField>(find.byType(TextField).last).controller!;
      c.selection = const TextSelection.collapsed(offset: 0);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(c.text, '    x');
      expect(c.selection.baseOffset, 4);
    });

    testWidgets('clicking the empty area of the editor focuses it and typing works', (tester) async {
      await pumpChallenge(tester, FakeCoding());
      await tester.enterText(find.byType(TextField).last, 'x');
      await tester.pump();
      final field = find.byType(TextField).last;
      final box = tester.getRect(field);
      final editorBox = tester.getRect(find.byType(CodeEditor));
      expect(box.bottom, greaterThan(editorBox.bottom - 60),
          reason: 'the text field fills the editor box, so empty space is clickable');
      await tester.tapAt(Offset(box.center.dx, box.bottom - 20));
      await tester.pump();
      await tester.enterText(field, 'x\ny');
      expect(editorText(tester), 'x\ny');
    });

    testWidgets('line numbers follow the code', (tester) async {
      await pumpChallenge(tester, FakeCoding());
      await tester.enterText(find.byType(TextField).last, 'a\nb\nc');
      await tester.pump();
      for (final n in ['1', '2', '3']) {
        expect(find.text(n), findsWidgets);
      }
      expect(find.text('4'), findsNothing);
    });
  });

  group('without a code execution provider', () {
    testWidgets('the page is labelled practice-only and offers only "save as practice"', (tester) async {
      await pumpChallenge(tester, FakeCoding(statusValue: practice));
      expect(find.text('Practice-only editor'), findsOneWidget);
      expect(find.textContaining('only used when code execution is set up'), findsOneWidget);
      expect(find.textContaining('Submitting also runs'), findsNothing,
          reason: 'saving a practice attempt runs nothing, so the page must not say it does');
      expect(find.text('Run samples'), findsNothing);
      expect(find.text('Submit'), findsNothing);
      expect(find.text('Save as practice (not run)'), findsOneWidget);
      // Every language the challenge has starter code for can be written.
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      expect(find.text('JavaScript (Node.js)'), findsWidgets);
    });

    testWidgets('saving shows that it was not run and never claims tests passed', (tester) async {
      final repo = FakeCoding(
          statusValue: practice,
          submitResult: CodingRunResult(
            status: SubmissionStatus.practiceOnly,
            mode: ExecutionMode.practiceOnly,
            passed: 0,
            total: 4,
            cases: const [],
            message: 'Saved to your history as practice. This attempt was not run or checked.',
            submissionId: 3,
          ));
      await pumpChallenge(tester, repo);
      await tester.tap(find.text('Save as practice (not run)'));
      await tester.pumpAndSettle();
      expect(repo.runs, isEmpty);
      expect(repo.submits, hasLength(1));
      expect(find.text('Practice only (not run)'), findsOneWidget);
      expect(find.textContaining('tests passed'), findsNothing);
      expect(find.textContaining('not run or checked'), findsOneWidget);
    });
  });
}
