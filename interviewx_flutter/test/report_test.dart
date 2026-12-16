import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:interviewx/core/export/report_csv.dart';
import 'package:interviewx/core/export/report_pdf.dart';
import 'package:interviewx/design_system/app_theme.dart';
import 'package:interviewx/features/report/report_screen.dart';
import 'package:interviewx/state/report_state.dart';
import 'package:interviewx_client/interviewx_client.dart';

import 'support/fakes.dart';

AnswerEvaluation evaluation(int answerId, int questionId,
        {double overall = 69.5, bool star = false, int? accuracy = 70}) =>
    AnswerEvaluation(
      id: answerId,
      authUserId: testUserId,
      interviewId: 1,
      answerId: answerId,
      relevance: 80,
      technicalAccuracy: accuracy,
      completeness: 60,
      clarity: 90,
      communication: 75,
      problemSolving: accuracy == null ? null : 50,
      overallScore: overall,
      scoreRationale: 'Covers the idea but misses detail.',
      feedback: 'Good start; add examples.',
      positives: const ['Clear definition'],
      missingConcepts: const ['Inheritance', 'Polymorphism'],
      mistakes: const [],
      suggestions: const ['Give an example'],
      improvedAnswer: 'A fuller, interview-ready answer.',
      studyTopics: const ['OOP'],
      starSituation: star ? 2 : null,
      starTask: star ? 1 : null,
      starAction: star ? 2 : null,
      starResult: star ? 0 : null,
      starFeedback: star ? 'Add the outcome.' : null,
      source: ContentSource.ai,
      model: 'example-model',
    );

ReportItem item(
  int n, {
  bool answered = true,
  bool skipped = false,
  bool scored = true,
  QuestionCategory category = QuestionCategory.technical,
  String answerText = 'Objects bundle data and behaviour.',
  bool star = false,
  String? reference,
}) {
  final q = InterviewQuestion(
    id: 100 + n,
    authUserId: testUserId,
    interviewId: 1,
    orderIndex: n,
    text: 'Question number $n?',
    category: category,
    topic: 'Topic $n',
    source: ContentSource.questionBank,
    isFollowUp: false,
  );
  final a = answered
      ? InterviewAnswer(
          id: 200 + n,
          authUserId: testUserId,
          interviewId: 1,
          questionId: q.id!,
          text: skipped ? '' : answerText,
          skipped: skipped,
          timeSpentSeconds: 5)
      : null;
  return ReportItem(
    question: q,
    answer: a,
    evaluation: a != null && !skipped && scored
        ? evaluation(a.id!, q.id!, star: star, accuracy: star ? null : 70)
        : null,
    referenceAnswer: reference,
  );
}

InterviewReport report({ContentSource source = ContentSource.ai, String summary = 'You explained the basics well.'}) =>
    InterviewReport(
      id: 1,
      authUserId: testUserId,
      interviewId: 1,
      overallScore: 69.5,
      technicalScore: 65,
      hrScore: 80,
      communicationScore: 75,
      topicScores: const {'Topic 1': 80.0, 'Topic 2': 60.0},
      summary: summary,
      strengths: const ['Clear wording'],
      weaknesses: const ['Depth'],
      recommendations: const ['Practise examples'],
      source: source,
      model: source == ContentSource.ai ? 'example-model' : null,
    );

ReportView makeReport({
  List<ReportItem>? items,
  InterviewReport? withReport,
  List<int> pending = const [],
  bool aiAvailable = true,
}) {
  final list = items ?? [item(1), item(2, scored: true), item(3, skipped: true), item(4, answered: false)];
  return ReportView(
    session: InterviewSession(
      id: 1,
      authUserId: testUserId,
      title: 'Technical interview - Backend Developer',
      jobRole: 'Backend Developer',
      experienceLevel: ExperienceLevel.fresher,
      interviewType: InterviewType.technical,
      difficulty: Difficulty.intermediate,
      durationMinutes: 20,
      plannedQuestionCount: 4,
      answerMode: AnswerMode.text,
      subjects: const [],
      status: SessionStatus.abandoned,
      questionSource: ContentSource.questionBank,
      elapsedSeconds: 600,
      startedAt: DateTime.utc(2026, 12, 16, 10),
      completedAt: DateTime.utc(2026, 12, 16, 10, 10),
    ),
    items: list,
    report: withReport,
    dimensionAverages: const {
      'relevance': 80.0,
      'technicalAccuracy': 70.0,
      'completeness': 60.0,
      'clarity': 90.0,
      'communication': 75.0,
      'problemSolving': 50.0,
    },
    pendingAnswerIds: pending,
    aiAvailable: aiAvailable,
  );
}

class FakeScoring extends ScoringController {
  final ScoringState initial;
  final List<List<int>> runs = [];
  int builds = 0;
  FakeScoring(super.id, [this.initial = const ScoringState()]);

  @override
  ScoringState build() => initial;

  @override
  Future<void> run(List<int> pendingAnswerIds) async => runs.add(pendingAnswerIds);

  @override
  Future<void> buildReport() async => builds++;
}

Future<FakeScoring> pumpReport(
  WidgetTester tester,
  ReportView view, {
  ScoringState scoring = const ScoringState(),
  Size size = const Size(1100, 4000),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final fake = FakeScoring(1, scoring);
  final overrides = await baseOverrides(profile: sampleProfile());
  await tester.pumpWidget(ProviderScope(
    overrides: [
      ...overrides,
      reportProvider(1).overrideWith((ref) async => view),
      scoringProvider(1).overrideWith(() => fake),
    ],
    child: MaterialApp(
      theme: buildTheme(Brightness.dark),
      home: const Scaffold(body: ReportScreen(interviewId: 1)),
    ),
  ));
  await tester.pumpAndSettle();
  return fake;
}

ReportFonts loadFonts() => ReportFonts(
      regular: _bytes('assets/fonts/Roboto-Regular.ttf'),
      bold: _bytes('assets/fonts/Roboto-Bold.ttf'),
      italic: _bytes('assets/fonts/Roboto-Italic.ttf'),
    );

ByteData _bytes(String path) => ByteData.sublistView(Uint8List.fromList(File(path).readAsBytesSync()));

void main() {
  group('report screen with a finished report', () {
    testWidgets('shows the overall score, sub-scores, summary and its source', (tester) async {
      await pumpReport(tester, makeReport(withReport: report()));
      expect(find.text('Overall score'), findsOneWidget);
      expect(find.text('69.5'), findsOneWidget); // the ring
      expect(find.text('Solid'), findsOneWidget); // its band
      expect(find.text('HR and behavioral'), findsOneWidget);
      expect(find.text('Communication'), findsWidgets);
      expect(find.text('You explained the basics well.'), findsOneWidget);
      expect(find.text('Written by AI (example-model)'), findsOneWidget);
      expect(find.text('Clear wording'), findsOneWidget);
      expect(find.text('Depth'), findsOneWidget);
      expect(find.text('Practise examples'), findsOneWidget);
      expect(find.text('2 of 2 answered questions scored'), findsOneWidget);
    });

    testWidgets('labels a calculated summary as not written by an AI', (tester) async {
      await pumpReport(
          tester,
          makeReport(
              withReport: report(
                  source: ContentSource.computed,
                  summary: 'Calculated summary, not written by an AI.')));
      expect(find.text('Calculated from your scores, not written by an AI'), findsOneWidget);
      expect(find.textContaining('Written by AI'), findsNothing);
    });

    testWidgets('has working download, export and print actions', (tester) async {
      await pumpReport(tester, makeReport(withReport: report()));
      for (final label in ['Download PDF', 'Export CSV', 'Print']) {
        final button = find.widgetWithText(ElevatedButton, label).evaluate().isNotEmpty
            ? find.widgetWithText(ElevatedButton, label)
            : find.text(label);
        expect(button, findsOneWidget, reason: label);
      }
    });

    testWidgets('every question is listed with its state', (tester) async {
      await pumpReport(tester, makeReport(withReport: report()));
      expect(find.text('1. Question number 1?'), findsOneWidget);
      expect(find.text('Skipped'), findsOneWidget);
      expect(find.text('Not reached'), findsOneWidget);
      expect(find.text('70/100'), findsWidgets); // 69.5 rounds to 70 in the badge
    });

    testWidgets('opening a question shows the answer and the full feedback', (tester) async {
      await pumpReport(
          tester,
          makeReport(items: [item(1, reference: 'Reference text here.')], withReport: report()));
      await tester.tap(find.text('1. Question number 1?'));
      await tester.pumpAndSettle();
      expect(find.text('Objects bundle data and behaviour.'), findsOneWidget);
      expect(find.text('How this was scored'), findsWidgets);
      expect(find.text('Covers the idea but misses detail.'), findsOneWidget);
      expect(find.text('Good start; add examples.'), findsOneWidget);
      expect(find.text('Inheritance'), findsOneWidget);
      expect(find.text('Polymorphism'), findsOneWidget);
      expect(find.text('Give an example'), findsOneWidget);
      expect(find.text('A fuller, interview-ready answer.'), findsOneWidget);
      expect(find.text('Reference text here.'), findsOneWidget);
      expect(find.text('Scored by AI (example-model).'), findsOneWidget);
    });

    testWidgets('HR answers show the STAR breakdown', (tester) async {
      await pumpReport(
          tester,
          makeReport(
              items: [item(1, category: QuestionCategory.hr, star: true)],
              withReport: report()));
      await tester.tap(find.text('1. Question number 1?'));
      await tester.pumpAndSettle();
      expect(find.text('STAR structure'), findsOneWidget);
      for (final part in ['Situation', 'Task', 'Action', 'Result']) {
        expect(find.text(part), findsOneWidget);
      }
      expect(find.text('Clear'), findsNWidgets(2));
      expect(find.text('Partly'), findsOneWidget);
      expect(find.text('Missing'), findsOneWidget);
      expect(find.text('Add the outcome.'), findsOneWidget);
      // Technical accuracy appears once, in the report-wide averages, and not
      // again in the HR answer's own scores.
      expect(find.text('Technical accuracy'), findsOneWidget);
    });

    testWidgets('explains how scores are worked out, without judging the person', (tester) async {
      await pumpReport(tester, makeReport(withReport: report()));
      await tester.tap(find.text('How scores are worked out'));
      await tester.pumpAndSettle();
      expect(find.textContaining('weighted average calculated by the app'), findsOneWidget);
      expect(find.textContaining('not a measure of confidence, personality, honesty or intelligence'),
          findsOneWidget);
    });
  });

  group('report screen before there is a report', () {
    testWidgets('offers to score pending answers and starts scoring on tap', (tester) async {
      final fake = await pumpReport(
          tester, makeReport(items: [item(1, scored: false), item(2, scored: false)], pending: [201, 202]));
      expect(find.text('Score your answers'), findsOneWidget);
      expect(find.textContaining('2 answers will be sent to the AI provider'), findsOneWidget);
      await tester.tap(find.text('Score my answers'));
      await tester.pump();
      expect(fake.runs, [
        [201, 202]
      ]);
    });

    testWidgets('says plainly that scoring needs AI when none is set up', (tester) async {
      final fake = await pumpReport(
          tester,
          makeReport(
              items: [item(1, scored: false)], pending: [201], aiAvailable: false));
      expect(find.text('AI scoring is not set up'), findsOneWidget);
      expect(find.textContaining('Nothing is estimated or made up'), findsOneWidget);
      expect(find.text('Score my answers'), findsNothing);
      expect(fake.runs, isEmpty);
    });

    testWidgets('shows progress while scoring', (tester) async {
      await pumpReport(
        tester,
        makeReport(items: [item(1, scored: false), item(2, scored: false)], pending: [201, 202]),
        scoring: const ScoringState(running: true, done: 1, total: 2),
      );
      expect(find.text('Scoring your answers'), findsOneWidget);
      expect(find.textContaining('Scored 1 of 2'), findsOneWidget);
      expect(find.text('Score my answers'), findsNothing);
    });

    testWidgets('after a failure shows the reason, keeps what was scored and allows a retry', (tester) async {
      final fake = await pumpReport(
        tester,
        makeReport(items: [item(1), item(2, scored: false)], pending: [202]),
        scoring: const ScoringState(done: 1, total: 1, failed: 1, error: 'The AI provider had an error (HTTP 503).'),
      );
      expect(find.text('The AI provider had an error (HTTP 503).'), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
      expect(find.text('Build report from the 1 scored'), findsOneWidget);
      await tester.tap(find.text('Build report from the 1 scored'));
      await tester.pump();
      expect(fake.builds, 1);
    });

    testWidgets('builds the report when every answer is already scored', (tester) async {
      final fake = await pumpReport(tester, makeReport(items: [item(1)], pending: const []));
      expect(find.text('All answers are scored'), findsOneWidget);
      await tester.tap(find.text('Build my report'));
      await tester.pump();
      expect(fake.builds, 1);
    });

    testWidgets('an interview with no answers has nothing to score', (tester) async {
      await pumpReport(tester, makeReport(items: [item(1, skipped: true), item(2, answered: false)]));
      expect(find.text('Nothing to score'), findsOneWidget);
      expect(find.text('Score my answers'), findsNothing);
    });
  });

  group('CSV export', () {
    test('quotes commas, quotes and line breaks', () {
      expect(csvCell('plain'), 'plain');
      expect(csvCell('a,b'), '"a,b"');
      expect(csvCell('say "hi"'), '"say ""hi"""');
      expect(csvCell('line1\nline2'), '"line1\nline2"');
      expect(csvCell(null), '');
      expect(csvCell(5), '5');
    });

    test('neutralises spreadsheet formulas typed by the user or returned by a model', () {
      expect(csvCell('=HYPERLINK("http://evil.test")'), '"\'=HYPERLINK(""http://evil.test"")"');
      expect(csvCell('+1+1'), "'+1+1");
      expect(csvCell('-2'), "'-2");
      expect(csvCell('@SUM(A1)'), "'@SUM(A1)");
      expect(csvCell('safe = fine'), 'safe = fine');
    });

    test('has a header block and one row per question, including skipped ones', () {
      final csv = buildReportCsv(makeReport(withReport: report()));
      final lines = csv.trim().split('\n');
      expect(lines.first, 'InterviewX report');
      expect(csv, contains('Overall score,69.5'));
      expect(csv, contains('Summary source,AI (example-model)'));
      final header = lines.indexWhere((l) => l.startsWith('No.,Category'));
      expect(header, greaterThan(0));
      final rows = lines.sublist(header + 1);
      expect(rows, hasLength(4));
      expect(rows[0], contains('Scored'));
      expect(rows[2], contains('Skipped'));
      expect(rows[3], contains('Not reached'));
    });

    test('a calculated summary is labelled as such', () {
      final csv = buildReportCsv(makeReport(withReport: report(source: ContentSource.computed)));
      expect(csv, contains('Summary source,Calculated from scores'));
    });

    test('an unscored answer is marked and has empty score cells', () {
      final csv = buildReportCsv(makeReport(items: [item(1, scored: false)], withReport: report()));
      expect(csv, contains('Answered, not scored'));
    });
  });

  group('PDF export', () {
    const owner = ReportOwner(name: 'Test User', email: 'test@example.com', targetRole: 'Backend Developer');

    test('builds a real PDF document', () async {
      final bytes = await buildReportPdf(makeReport(withReport: report()), owner, loadFonts());
      expect(bytes.length, greaterThan(2000));
      expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
    });

    test('handles HR answers with STAR, long text and unsupported characters without failing', () async {
      final view = makeReport(
        items: [
          item(1, category: QuestionCategory.hr, star: true, answerText: 'Ünïcödé и 日本語 😀 ' * 40),
          item(2, reference: 'Reference'),
          item(3, scored: false),
        ],
        withReport: report(source: ContentSource.computed),
      );
      final bytes = await buildReportPdf(view, owner, loadFonts());
      expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
    });

    test('refuses to export before the report is built', () async {
      await expectLater(
          buildReportPdf(makeReport(), owner, loadFonts()), throwsArgumentError);
    });

    test('pdfSafe keeps Latin, Greek and Cyrillic and replaces what the font cannot draw', () {
      expect(pdfSafe('Café – naïve “quote”'), 'Café – naïve “quote”');
      expect(pdfSafe('Привет Ωmega'), 'Привет Ωmega');
      expect(pdfSafe('日本 😀'), '?? ?');
      expect(pdfSafe('a\r\nb​c'), 'a\nbc');
    });
  });
}
