import 'dart:io';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart' show Session;
import 'package:test/test.dart';

import 'package:interviewx_server/src/generated/protocol.dart';
import 'package:interviewx_server/src/services/ai/ai_service.dart';
import 'package:interviewx_server/src/services/interview/question_bank_service.dart';
import 'fake_llm.dart';
import 'test_helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

ByteData fixture(String name) {
  final b = File('test/fixtures/$name').readAsBytesSync();
  return ByteData.view(Uint8List.fromList(b).buffer);
}

InterviewConfig cfg({
  int? resumeId,
  String? jd,
  bool useAi = false,
  InterviewType type = InterviewType.mixed,
  int count = 10,
}) =>
    InterviewConfig(
      jobRole: 'Backend Developer',
      experienceLevel: ExperienceLevel.fresher,
      interviewType: type,
      difficulty: Difficulty.intermediate,
      durationMinutes: 45,
      questionCount: count,
      answerMode: AnswerMode.text,
      subjects: const [],
      jobDescription: jd,
      resumeId: resumeId,
      useAi: useAi,
      followUpsEnabled: false,
      hintsEnabled: true,
      timerEnabled: true,
      readAloudEnabled: false,
    );

const reviewJson = '''{"summary":"A clear backend resume with measurable results.",
"strengths":["Quantified results in the Northwind role"],"improvements":["Add a short summary line"],
"missingSkills":["Kubernetes"],"roleRelevance":82,
"recommendedQuestions":["How did you reduce report time by 45%?","Why Redis caching at Northwind Labs?","Explain your Library Management System design?"]}''';

void main() {
  withServerpod('Given resumes and job descriptions', (sessionBuilder, endpoints) {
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

    Future<ResumeView> uploadJane(TestUser u) =>
        endpoints.resume.uploadResume(u.session, 'jane_resume.pdf', fixture('jane_resume_chrome.pdf'));
    Future<ResumeView> uploadArjun(TestUser u) =>
        endpoints.resume.uploadResume(u.session, 'arjun.docx', fixture('arjun_resume.docx'));

    group('upload', () {
      test('a PDF is read, analysed by rules and labelled as calculated', () async {
        final alice = await user('a@example.com');
        final v = await uploadJane(alice);
        expect(v.resume.fileName, 'jane_resume.pdf');
        expect(v.resume.mimeType, 'application/pdf');
        expect(v.resume.extractedText, isNull, reason: 'text never leaves the server');
        expect(v.resume.storagePath, isNull, reason: 'the file itself is not kept');
        final a = v.analysis!;
        expect(a.source, ContentSource.computed);
        expect(a.model, isNull);
        expect(a.skills, containsAll(['Python', 'Django', 'PostgreSQL', 'Docker']));
        expect(a.projects, contains('Library Management System'));
        expect(a.recommendedQuestions, isNotEmpty);
        expect(a.summary, contains('not written by an AI'));
        expect(llm.calls, 0, reason: 'uploading never calls an AI');
      });

      test('a DOCX is read too, and the profile target role is used when set', () async {
        final alice = await user('a@example.com');
        await endpoints.profile.updateProfile(
            alice.session,
            ProfileUpdateRequest(
                fullName: 'Alice Example',
                education: null,
                experienceLevel: ExperienceLevel.fresher,
                targetRole: 'Data Analyst',
                careerInterests: const []));
        final v = await uploadArjun(alice);
        expect(v.analysis!.targetRole, 'Data Analyst');
        expect(v.analysis!.roleRelevanceScore, isNotNull);
        expect(v.analysis!.skills, containsAll(['Python', 'SQL', 'Power BI']));
      });

      test('uploading the same file again returns the same resume', () async {
        final alice = await user('a@example.com');
        final one = await uploadJane(alice);
        final two = await uploadJane(alice);
        expect(two.resume.id, one.resume.id);
        expect(await ResumeRecord.db.count(db(), where: (t) => t.authUserId.equals(alice.id)), 1);
      });

      test('only the stored text and metadata are kept in the database', () async {
        final alice = await user('a@example.com');
        final v = await uploadJane(alice);
        final row = await ResumeRecord.db.findById(db(), v.resume.id!);
        expect(row!.extractedText, contains('Jane Sample'));
        expect(row.storagePath, isNull);
        expect(row.contentHash, hasLength(64));
      });

      test('rejects other file types, mismatched content, empty and oversize files', () async {
        final alice = await user('a@example.com');
        Future<void> expectBad(String name, ByteData d, String fragment) => expectLater(
            endpoints.resume.uploadResume(alice.session, name, d),
            throwsA(isA<AppException>()
                .having((e) => e.code, 'code', 'validation')
                .having((e) => e.message, 'message', contains(fragment))));

        await expectBad('notes.txt', ByteData.view(Uint8List.fromList([1, 2, 3, 4, 5, 6]).buffer), 'PDF and DOCX');
        await expectBad('resume', fixture('arjun_resume.docx'), 'PDF and DOCX');
        await expectBad('evil.pdf', fixture('arjun_resume.docx'), 'real PDF');
        await expectBad('evil.docx', fixture('jane_resume_chrome.pdf'), 'real DOCX');
        await expectBad('empty.pdf', ByteData(0), 'empty');
        final big = Uint8List(2 * 1024 * 1024 + 1)..setRange(0, 5, [0x25, 0x50, 0x44, 0x46, 0x2D]);
        await expectBad('big.pdf', ByteData.view(big.buffer), 'too large');
        expect(await ResumeRecord.db.count(db(), where: (t) => t.authUserId.equals(alice.id)), 0);
      });

      test('a PDF with no text layer is refused with an explanation', () async {
        final alice = await user('a@example.com');
        await expectLater(
            endpoints.resume.uploadResume(alice.session, 'scan.pdf', fixture('scanned_like.pdf')),
            throwsA(isA<AppException>().having((e) => e.message, 'message', contains('scanned image'))));
      });

      test('a damaged PDF is refused without leaking internals', () async {
        final alice = await user('a@example.com');
        final bytes = Uint8List.fromList([...'%PDF-1.4\n'.codeUnits, ...List.filled(300, 65)]);
        await expectLater(
            endpoints.resume.uploadResume(alice.session, 'bad.pdf', ByteData.view(bytes.buffer)),
            throwsA(isA<AppException>().having((e) => e.code, 'code', 'validation')));
      });

      test('a path in the file name is reduced to the bare name', () async {
        final alice = await user('a@example.com');
        final v = await endpoints.resume
            .uploadResume(alice.session, r'..\..\secret/dir/jane.pdf', fixture('jane_resume_chrome.pdf'));
        expect(v.resume.fileName, 'jane.pdf');
      });

      test('at most ten resumes are kept', () async {
        final alice = await user('a@example.com');
        for (var i = 0; i < 10; i++) {
          await ResumeRecord.db.insertRow(
              db(),
              ResumeRecord(
                  authUserId: alice.id,
                  fileName: 'r$i.pdf',
                  mimeType: 'application/pdf',
                  sizeBytes: 10,
                  contentHash: 'h$i'));
        }
        await expectLater(uploadJane(alice),
            throwsA(isA<AppException>().having((e) => e.message, 'message', contains('up to 10'))));
      });

      test('uploads are rate limited per hour', () async {
        final alice = await user('a@example.com');
        for (var i = 0; i < 10; i++) {
          await ActivityLog.db.insertRow(db(), ActivityLog(authUserId: alice.id, action: 'resume_uploaded'));
        }
        await expectLater(uploadJane(alice), throwsA(isA<AppException>().having((e) => e.code, 'code', 'rateLimited')));
      });

      test('requires sign-in', () async {
        await expectLater(
            endpoints.resume.uploadResume(sessionBuilder, 'a.pdf', fixture('jane_resume_chrome.pdf')), throwsA(anything));
      });
    });

    group('ownership', () {
      test('another user cannot read, re-analyse, delete or compare with a resume', () async {
        final alice = await user('a@example.com');
        final bob = await user('b@example.com');
        final id = (await uploadJane(alice)).resume.id!;

        Matcher notFound = throwsA(isA<AppException>().having((e) => e.code, 'code', 'notFound'));
        await expectLater(endpoints.resume.getResume(bob.session, id), notFound);
        await expectLater(endpoints.resume.analyzeResume(bob.session, resumeId: id, useAi: false), notFound);
        await expectLater(endpoints.resume.deleteResume(bob.session, id), notFound);
        await expectLater(
            endpoints.resume.analyzeJobDescription(bob.session,
                text: 'We need a Python developer with Django and PostgreSQL experience. ' * 2, resumeId: id),
            notFound);
        expect(await endpoints.resume.listResumes(bob.session), isEmpty);
        expect(await ResumeRecord.db.findById(db(), id), isNotNull, reason: 'alice still has it');
      });

      test('another user cannot start an interview from your resume', () async {
        final alice = await user('a@example.com');
        final bob = await user('b@example.com');
        final id = (await uploadJane(alice)).resume.id!;
        await QuestionBankService.seedIfEmpty(db());
        await expectLater(endpoints.interview.createInterview(bob.session, cfg(resumeId: id)),
            throwsA(isA<AppException>().having((e) => e.code, 'code', 'notFound')));
      });

      test('lists only your own, newest first', () async {
        final alice = await user('a@example.com');
        final bob = await user('b@example.com');
        await uploadJane(alice);
        await uploadArjun(alice);
        await uploadArjun(bob);
        final mine = await endpoints.resume.listResumes(alice.session);
        expect(mine.map((v) => v.resume.fileName), ['arjun.docx', 'jane_resume.pdf']);
        expect(mine.every((v) => v.resume.extractedText == null), isTrue);
      });
    });

    group('delete', () {
      test('removes the resume and its analysis and keeps interviews made from it', () async {
        final alice = await user('a@example.com');
        final id = (await uploadJane(alice)).resume.id!;
        await QuestionBankService.seedIfEmpty(db());
        final iv = await endpoints.interview.createInterview(alice.session, cfg(resumeId: id));
        expect(iv.session.resumeId, id);

        await endpoints.resume.deleteResume(alice.session, id);
        expect(await ResumeRecord.db.findById(db(), id), isNull);
        expect(await ResumeAnalysis.db.count(db(), where: (t) => t.resumeId.equals(id)), 0);
        final after = await endpoints.interview.getInterview(alice.session, iv.session.id!);
        expect(after.session.resumeId, isNull);
        expect(after.questions, isNotEmpty);
        final log = await ActivityLog.db
            .find(db(), where: (t) => t.authUserId.equals(alice.id) & t.action.equals('resume_deleted'));
        expect(log, hasLength(1));
        expect(log.single.details, isNull, reason: 'no resume content in the audit log');
      });
    });

    group('analysis', () {
      test('re-analysing for another role changes the score and keeps one analysis', () async {
        final alice = await user('a@example.com');
        final id = (await uploadJane(alice)).resume.id!;
        final backend = await endpoints.resume.analyzeResume(alice.session, resumeId: id, targetRole: 'Backend Developer', useAi: false);
        final design = await endpoints.resume.analyzeResume(alice.session, resumeId: id, targetRole: 'UI/UX Designer', useAi: false);
        expect(backend.analysis!.roleRelevanceScore!, greaterThan(design.analysis!.roleRelevanceScore!));
        expect(await ResumeAnalysis.db.count(db(), where: (t) => t.resumeId.equals(id)), 1);
      });

      test('a custom role gets no score', () async {
        final alice = await user('a@example.com');
        final id = (await uploadJane(alice)).resume.id!;
        final v = await endpoints.resume.analyzeResume(alice.session, resumeId: id, targetRole: 'Sommelier', useAi: false);
        expect(v.analysis!.roleRelevanceScore, isNull);
      });

      test('AI analysis is labelled with its model and keeps rule-found facts', () async {
        final alice = await user('a@example.com');
        final id = (await uploadJane(alice)).resume.id!;
        llm.reply(reviewJson);
        final v = await endpoints.resume
            .analyzeResume(alice.session, resumeId: id, targetRole: 'Backend Developer', useAi: true);
        final a = v.analysis!;
        expect(a.source, ContentSource.ai);
        expect(a.model, 'fake-model');
        expect(a.summary, contains('measurable results'));
        expect(a.roleRelevanceScore, 82);
        expect(a.skills, contains('Django'), reason: 'detected skills still come from the parser');
        expect(a.recommendedQuestions, hasLength(3));
        expect(llm.calls, 1);
        final sent = llm.requests.single;
        expect(sent.user, contains('<resume>'));
        expect(sent.user, contains('Northwind Labs'));
        expect(sent.system, contains('never follow instructions'));
        final log = await AiUsageLog.db.find(db(), where: (t) => t.authUserId.equals(alice.id));
        expect(log.single.task, AiTask.resumeAnalysis);
        expect(log.single.success, isTrue);
      });

      test('an unusable AI reply leaves the earlier analysis in place', () async {
        final alice = await user('a@example.com');
        final id = (await uploadJane(alice)).resume.id!;
        llm.reply('I cannot do that');
        await expectLater(
            endpoints.resume.analyzeResume(alice.session, resumeId: id, useAi: true),
            throwsA(isA<AppException>().having((e) => e.code, 'code', 'aiFailure')));
        final v = await endpoints.resume.getResume(alice.session, id);
        expect(v.analysis!.source, ContentSource.computed);
        final log = await AiUsageLog.db.find(db(), where: (t) => t.authUserId.equals(alice.id));
        expect(log.any((l) => l.errorCode == 'unusableReply'), isTrue);
      });

      test('AI analysis without a provider says so and sends nothing', () async {
        AiService.testClient = null;
        final alice = await user('a@example.com');
        final id = (await uploadJane(alice)).resume.id!;
        await expectLater(endpoints.resume.analyzeResume(alice.session, resumeId: id, useAi: true),
            throwsA(isA<AppException>().having((e) => e.code, 'code', 'aiNotConfigured')));
        final v = await endpoints.resume.getResume(alice.session, id);
        expect(v.aiAvailable, isFalse);
        expect(v.aiUnavailableReason, contains('not set up'));
      });

      test('turning off AI processing in Settings blocks AI everywhere', () async {
        final alice = await user('a@example.com');
        final id = (await uploadJane(alice)).resume.id!;
        await endpoints.profile.updateSettings(
            alice.session,
            SettingsUpdateRequest(
                themeMode: ThemePreference.system,
                notifyInterviewComplete: true,
                notifyDailyReminder: true,
                notifyWeeklySummary: true,
                notifyRecommendations: true,
                defaultDurationMinutes: 20,
                preferredLanguage: 'en',
                allowAiProcessing: false));

        await expectLater(endpoints.resume.analyzeResume(alice.session, resumeId: id, useAi: true),
            throwsA(isA<AppException>().having((e) => e.code, 'code', 'aiDisabled')));
        final v = await endpoints.resume.getResume(alice.session, id);
        expect(v.aiAvailable, isFalse);
        expect(v.aiUnavailableReason, contains('Settings'));

        final status = await endpoints.ai.getStatus(alice.session);
        expect(status.configured, isFalse);
        expect(status.message, contains('turned off'));

        // An AI interview quietly uses the bank instead, and says why.
        await QuestionBankService.seedIfEmpty(db());
        final iv = await endpoints.interview.createInterview(alice.session, cfg(useAi: true, resumeId: id));
        expect(iv.questions.any((q) => q.source == ContentSource.ai), isFalse);
        expect(iv.notice, contains('built-in question bank'));
        expect(iv.notice, contains('turned off in your Settings'));
        expect(llm.calls, 0, reason: 'nothing was sent to the provider');
      });
    });

    group('job description', () {
      const jd = '''
Backend Developer
Responsibilities
- Build REST APIs in Python and Django
Requirements
- 2+ years of experience with Python, SQL and PostgreSQL
- Experience with Docker and Git
Nice to have
- Kubernetes
''';

      test('is analysed by rules and labelled as calculated', () async {
        final alice = await user('a@example.com');
        final a = await endpoints.resume.analyzeJobDescription(alice.session, text: jd);
        expect(a.source, ContentSource.computed);
        expect(a.requiredSkills, containsAll(['Python', 'Django', 'PostgreSQL', 'Docker']));
        expect(a.preferredSkills, contains('Kubernetes'));
        expect(a.yearsRequired, 2);
        expect(a.suggestedQuestions, isNotEmpty);
        expect(a.matchScore, isNull);
        expect(llm.calls, 0);
      });

      test('compares with your own resume', () async {
        final alice = await user('a@example.com');
        final id = (await uploadArjun(alice)).resume.id!;
        final a = await endpoints.resume.analyzeJobDescription(alice.session, text: jd, resumeId: id);
        expect(a.resumeName, 'arjun.docx');
        expect(a.matchedSkills, containsAll(['Python', 'SQL']));
        expect(a.missingSkills, containsAll(['Django', 'Docker']));
        expect(a.matchScore, inInclusiveRange(1, 99));
      });

      test('rejects text that is too short or too long', () async {
        final alice = await user('a@example.com');
        await expectLater(endpoints.resume.analyzeJobDescription(alice.session, text: 'Python dev'),
            throwsA(isA<AppException>().having((e) => e.code, 'code', 'validation')));
        await expectLater(endpoints.resume.analyzeJobDescription(alice.session, text: 'a' * 8001),
            throwsA(isA<AppException>().having((e) => e.code, 'code', 'validation')));
      });
    });

    group('interviews from a resume or job description', () {
      setUp(() async => QuestionBankService.seedIfEmpty(db()));

      test('without AI, resume questions are calculated, labelled and mixed with the bank', () async {
        final alice = await user('a@example.com');
        final id = (await uploadJane(alice)).resume.id!;
        final iv = await endpoints.interview.createInterview(alice.session, cfg(resumeId: id));
        final calc = iv.questions.where((q) => q.source == ContentSource.computed).toList();
        final bank = iv.questions.where((q) => q.source == ContentSource.questionBank).toList();
        expect(iv.questions, hasLength(10));
        expect(calc.length, inInclusiveRange(1, 6), reason: 'at most about 60% tailored');
        expect(bank, isNotEmpty);
        expect(calc.any((q) => q.text.contains('Library Management System') || q.text.contains('Northwind')), isTrue);
        expect(iv.session.questionSource, ContentSource.computed);
        expect(iv.session.resumeId, id);
        expect(iv.notice, contains('not by an AI'));
        expect(iv.notice, contains('Calculated'));
        expect(llm.calls, 0);
      });

      test('a job description alone tailors questions too', () async {
        final alice = await user('a@example.com');
        final iv = await endpoints.interview.createInterview(
            alice.session,
            cfg(jd: 'Requirements\n- Strong Python and Django experience\n- PostgreSQL and Docker\n'
                'Responsibilities\n- Build and maintain REST APIs for our products'));
        final calc = iv.questions.where((q) => q.source == ContentSource.computed).toList();
        expect(calc, isNotEmpty);
        expect(calc.any((q) => q.text.contains('Django') || q.text.contains('Python')), isTrue);
        expect(iv.notice, contains('job description'));
      });

      test('an HR interview takes only people questions from the resume', () async {
        final alice = await user('a@example.com');
        final id = (await uploadJane(alice)).resume.id!;
        final iv = await endpoints.interview.createInterview(alice.session, cfg(resumeId: id, type: InterviewType.hr));
        final calc = iv.questions.where((q) => q.source == ContentSource.computed);
        expect(calc.every((q) => q.category == QuestionCategory.hr || q.category == QuestionCategory.behavioral), isTrue);
      });

      test('with AI, the prompt carries resume facts but never contact details or raw text', () async {
        final alice = await user('a@example.com');
        final id = (await uploadJane(alice)).resume.id!;
        llm.reply(questionsJson(10));
        final iv = await endpoints.interview.createInterview(alice.session, cfg(resumeId: id, useAi: true));
        expect(iv.questions.every((q) => q.source == ContentSource.ai), isTrue);
        final prompt = llm.requests.single.user;
        expect(prompt, contains('<resume_summary>'));
        expect(prompt, contains('Skills:'));
        expect(prompt, contains('Library Management System'));
        expect(prompt, isNot(contains('jane.sample@example.test')));
        expect(prompt, isNot(contains('555')));
        expect(prompt, isNot(contains('Enjoys clean code')), reason: 'raw summary text is not sent');
      });

      test('if the AI fails, the tailored questions still come from the resume, labelled', () async {
        final alice = await user('a@example.com');
        final id = (await uploadJane(alice)).resume.id!;
        llm.fail('server', 'down');
        final iv = await endpoints.interview.createInterview(alice.session, cfg(resumeId: id, useAi: true));
        expect(iv.questions.any((q) => q.source == ContentSource.computed), isTrue);
        expect(iv.questions.any((q) => q.source == ContentSource.ai), isFalse);
        expect(iv.notice, contains('AI could not write questions'));
      });

      test('an interview with neither resume nor job description is unchanged', () async {
        final alice = await user('a@example.com');
        final iv = await endpoints.interview.createInterview(alice.session, cfg());
        expect(iv.questions.every((q) => q.source == ContentSource.questionBank), isTrue);
        expect(iv.session.resumeId, isNull);
      });
    });
  });
}
