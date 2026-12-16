import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:interviewx/core/constants/labels.dart';
import 'package:interviewx/design_system/app_theme.dart';
import 'package:interviewx/features/interview/interview_form.dart';
import 'package:interviewx/features/interview/start_interview_screen.dart';
import 'package:interviewx/features/resume/resume_hub_screen.dart';
import 'package:interviewx/state/interview_state.dart';
import 'package:interviewx/state/resume_state.dart';
import 'package:interviewx_client/interviewx_client.dart';

import 'support/fakes.dart';

ResumeView sampleResume({
  int id = 1,
  String name = 'jane.pdf',
  ContentSource source = ContentSource.computed,
  String? model,
  bool aiAvailable = false,
  String? reason = 'AI is not set up on this server.',
  String? role = 'Backend Developer',
  int? relevance = 72,
}) =>
    ResumeView(
      resume: ResumeRecord(
        id: id,
        authUserId: testUserId,
        fileName: name,
        mimeType: 'application/pdf',
        sizeBytes: 20480,
        contentHash: 'h$id',
        createdAt: DateTime(2026, 12, 16),
      ),
      analysis: ResumeAnalysis(
        id: id,
        authUserId: testUserId,
        resumeId: id,
        targetRole: role,
        summary: 'Calculated by rules, not written by an AI. This resume has 4 skills.',
        skills: const ['Python', 'Django', 'PostgreSQL'],
        education: const ['B.Tech in Computer Science, Sample Institute'],
        projects: const ['Library Management System'],
        experience: const ['Software Engineer, Northwind Labs'],
        certifications: const ['AWS Certified Cloud Practitioner'],
        strengths: const ['Shows hands-on work: 2 projects are listed.'],
        improvements: const ['Few bullet points include numbers.'],
        missingSkills: const ['Kubernetes'],
        recommendedQuestions: const ['Walk me through your project "Library Management System".'],
        roleRelevanceScore: relevance,
        source: source,
        model: model,
      ),
      aiAvailable: aiAvailable,
      aiUnavailableReason: reason,
    );

JobDescriptionAnalysis sampleJd({int? match}) => JobDescriptionAnalysis(
      roleGuess: 'Backend Developer',
      experienceLevelGuess: ExperienceLevel.years0to2,
      yearsRequired: 2,
      requiredSkills: const ['Python', 'Django', 'Docker'],
      preferredSkills: const ['Kubernetes'],
      responsibilities: const ['Build REST APIs in Python and Django'],
      suggestedSubjects: const ['Web Development'],
      suggestedQuestions: const ['This role asks for Python. Describe a time you used it?'],
      resumeName: match == null ? null : 'jane.pdf',
      matchedSkills: match == null ? const [] : const ['Python', 'Django'],
      missingSkills: match == null ? const [] : const ['Docker'],
      matchScore: match,
      source: ContentSource.computed,
      notes: const ['Worked out by rules from the text you pasted. It is not written by an AI.'],
    );

class FakeResumes implements ResumeRepository {
  List<ResumeView> items;
  Object? uploadError;
  final List<String> uploads = [];
  final List<({int id, String? role, bool ai})> analyses = [];
  final List<int> deletes = [];
  final List<({String text, String? role, int? resumeId})> jdCalls = [];
  FakeResumes([this.items = const []]);

  @override
  Future<List<ResumeView>> list() async => items;

  @override
  Future<ResumeView> upload(String fileName, Uint8List bytes) async {
    uploads.add(fileName);
    if (uploadError != null) throw uploadError!;
    final v = sampleResume(id: items.length + 1, name: fileName);
    items = [v, ...items];
    return v;
  }

  @override
  Future<ResumeView> analyze({required int resumeId, String? targetRole, required bool useAi}) async {
    analyses.add((id: resumeId, role: targetRole, ai: useAi));
    final v = sampleResume(
        id: resumeId,
        source: useAi ? ContentSource.ai : ContentSource.computed,
        model: useAi ? 'example-model' : null,
        aiAvailable: true,
        reason: null,
        role: targetRole);
    items = [for (final i in items) i.resume.id == resumeId ? v : i];
    return v;
  }

  @override
  Future<void> delete(int resumeId) async {
    deletes.add(resumeId);
    items = items.where((v) => v.resume.id != resumeId).toList();
  }

  @override
  Future<JobDescriptionAnalysis> analyzeJobDescription(
      {required String text, String? targetRole, int? resumeId}) async {
    jdCalls.add((text: text, role: targetRole, resumeId: resumeId));
    return sampleJd(match: resumeId == null ? null : 67);
  }
}

late ProviderContainer container;

Future<void> pumpHub(
  WidgetTester tester,
  FakeResumes repo, {
  PickedResume? picked,
  Object? pickError,
  bool ai = false,
  int tab = 0,
}) async {
  tester.view.physicalSize = const Size(1300, 3200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final base = await baseOverrides(
      profile: sampleProfile(complete: true),
      ai: ai ? withAi : noAi,
      resumesOverride:
          resumesProvider.overrideWith((ref) => ref.watch(resumeRepositoryProvider).list()));
  final List<Override> overrides = [
    ...base,
    resumeRepositoryProvider.overrideWithValue(repo),
    resumePickerProvider.overrideWithValue(() async {
      if (pickError != null) throw pickError;
      return picked;
    }),
    activeInterviewProvider.overrideWith((ref) async => null),
  ];
  final router = GoRouter(initialLocation: '/app/resume', routes: [
    GoRoute(
        path: '/app/resume',
        builder: (_, _) => Scaffold(body: ResumeHubScreen(initialTab: tab))),
    GoRoute(path: '/app/interview/new', builder: (_, _) => const Scaffold(body: Text('START PAGE'))),
  ]);
  container = ProviderContainer(overrides: overrides);
  addTearDown(container.dispose);
  await tester.pumpWidget(UncontrolledProviderScope(
    container: container,
    child: MaterialApp.router(theme: buildTheme(Brightness.dark), routerConfig: router),
  ));
  await tester.pumpAndSettle();
}

void main() {
  group('resume tab', () {
    testWidgets('with no resume it explains what to do and states the privacy rules', (tester) async {
      await pumpHub(tester, FakeResumes());
      expect(find.text('No resume yet'), findsOneWidget);
      expect(find.text('Choose PDF or DOCX'), findsOneWidget);
      expect(find.textContaining('The file itself is not kept'), findsOneWidget);
      expect(find.textContaining('up to 2 MB'), findsOneWidget);
    });

    testWidgets('uploading shows the analysis and labels it as calculated, not AI', (tester) async {
      final repo = FakeResumes();
      await pumpHub(tester, repo, picked: PickedResume('jane.pdf', Uint8List.fromList([1, 2, 3])));
      await tester.tap(find.text('Choose PDF or DOCX'));
      await tester.pumpAndSettle();

      expect(repo.uploads, ['jane.pdf']);
      expect(find.text('jane.pdf'), findsWidgets);
      expect(find.text('Calculated by rules, not AI'), findsOneWidget);
      expect(find.text('Written by AI'), findsNothing);
      for (final t in ['Python', 'Django', 'PostgreSQL', 'Kubernetes', 'Library Management System',
        'Software Engineer, Northwind Labs', 'AWS Certified Cloud Practitioner']) {
        expect(find.text(t), findsWidgets, reason: t);
      }
      expect(find.text('72'), findsOneWidget);
      expect(find.text('Strengths'), findsOneWidget);
      expect(find.text('Areas for improvement'), findsOneWidget);
      expect(find.text('Recommended questions'), findsOneWidget);
    });

    testWidgets('a file that is too large is explained and nothing is uploaded', (tester) async {
      final repo = FakeResumes();
      await pumpHub(tester, repo, pickError: StateError('too large'));
      await tester.tap(find.text('Choose PDF or DOCX'));
      await tester.pumpAndSettle();
      expect(find.textContaining('larger than 2 MB'), findsOneWidget);
      expect(repo.uploads, isEmpty);
    });

    testWidgets('cancelling the file chooser does nothing', (tester) async {
      final repo = FakeResumes();
      await pumpHub(tester, repo);
      await tester.tap(find.text('Choose PDF or DOCX'));
      await tester.pumpAndSettle();
      expect(repo.uploads, isEmpty);
      expect(find.text('No resume yet'), findsOneWidget);
    });

    testWidgets("the server's reason for refusing a file is shown", (tester) async {
      final repo = FakeResumes()
        ..uploadError = AppException(code: 'validation', message: 'This PDF looks like a scanned image.');
      await pumpHub(tester, repo, picked: PickedResume('scan.pdf', Uint8List(3)));
      await tester.tap(find.text('Choose PDF or DOCX'));
      await tester.pumpAndSettle();
      expect(find.text('This PDF looks like a scanned image.'), findsOneWidget);
      expect(find.text('No resume yet'), findsOneWidget);
    });

    testWidgets('AI analysis is unavailable, with the reason, when AI is not set up', (tester) async {
      await pumpHub(tester, FakeResumes([sampleResume()]));
      expect(find.textContaining('AI is not set up on this server. The analysis above is calculated by rules'), findsOneWidget);
      final aiButton = find.widgetWithText(OutlinedButton, 'Analyze with AI');
      expect(tester.widget<OutlinedButton>(aiButton).onPressed, isNull);
    });

    testWidgets('AI analysis asks first, names the provider, and sends nothing on cancel', (tester) async {
      final repo = FakeResumes([sampleResume(aiAvailable: true, reason: null)]);
      await pumpHub(tester, repo, ai: true);
      await tester.tap(find.text('Analyze with AI'));
      await tester.pumpAndSettle();
      expect(find.text('Analyze with AI?'), findsOneWidget);
      expect(find.textContaining('api.example-ai.test'), findsOneWidget);
      expect(find.textContaining('contact details'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(repo.analyses, isEmpty);

      await tester.tap(find.text('Analyze with AI'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Send and analyze'));
      await tester.pumpAndSettle();
      expect(repo.analyses.single.ai, isTrue);
      expect(find.text('Written by AI (example-model)'), findsOneWidget);
      expect(find.text('Calculated by rules, not AI'), findsNothing);
    });

    testWidgets('re-analyzing for another role sends that role and never uses AI', (tester) async {
      final repo = FakeResumes([sampleResume(aiAvailable: true, reason: null)]);
      await pumpHub(tester, repo, ai: true);
      await tester.tap(find.text('Backend Developer').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Data Analyst').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Re-analyze'));
      await tester.pumpAndSettle();
      expect(repo.analyses.single, (id: 1, role: 'Data Analyst', ai: false));
    });

    testWidgets('deleting asks for confirmation and then removes the resume', (tester) async {
      final repo = FakeResumes([sampleResume()]);
      await pumpHub(tester, repo);
      await tester.tap(find.byTooltip('Delete resume'));
      await tester.pumpAndSettle();
      expect(find.text('Delete this resume?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(repo.deletes, isEmpty);

      await tester.tap(find.byTooltip('Delete resume'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(repo.deletes, [1]);
      expect(find.text('No resume yet'), findsOneWidget);
    });

    testWidgets('several resumes can be switched between', (tester) async {
      final repo = FakeResumes([sampleResume(id: 2, name: 'newer.pdf'), sampleResume(id: 1, name: 'older.pdf')]);
      await pumpHub(tester, repo);
      expect(find.byType(ChoiceChip), findsNWidgets(2));
      await tester.tap(find.widgetWithText(ChoiceChip, 'older.pdf'));
      await tester.pumpAndSettle();
      expect(find.text('older.pdf'), findsWidgets);
    });

    testWidgets('"Start an interview" hands the resume to the Start page', (tester) async {
      await pumpHub(tester, FakeResumes([sampleResume(id: 7)]));
      await tester.tap(find.text('Start an interview from this resume'));
      await tester.pumpAndSettle();
      expect(find.text('START PAGE'), findsOneWidget);
      final prefill = container.read(startPrefillProvider)!;
      expect(prefill.resumeId, 7);
      expect(prefill.jobRole, 'Backend Developer');
    });
  });

  group('job description tab', () {
    testWidgets('refuses text that is too short without calling the server', (tester) async {
      final repo = FakeResumes();
      await pumpHub(tester, repo, tab: 1);
      await tester.enterText(find.byType(TextField).first, 'Python developer');
      await tester.tap(find.text('Analyze job description'));
      await tester.pumpAndSettle();
      expect(find.textContaining('at least 60 characters'), findsOneWidget);
      expect(repo.jdCalls, isEmpty);
    });

    testWidgets('shows what the job asks for, labelled as calculated', (tester) async {
      final repo = FakeResumes();
      await pumpHub(tester, repo, tab: 1);
      await tester.enterText(find.byType(TextField).first, 'We need a backend developer. ' * 4);
      await tester.tap(find.text('Analyze job description'));
      await tester.pumpAndSettle();
      expect(repo.jdCalls.single.resumeId, isNull);
      expect(find.text('Calculated by rules, not AI'), findsOneWidget);
      expect(find.text('Required skills'), findsOneWidget);
      for (final t in ['Python', 'Django', 'Docker', 'Kubernetes', '2+ years asked', 'Web Development']) {
        expect(find.text(t), findsWidgets, reason: t);
      }
      expect(find.textContaining('Nothing is sent to an AI provider'), findsOneWidget);
    });

    testWidgets('compares with a chosen resume and shows the gap', (tester) async {
      final repo = FakeResumes([sampleResume()]);
      await pumpHub(tester, repo, tab: 1);
      await tester.enterText(find.byType(TextField).first, 'We need a backend developer. ' * 4);
      await tester.tap(find.text('Do not compare'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('jane.pdf').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Analyze job description'));
      await tester.pumpAndSettle();
      expect(repo.jdCalls.single.resumeId, 1);
      expect(find.text('67'), findsOneWidget);
      expect(find.text('Required, but not on your resume'), findsOneWidget);
    });

    testWidgets('"Start an interview" hands over the job description and resume', (tester) async {
      final repo = FakeResumes([sampleResume()]);
      await pumpHub(tester, repo, tab: 1);
      final text = 'We need a backend developer. ' * 4;
      await tester.enterText(find.byType(TextField).first, text);
      await tester.tap(find.text('Analyze job description'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Start an interview for this job'));
      await tester.pumpAndSettle();
      final prefill = container.read(startPrefillProvider)!;
      expect(prefill.jobDescription, text.trim());
      expect(prefill.jobRole, 'Backend Developer');
      expect(prefill.experience, ExperienceLevel.years0to2, reason: 'the posting\'s level guess is handed over');
    });
  });

  group('Start page', () {
    Future<void> pumpStart(WidgetTester tester, {StartPrefill? prefill, List<ResumeView> resumes = const []}) async {
      tester.view.physicalSize = const Size(1300, 3000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final base = await baseOverrides(profile: sampleProfile(complete: true), resumes: resumes);
      await tester.pumpWidget(ProviderScope(
        overrides: [
          ...base,
          activeInterviewProvider.overrideWith((ref) async => null),
          if (prefill != null) startPrefillProvider.overrideWith(() => _Prefilled(prefill)),
        ],
        child: MaterialApp(
            theme: buildTheme(Brightness.dark),
            home: const Scaffold(body: StartInterviewScreen())),
      ));
      await tester.pumpAndSettle();
    }

    testWidgets('without a resume it offers an upload', (tester) async {
      await pumpStart(tester);
      expect(find.text('No resume uploaded yet.'), findsOneWidget);
      expect(find.text('Upload a resume'), findsOneWidget);
    });

    testWidgets('with a resume it can be chosen', (tester) async {
      await pumpStart(tester, resumes: [sampleResume()]);
      expect(find.text('Use my resume'), findsOneWidget);
      expect(find.text('Do not use a resume'), findsOneWidget);
    });

    testWidgets('values from the resume or job description pages are filled in', (tester) async {
      await pumpStart(tester,
          resumes: [sampleResume(id: 5)],
          prefill: const StartPrefill(
              resumeId: 5,
              jobDescription: 'Requirements: Python and Django.',
              jobRole: 'Data Analyst',
              experience: ExperienceLevel.years2to5));
      expect(find.text('Requirements: Python and Django.'), findsOneWidget);
      final chip = tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, ExperienceLevel.years2to5.label));
      expect(chip.selected, isTrue);
      expect(find.text('jane.pdf'), findsWidgets);
      expect(find.text('Data Analyst'), findsWidgets);
    });
  });

  group('InterviewForm', () {
    test('carries the chosen resume into the request, and can clear it', () {
      const base = InterviewForm(roleChoice: 'Backend Developer');
      expect(base.toConfig().resumeId, isNull);
      final withResume = base.copyWith(resumeId: 9);
      expect(withResume.toConfig().resumeId, 9);
      expect(withResume.copyWith(jobDescription: 'x').resumeId, 9, reason: 'other edits keep it');
      expect(withResume.copyWith(resumeId: null).resumeId, isNull);
    });
  });
}

class _Prefilled extends StartPrefillNotifier {
  final StartPrefill value;
  _Prefilled(this.value);
  @override
  StartPrefill? build() => value;
}
