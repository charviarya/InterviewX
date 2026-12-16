import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:interviewx/design_system/app_theme.dart';
import 'package:interviewx/features/interview/interview_room_screen.dart';
import 'package:interviewx/state/interview_state.dart';
import 'package:interviewx_client/interviewx_client.dart';

import 'support/fakes.dart';

InterviewView makeView({
  SessionStatus status = SessionStatus.inProgress,
  int answered = 0,
  bool hints = true,
  bool timer = true,
  int elapsed = 30,
  int total = 3,
  ContentSource source = ContentSource.questionBank,
  bool followUpFirst = false,
  bool followUps = false,
  AnswerMode mode = AnswerMode.text,
  bool readAloud = false,
}) {
  final questions = [
    for (var i = 0; i < total; i++)
      InterviewQuestion(
        id: 100 + i,
        authUserId: testUserId,
        interviewId: 1,
        orderIndex: i,
        text: 'Question number ${i + 1}?',
        category: QuestionCategory.technical,
        topic: 'Topic ${i + 1}',
        hint: hints ? 'Hint for question ${i + 1}' : null,
        source: source,
        isFollowUp: followUpFirst && i == 0,
      ),
  ];
  final answers = [
    for (var i = 0; i < answered; i++)
      InterviewAnswer(
        id: 200 + i,
        authUserId: testUserId,
        interviewId: 1,
        questionId: 100 + i,
        text: 'Answer ${i + 1}',
        skipped: false,
        timeSpentSeconds: 5,
      ),
  ];
  final finished =
      status == SessionStatus.completed || status == SessionStatus.abandoned;
  return InterviewView(
    session: InterviewSession(
      id: 1,
      authUserId: testUserId,
      title: 'Technical interview - Backend Developer',
      jobRole: 'Backend Developer',
      experienceLevel: ExperienceLevel.fresher,
      interviewType: InterviewType.technical,
      difficulty: Difficulty.intermediate,
      durationMinutes: 20,
      plannedQuestionCount: total,
      answerMode: mode,
      readAloudEnabled: readAloud,
      subjects: const [],
      hintsEnabled: hints,
      followUpsEnabled: followUps,
      timerEnabled: timer,
      status: status,
      questionSource: ContentSource.questionBank,
      elapsedSeconds: elapsed,
      startedAt: DateTime.now(),
    ),
    questions: questions,
    answers: answers,
    currentQuestionId: finished || answered >= total ? null : 100 + answered,
  );
}

/// Stands in for the server: applies each action to an in-memory view.
class FakeInterview extends InterviewNotifier {
  InterviewView current;
  final List<String> calls = [];

  /// Shown to the user after the next submit, like a server notice.
  String? noticeOnSubmit;
  FakeInterview(super.id, this.current);

  late final AnswerMode _mode = current.session.answerMode;
  late final bool _read = current.session.readAloudEnabled;

  InterviewView _mk({int answered = 0, SessionStatus status = SessionStatus.inProgress}) =>
      makeView(answered: answered, status: status, mode: _mode, readAloud: _read);

  @override
  Future<InterviewView> build() async => current;

  InterviewView _set(InterviewView v) {
    current = v;
    state = AsyncData(v);
    return v;
  }

  @override
  Future<InterviewView> submit({
    required int questionId,
    required String text,
    required int timeSpentSeconds,
    required int elapsedSeconds,
    AnswerInputMode inputMode = AnswerInputMode.text,
  }) async {
    calls.add('submit:$questionId:$text${inputMode == AnswerInputMode.voice ? ':voice' : ''}');
    final answers = [
      ...current.answers,
      InterviewAnswer(
          id: questionId + 1000,
          authUserId: testUserId,
          interviewId: 1,
          questionId: questionId,
          text: text,
          skipped: false,
          timeSpentSeconds: timeSpentSeconds),
    ];
    final next = current.questions.where((q) => !answers.any((a) => a.questionId == q.id));
    return _set(_mk(
            answered: answers.length,
            status: next.isEmpty ? SessionStatus.completed : SessionStatus.inProgress)
        .copyWith(answers: answers, notice: noticeOnSubmit));
  }

  @override
  Future<InterviewView> skip({
    required int questionId,
    required int timeSpentSeconds,
    required int elapsedSeconds,
  }) async {
    calls.add('skip:$questionId');
    final answers = [
      ...current.answers,
      InterviewAnswer(
          id: questionId + 1000,
          authUserId: testUserId,
          interviewId: 1,
          questionId: questionId,
          text: '',
          skipped: true,
          timeSpentSeconds: 0),
    ];
    return _set(_mk(answered: answers.length).copyWith(answers: answers));
  }

  @override
  Future<InterviewView> pause(int elapsedSeconds) async {
    calls.add('pause');
    return _set(_mk(status: SessionStatus.paused, answered: current.answers.length));
  }

  @override
  Future<InterviewView> resume() async {
    calls.add('resume');
    return _set(_mk(answered: current.answers.length));
  }

  @override
  Future<InterviewView> end(int elapsedSeconds) async {
    calls.add('end');
    return _set(_mk(
            status: SessionStatus.abandoned, answered: current.answers.length)
        .copyWith(answers: current.answers));
  }

  @override
  Future<void> heartbeat(int elapsedSeconds) async {}
}

Future<FakeInterview> pumpRoom(
  WidgetTester tester,
  InterviewView view, {
  String? noticeOnSubmit,
  Map<String, Object> prefs = const {},
  Size size = const Size(1200, 1600),
  List<Override> extra = const [],
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final fake = FakeInterview(1, view)..noticeOnSubmit = noticeOnSubmit;
  final overrides = await baseOverrides(prefs: prefs, profile: sampleProfile());
  await tester.pumpWidget(ProviderScope(
    overrides: [
      ...overrides,
      ...extra,
      interviewProvider.overrideWith(() => fake),
    ],
    child: MaterialApp(
      theme: buildTheme(Brightness.dark),
      home: const Scaffold(body: InterviewRoomScreen(interviewId: 1)),
    ),
  ));
  await tester.pumpAndSettle();
  return fake;
}

void main() {
  testWidgets('shows progress, the timer and the first question', (tester) async {
    await pumpRoom(tester, makeView(elapsed: 75));
    expect(find.text('Question 1 of 3'), findsOneWidget);
    expect(find.text('Question number 1?'), findsOneWidget);
    expect(find.text('1:15 / 20:00'), findsOneWidget);
    expect(find.text('Built-in question bank (no AI)'), findsOneWidget);
    for (final label in ['Submit Answer', 'Skip Question', 'Pause', 'End Interview']) {
      expect(find.text(label), findsOneWidget);
    }
  });

  testWidgets('the timer is hidden when the user turned it off', (tester) async {
    await pumpRoom(tester, makeView(timer: false));
    expect(find.byIcon(Icons.timer_outlined), findsNothing);
  });

  testWidgets('hints are hidden until asked for, and absent when disabled', (tester) async {
    await pumpRoom(tester, makeView());
    expect(find.text('Hint for question 1'), findsNothing);
    await tester.tap(find.text('Show hint'));
    await tester.pump();
    expect(find.text('Hint for question 1'), findsOneWidget);
  });

  testWidgets('no hint button when hints are off', (tester) async {
    await pumpRoom(tester, makeView(hints: false));
    expect(find.text('Show hint'), findsNothing);
  });

  testWidgets('an empty answer is not submitted', (tester) async {
    final fake = await pumpRoom(tester, makeView());
    await tester.tap(find.text('Submit Answer'));
    await tester.pump();
    expect(find.textContaining('Write an answer before submitting'), findsOneWidget);
    expect(fake.calls, isEmpty);
  });

  testWidgets('submitting sends the trimmed answer and moves to the next question',
      (tester) async {
    final fake = await pumpRoom(tester, makeView());
    await tester.enterText(find.byType(TextField), '  My real answer  ');
    await tester.tap(find.text('Submit Answer'));
    await tester.pumpAndSettle();
    expect(fake.calls, ['submit:100:My real answer']);
    expect(find.text('Question number 2?'), findsOneWidget);
    expect(find.text('Question 2 of 3'), findsOneWidget);
    // The input is cleared for the next question.
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, isEmpty);
  });

  testWidgets('skipping moves on without needing an answer', (tester) async {
    final fake = await pumpRoom(tester, makeView());
    await tester.tap(find.text('Skip Question'));
    await tester.pumpAndSettle();
    expect(fake.calls, ['skip:100']);
    expect(find.text('Question number 2?'), findsOneWidget);
  });

  testWidgets('pause hides the question and resume brings it back', (tester) async {
    final fake = await pumpRoom(tester, makeView());
    await tester.tap(find.text('Pause'));
    await tester.pumpAndSettle();
    expect(find.text('Interview paused'), findsOneWidget);
    expect(find.text('Question number 1?'), findsNothing);
    await tester.tap(find.text('Resume'));
    await tester.pumpAndSettle();
    expect(find.text('Question number 1?'), findsOneWidget);
    expect(fake.calls, ['pause', 'resume']);
  });

  testWidgets('ending asks for confirmation and can be cancelled', (tester) async {
    final fake = await pumpRoom(tester, makeView(answered: 1));
    await tester.tap(find.text('End Interview'));
    await tester.pumpAndSettle();
    expect(find.text('End this interview?'), findsOneWidget);
    expect(find.textContaining('answered 1 of 3'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(fake.calls, isEmpty);
    expect(find.text('Question number 2?'), findsOneWidget);
  });

  testWidgets('confirming ends the interview and shows the summary', (tester) async {
    final fake = await pumpRoom(tester, makeView(answered: 1));
    await tester.tap(find.text('End Interview'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'End interview'));
    await tester.pumpAndSettle();
    expect(fake.calls, ['end']);
    expect(find.text('Ended early'), findsOneWidget);
    expect(find.textContaining('ended early'), findsWidgets);
    expect(find.text('View report'), findsOneWidget);
    expect(find.text('Not reached'), findsWidgets);
  });

  testWidgets('a completed interview opens straight on its summary', (tester) async {
    await pumpRoom(tester, makeView(status: SessionStatus.completed, answered: 3));
    expect(find.text('Completed'), findsOneWidget);
    expect(find.text('Start another interview'), findsOneWidget);
    expect(find.text('Submit Answer'), findsNothing);
    expect(find.text('View report'), findsOneWidget);
    expect(find.textContaining('Get detailed scores and feedback'), findsOneWidget);
  });

  testWidgets('an interview with no answers offers no report, and says why', (tester) async {
    await pumpRoom(tester, makeView(status: SessionStatus.abandoned, answered: 0));
    expect(find.text('View report'), findsNothing);
    expect(find.textContaining('skipped questions are never scored'), findsOneWidget);
  });

  testWidgets('a saved draft is restored after a reload', (tester) async {
    await pumpRoom(tester, makeView(), prefs: {'draft_1_100': 'Half-written thought'});
    expect(find.text('Half-written thought'), findsOneWidget);
  });

  testWidgets('says when a question was written by AI', (tester) async {
    await pumpRoom(tester, makeView(source: ContentSource.ai));
    expect(find.text('Written by AI'), findsOneWidget);
    expect(find.text('Built-in question bank (no AI)'), findsNothing);
  });

  testWidgets('marks a follow-up question as one', (tester) async {
    await pumpRoom(tester, makeView(source: ContentSource.ai, followUpFirst: true));
    expect(find.text('Follow-up'), findsOneWidget);
  });

  testWidgets('shows the server notice after submitting, e.g. a failed follow-up',
      (tester) async {
    await pumpRoom(tester, makeView(followUps: true),
        noticeOnSubmit: 'A follow-up question could not be generated (timeout) so the interview continues.');
    await tester.enterText(find.byType(TextField), 'An answer');
    await tester.tap(find.text('Submit Answer'));
    await tester.pumpAndSettle();
    expect(find.textContaining('A follow-up question could not be generated'), findsOneWidget);
    expect(find.text('Question number 2?'), findsOneWidget);
  });

  testWidgets('works on a phone width', (tester) async {
    await pumpRoom(tester, makeView(), size: const Size(390, 1400));
    expect(find.text('Question number 1?'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
