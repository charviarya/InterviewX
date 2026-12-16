import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:interviewx/core/format.dart';
import 'package:interviewx/design_system/app_theme.dart';
import 'package:interviewx/design_system/widgets/app_button.dart';
import 'package:interviewx/design_system/widgets/confirm_dialog.dart';
import 'package:interviewx/design_system/widgets/state_views.dart';

Widget _wrap(Widget child) => MaterialApp(
      theme: buildTheme(Brightness.light),
      home: Scaffold(body: Center(child: child)),
    );

void main() {
  group('AppButton', () {
    testWidgets('calls onPressed', (tester) async {
      var taps = 0;
      await tester.pumpWidget(_wrap(AppButton(label: 'Go', onPressed: () => taps++)));
      await tester.tap(find.text('Go'));
      expect(taps, 1);
    });

    testWidgets('loading state blocks double submits', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
          _wrap(AppButton(label: 'Save', loading: true, onPressed: () => taps++)));
      await tester.tap(find.text('Save'));
      expect(taps, 0);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });

  testWidgets('EmptyState shows its action and fires it', (tester) async {
    var done = false;
    await tester.pumpWidget(_wrap(EmptyState(
        icon: Icons.inbox,
        title: 'Nothing here',
        message: 'Add something',
        actionLabel: 'Add',
        onAction: () => done = true)));
    await tester.tap(find.text('Add'));
    expect(done, isTrue);
  });

  testWidgets('ErrorState offers retry', (tester) async {
    var retried = false;
    await tester.pumpWidget(
        _wrap(ErrorState(message: 'Boom', onRetry: () => retried = true)));
    await tester.tap(find.text('Try again'));
    expect(retried, isTrue);
  });

  testWidgets('type-to-confirm dialog only enables the button on exact text',
      (tester) async {
    bool? result;
    await tester.pumpWidget(_wrap(Builder(
      builder: (context) => AppButton(
        label: 'Open',
        onPressed: () async => result = await showTypeToConfirmDialog(context,
            title: 'Delete?',
            message: 'Gone forever.',
            phrase: 'DELETE',
            confirmLabel: 'Delete forever'),
      ),
    )));
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    FilledButton confirm() => tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, 'Delete forever'));
    expect(confirm().onPressed, isNull);

    await tester.enterText(find.byType(TextField), 'delete');
    await tester.pump();
    expect(confirm().onPressed, isNull); // case-sensitive

    await tester.enterText(find.byType(TextField), 'DELETE');
    await tester.pump();
    expect(confirm().onPressed, isNotNull);
    await tester.tap(find.text('Delete forever'));
    await tester.pumpAndSettle();
    expect(result, isTrue);
  });

  group('format helpers', () {
    test('durations', () {
      expect(formatDuration(0), '0 min');
      expect(formatDuration(30), '<1 min');
      expect(formatDuration(1200), '20 min');
      expect(formatDuration(5400), '1h 30m');
      expect(formatDuration(7200), '2h');
    });

    test('hours and scores', () {
      expect(formatHours(5400), '1.5 h');
      expect(formatHours(0), '0.0 h');
      expect(formatScore(null), '-');
      expect(formatScore(79.6), '80');
    });

    test('relative time', () {
      final now = DateTime(2026, 12, 16, 12);
      expect(formatRelative(now, now: now), 'just now');
      expect(formatRelative(now.subtract(const Duration(minutes: 5)), now: now), '5 min ago');
      expect(formatRelative(now.subtract(const Duration(hours: 3)), now: now), '3 h ago');
      expect(formatRelative(now.subtract(const Duration(days: 2)), now: now), '2 d ago');
    });
  });
}
