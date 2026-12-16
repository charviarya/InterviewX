import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:interviewx/design_system/app_theme.dart';
import 'package:interviewx/features/dashboard/dashboard_screen.dart';
import 'package:interviewx_client/interviewx_client.dart';

import 'support/fakes.dart';

Future<void> _pump(WidgetTester tester, DashboardData data,
    {MyProfile? profile, Size size = const Size(1400, 2400)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final overrides =
      await baseOverrides(profile: profile ?? sampleProfile(), dashboard: data);
  await tester.pumpWidget(ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      theme: buildTheme(Brightness.dark),
      home: const Scaffold(body: DashboardScreen()),
    ),
  ));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('new account: welcome, onboarding, no invented statistics',
      (tester) async {
    await _pump(tester, emptyDashboard());
    expect(find.text('Welcome back, Test User!'), findsOneWidget);
    expect(find.text('Finish setting up your profile'), findsOneWidget);
    expect(find.text('No interviews yet'), findsOneWidget);
    expect(find.text('Nothing to recommend yet'), findsOneWidget);
    expect(find.text('No activity yet'), findsOneWidget);
    expect(find.text('No scores to chart yet'), findsOneWidget);
    // All five headline cards are present with their honest empty values.
    for (final label in [
      'Total Interviews',
      'Average Score',
      'Best Performance',
      'Practice Hours',
      'Questions Answered'
    ]) {
      expect(find.text(label), findsOneWidget);
    }
    expect(find.text('0.0 h'), findsOneWidget);
    expect(find.text('No scored interviews yet'), findsNWidgets(2));
  });

  testWidgets('starting an interview, uploading a resume and coding are enabled; unbuilt actions are disabled and labelled',
      (tester) async {
    await _pump(tester, emptyDashboard());
    final start = tester.widget<ListTile>(find.widgetWithText(ListTile, 'Start New Interview'));
    expect(start.enabled, isTrue);
    expect(start.onTap, isNotNull);
    final upload = tester.widget<ListTile>(find.widgetWithText(ListTile, 'Upload Resume'));
    expect(upload.enabled, isTrue);
    expect(upload.onTap, isNotNull);
    final coding = tester.widget<ListTile>(find.widgetWithText(ListTile, 'Practice Coding'));
    expect(coding.enabled, isTrue);
    expect(coding.onTap, isNotNull);
    final analytics = tester.widget<ListTile>(find.widgetWithText(ListTile, 'View Analytics'));
    expect(analytics.enabled, isTrue);
    expect(analytics.onTap, isNotNull);
    expect(find.text('Soon'), findsNothing);
  });

  testWidgets('shows real numbers and interviews from the server data',
      (tester) async {
    final now = DateTime.now();
    final data = DashboardData(
      stats: DashboardStats(
        totalInterviews: 3,
        completedInterviews: 2,
        averageScore: 70,
        bestScore: 80,
        practiceSeconds: 5400,
        questionsAnswered: 12,
      ),
      scoreTrend: [
        ProgressPoint(
            label: 'Jan 1', periodStart: now, averageScore: 60, interviewCount: 1, practiceMinutes: 10),
        ProgressPoint(
            label: 'Jan 8', periodStart: now, averageScore: 80, interviewCount: 1, practiceMinutes: 20),
      ],
      weeklyProgress: const [],
      monthlyProgress: const [],
      recentInterviews: [
        InterviewSummary(
          id: 1,
          title: 'Backend practice',
          jobRole: 'Backend Developer',
          interviewType: InterviewType.technical,
          startedAt: now,
          durationSeconds: 1200,
          score: 80,
          status: SessionStatus.completed,
        ),
      ],
      recommendations: const [],
      recentActivity: [
        ActivityItem(action: 'user_registered', description: 'Joined InterviewX', occurredAt: now),
      ],
    );
    await _pump(tester, data, profile: sampleProfile(complete: true));
    expect(find.text('Finish setting up your profile'), findsNothing);
    expect(find.text('1.5 h'), findsOneWidget);
    expect(find.text('12'), findsOneWidget);
    expect(find.text('70'), findsOneWidget);
    expect(find.text('Backend practice'), findsOneWidget);
    expect(find.text('Completed'), findsOneWidget);
    expect(find.text('Joined InterviewX'), findsOneWidget);
    expect(find.text('No scores to chart yet'), findsNothing);
  });

  testWidgets('layout adapts to a phone width without overflow', (tester) async {
    await _pump(tester, emptyDashboard(), size: const Size(390, 2600));
    expect(find.text('Welcome back, Test User!'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
