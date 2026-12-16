import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:interviewx/design_system/app_theme.dart';
import 'package:interviewx/features/interview/start_interview_screen.dart';
import 'package:interviewx/state/interview_state.dart';
import 'package:interviewx/state/voice_state.dart';
import 'package:interviewx_client/interviewx_client.dart';

import 'support/fakes.dart';

Future<void> pumpStart(WidgetTester tester,
    {Size size = const Size(1300, 2400), AiStatus? ai, List<Override> extra = const []}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final overrides = await baseOverrides(profile: sampleProfile(complete: true), ai: ai);
  await tester.pumpWidget(ProviderScope(
    overrides: [
      ...overrides,
      ...extra,
      activeInterviewProvider.overrideWith((ref) async => null),
    ],
    child: MaterialApp(
      theme: buildTheme(Brightness.dark),
      home: const Scaffold(body: StartInterviewScreen()),
    ),
  ));
  await tester.pumpAndSettle();
}

FilledButton startButton(WidgetTester tester) => tester.widget<FilledButton>(
    find.widgetWithText(FilledButton, 'Start interview'));

void main() {
  testWidgets('offers every option from the product spec', (tester) async {
    await pumpStart(tester);
    for (final text in [
      'Start an interview',
      'Job role',
      'Experience level',
      'Student', 'Fresher', '0–2 Years', '2–5 Years', '5+ Years',
      'HR interview', 'Technical interview', 'Coding interview',
      'Behavioral interview', 'Mixed interview',
      'Beginner', 'Intermediate', 'Advanced',
      '10 minutes', '20 minutes', '30 minutes', '45 minutes',
      'Custom',
      'Enable hints', 'Enable timer',
      'Enable follow-up questions', 'Enable question reading',
    ]) {
      expect(find.text(text), findsWidgets, reason: text);
    }
  });

  testWidgets('starts from the profile: role and experience are preselected',
      (tester) async {
    await pumpStart(tester);
    expect(find.text('Backend Developer'), findsWidgets);
    expect(find.text('Backend Developer'), findsAtLeastNWidgets(1));
    expect(startButton(tester).onPressed, isNotNull);
  });

  testWidgets('without browser speech support, voice and reading are unavailable and explained',
      (tester) async {
    await pumpStart(tester);
    final voice = tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Voice'));
    final both = tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Both'));
    expect(voice.onSelected, isNull);
    expect(both.onSelected, isNull);
    expect(tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Text')).selected, isTrue);
    expect(find.textContaining('this browser does not have'), findsOneWidget);
    final read = tester.widget<SwitchListTile>(
        find.widgetWithText(SwitchListTile, 'Enable question reading'));
    expect(read.onChanged, isNull);
    expect(find.textContaining("can't read text aloud"), findsOneWidget);
    final followUps = tester.widget<SwitchListTile>(
        find.widgetWithText(SwitchListTile, 'Enable follow-up questions'));
    expect(followUps.onChanged, isNull);
    expect(followUps.value, isFalse);
  });

  testWidgets('with browser speech support, voice, both and reading can be chosen',
      (tester) async {
    await pumpStart(tester, extra: [
      speechRecognizerProvider.overrideWithValue(FakeRecognizer()),
      speechSynthesizerProvider.overrideWithValue(FakeSynthesizer()),
    ]);
    expect(find.text('You type your answers.'), findsOneWidget);
    await tester.tap(find.text('Voice'));
    await tester.pumpAndSettle();
    expect(tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Voice')).selected, isTrue);
    expect(find.textContaining('never records or stores audio'), findsOneWidget);
    expect(find.textContaining('may send the audio'), findsOneWidget);
    await tester.tap(find.text('Both'));
    await tester.pumpAndSettle();
    expect(tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Both')).selected, isTrue);
    await tester.tap(find.text('Text'));
    await tester.pumpAndSettle();
    expect(find.text('You type your answers.'), findsOneWidget);

    final read = find.widgetWithText(SwitchListTile, 'Enable question reading');
    expect(tester.widget<SwitchListTile>(read).value, isFalse);
    await tester.tap(read);
    await tester.pumpAndSettle();
    expect(tester.widget<SwitchListTile>(read).value, isTrue);
  });

  testWidgets('subjects appear only for interview types that use them', (tester) async {
    await pumpStart(tester);
    expect(find.text('Subjects (optional)'), findsOneWidget); // technical is default
    await tester.tap(find.text('HR interview'));
    await tester.pumpAndSettle();
    expect(find.text('Subjects (optional)'), findsNothing);
    await tester.tap(find.text('Mixed interview'));
    await tester.pumpAndSettle();
    expect(find.text('Subjects (optional)'), findsOneWidget);
    expect(find.text('SQL'), findsOneWidget);
    expect(find.text('Data Structures and Algorithms'), findsOneWidget);
  });

  testWidgets('too many questions for the duration blocks starting and says why',
      (tester) async {
    await pumpStart(tester);
    await tester.tap(find.text('10 minutes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Custom'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextFormField, 'Questions (1–15)'), '20');
    await tester.pumpAndSettle();
    expect(find.textContaining('too many for 10 minutes'), findsOneWidget);
    expect(startButton(tester).onPressed, isNull);

    await tester.enterText(find.widgetWithText(TextFormField, 'Questions (1–15)'), '8');
    await tester.pumpAndSettle();
    expect(find.textContaining('too many'), findsNothing);
    expect(startButton(tester).onPressed, isNotNull);
  });

  testWidgets('a custom role must be entered before starting', (tester) async {
    await pumpStart(tester);
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Custom Role').last);
    await tester.pumpAndSettle();
    expect(find.textContaining('Enter the job role'), findsOneWidget);
    expect(startButton(tester).onPressed, isNull);

    await tester.enterText(find.widgetWithText(TextFormField, 'Custom role'), 'Site Reliability Engineer');
    await tester.pumpAndSettle();
    expect(find.textContaining('Enter the job role'), findsNothing);
    expect(find.text('Site Reliability Engineer'), findsWidgets);
    expect(startButton(tester).onPressed, isNotNull);
  });

  testWidgets('states that questions come from the question bank', (tester) async {
    await pumpStart(tester);
    expect(find.textContaining('built-in question bank'), findsOneWidget);
  });

  testWidgets('works on a phone width', (tester) async {
    await pumpStart(tester, size: const Size(390, 3600));
    expect(find.text('Start interview'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('AI controls', () {
    SwitchListTile sw(WidgetTester tester, String title) =>
        tester.widget<SwitchListTile>(find.widgetWithText(SwitchListTile, title));

    testWidgets('say plainly that AI is not set up and stay switched off', (tester) async {
      await pumpStart(tester);
      expect(find.text('Question bank'), findsOneWidget);
      expect(find.textContaining('AI is not set up on this server'), findsWidgets);
      final ai = sw(tester, 'Let AI write the questions');
      expect(ai.onChanged, isNull);
      expect(ai.value, isFalse);
      final followUps = sw(tester, 'Enable follow-up questions');
      expect(followUps.onChanged, isNull);
      expect(followUps.value, isFalse);
    });

    testWidgets('are offered, and on by default, when the server has AI', (tester) async {
      await pumpStart(tester, ai: withAi);
      expect(find.text('AI available'), findsOneWidget);
      expect(find.textContaining('example-model'), findsOneWidget);
      expect(find.textContaining('api.example-ai.test'), findsOneWidget);
      final ai = sw(tester, 'Let AI write the questions');
      expect(ai.onChanged, isNotNull);
      expect(ai.value, isTrue);
      final followUps = sw(tester, 'Enable follow-up questions');
      expect(followUps.onChanged, isNotNull);
      expect(followUps.value, isFalse);
    });

    testWidgets('can be switched on and off by the user', (tester) async {
      await pumpStart(tester, ai: withAi);
      await tester.tap(find.widgetWithText(SwitchListTile, 'Enable follow-up questions'));
      await tester.pumpAndSettle();
      expect(sw(tester, 'Enable follow-up questions').value, isTrue);
      await tester.tap(find.widgetWithText(SwitchListTile, 'Let AI write the questions'));
      await tester.pumpAndSettle();
      expect(sw(tester, 'Let AI write the questions').value, isFalse);
    });
  });
}
