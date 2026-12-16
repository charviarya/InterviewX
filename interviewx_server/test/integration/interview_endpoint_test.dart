import 'package:test/test.dart';

import 'package:interviewx_server/src/generated/protocol.dart';
import 'package:interviewx_server/src/services/interview/question_bank_service.dart';
import 'test_helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

InterviewConfig cfg({
  String role = 'Backend Developer',
  InterviewType type = InterviewType.technical,
  Difficulty difficulty = Difficulty.intermediate,
  int minutes = 20,
  int count = 5,
  AnswerMode mode = AnswerMode.text,
  List<String> subjects = const [],
  String? jd,
  bool hints = false,
  bool followUps = false,
  bool readAloud = false,
  bool useAi = false,
}) =>
    InterviewConfig(
      jobRole: role,
      experienceLevel: ExperienceLevel.fresher,
      interviewType: type,
      difficulty: difficulty,
      durationMinutes: minutes,
      questionCount: count,
      answerMode: mode,
      subjects: subjects,
      jobDescription: jd,
      useAi: useAi,
      followUpsEnabled: followUps,
      hintsEnabled: hints,
      timerEnabled: true,
      readAloudEnabled: readAloud,
    );

void main() {
  withServerpod('Given the Interview endpoint', (sessionBuilder, endpoints) {
    initAuthServicesForTests();

    Future<TestUser> user(String email) async {
      final u = await createTestUser(sessionBuilder, email: email);
      return u;
    }

    Future<void> seed() async {
      await QuestionBankService.seedIfEmpty(sessionBuilder.build());
    }

    Future<InterviewView> start(TestUser u, [InterviewConfig? c]) async {
      await seed();
      return endpoints.interview.createInterview(u.session, c ?? cfg());
    }

    /// Answers every remaining question (optionally skipping the last one).
    Future<InterviewView> answerAll(TestUser u, InterviewView v,
        {bool skipLast = false}) async {
      var view = v;
      var n = view.answers.length;
      while (view.currentQuestionId != null) {
        final q = view.questions.firstWhere((q) => q.id == view.currentQuestionId);
        n++;
        final last = n == view.questions.length;
        view = (skipLast && last)
            ? await endpoints.interview.skipQuestion(u.session,
                interviewId: v.session.id!,
                questionId: q.id!,
                timeSpentSeconds: 5,
                elapsedSeconds: 5)
            : await endpoints.interview.submitAnswer(u.session,
                interviewId: v.session.id!,
                questionId: q.id!,
                text: 'My answer $n',
                inputMode: AnswerInputMode.text,
                timeSpentSeconds: 5,
                elapsedSeconds: 5);
      }
      return view;
    }

    group('authentication', () {
      test('every operation rejects anonymous callers', () async {
        await expectLater(endpoints.interview.createInterview(sessionBuilder, cfg()),
            throwsA(isA<ServerpodUnauthenticatedException>()));
        await expectLater(endpoints.interview.getInterview(sessionBuilder, 1),
            throwsA(isA<ServerpodUnauthenticatedException>()));
        await expectLater(endpoints.interview.getActiveInterview(sessionBuilder),
            throwsA(isA<ServerpodUnauthenticatedException>()));
      });
    });

    group('creating an interview', () {
      test('stores the configuration and the selected questions', () async {
        final alice = await user('a@example.com');
        final v = await start(alice, cfg(count: 5, jd: '  Build APIs  '));
        expect(v.session.status, SessionStatus.inProgress);
        expect(v.session.authUserId, alice.id);
        expect(v.session.questionSource, ContentSource.questionBank);
        expect(v.session.jobDescription, 'Build APIs');
        expect(v.session.plannedQuestionCount, 5);
        expect(v.questions.length, 5);
        expect(v.questions.map((q) => q.orderIndex), [0, 1, 2, 3, 4]);
        expect(v.questions.every((q) => q.source == ContentSource.questionBank), isTrue);
        expect(v.questions.every((q) => q.authUserId == alice.id), isTrue);
        expect(v.currentQuestionId, v.questions.first.id);
        expect(v.answers, isEmpty);
        expect(v.session.title, 'Technical interview - Backend Developer');
      });

      test('hints only reach the client when the user enabled them', () async {
        final alice = await user('a@example.com');
        final off = await start(alice, cfg(hints: false));
        expect(off.questions.every((q) => q.hint == null), isTrue);
        final on = await endpoints.interview.createInterview(alice.session, cfg(hints: true));
        expect(on.questions.every((q) => q.hint != null && q.hint!.isNotEmpty), isTrue);
      });

      test('read-aloud is stored as the user chose it', () async {
        final alice = await user('a@example.com');
        final on = await start(alice, cfg(readAloud: true));
        expect(on.session.readAloudEnabled, isTrue);
        final off = await endpoints.interview.createInterview(alice.session, cfg(readAloud: false));
        expect(off.session.readAloudEnabled, isFalse);
      });

      test('follow-ups are refused when no AI provider is set up', () async {
        final alice = await user('a@example.com');
        await seed();
        await expectLater(
            endpoints.interview.createInterview(alice.session, cfg(followUps: true)),
            appException('validation'));
      });

      test('the subject filter limits technical questions', () async {
        final alice = await user('a@example.com');
        final v = await start(alice, cfg(subjects: ['SQL'], count: 5));
        final bankIds = v.questions.map((q) => q.bankQuestionId!).toSet();
        final rows = await QuestionBank.db.find(sessionBuilder.build(),
            where: (t) => t.id.inSet(bankIds));
        expect(rows.every((r) => r.subject == 'SQL'), isTrue);
        // Only four SQL questions exist, so the user is told about the shortfall.
        expect(v.questions.length, 4);
        expect(v.session.plannedQuestionCount, 4);
        expect(v.notice, contains('Only 4 questions'));
      });

      test('an HR interview uses only HR and behavioural questions, '
          'starting with the introduction', () async {
        final alice = await user('a@example.com');
        final v = await start(alice,
            cfg(type: InterviewType.hr, difficulty: Difficulty.beginner, minutes: 30, count: 12));
        expect(v.questions.every((q) =>
            q.category == QuestionCategory.hr ||
            q.category == QuestionCategory.behavioral), isTrue);
        expect(v.questions.first.text, 'Tell me about yourself.');
      });

      test('a mixed interview blends people, technical and coding questions',
          () async {
        final alice = await user('a@example.com');
        final v = await start(alice, cfg(type: InterviewType.mixed, minutes: 30, count: 10));
        final cats = v.questions.map((q) => q.category).toSet();
        expect(cats, containsAll([QuestionCategory.technical, QuestionCategory.coding]));
        expect(cats.any((c) => c == QuestionCategory.hr || c == QuestionCategory.behavioral),
            isTrue);
        // People questions come before coding ones.
        final firstCoding = v.questions.indexWhere((q) => q.category == QuestionCategory.coding);
        final lastPeople = v.questions.lastIndexWhere((q) =>
            q.category == QuestionCategory.hr || q.category == QuestionCategory.behavioral);
        expect(lastPeople, lessThan(firstCoding));
      });

      test('a coding interview uses coding questions and algorithms only', () async {
        final alice = await user('a@example.com');
        final v = await start(alice, cfg(type: InterviewType.coding, count: 6));
        final rows = await QuestionBank.db.find(sessionBuilder.build(),
            where: (t) => t.id.inSet(v.questions.map((q) => q.bankQuestionId!).toSet()));
        expect(rows.every((r) =>
            r.category == QuestionCategory.coding ||
            r.subject == 'Data Structures and Algorithms'), isTrue);
      });

      test('a second interview avoids repeating recent questions', () async {
        final alice = await user('a@example.com');
        final first = await start(alice, cfg(count: 5));
        final second = await endpoints.interview.createInterview(alice.session, cfg(count: 5));
        final a = first.questions.map((q) => q.bankQuestionId).toSet();
        final b = second.questions.map((q) => q.bankQuestionId).toSet();
        expect(a.intersection(b), isEmpty);
      });

      test('the question bank seeds once and is then left alone', () async {
        final s = sessionBuilder.build();
        expect(await QuestionBankService.seedIfEmpty(s), greaterThan(50));
        expect(await QuestionBankService.seedIfEmpty(s), 0);
      });
    });

    group('configuration validation', () {
      Future<void> rejects(InterviewConfig c, String fragment) async {
        final alice = await user('v${DateTime.now().microsecondsSinceEpoch}@example.com');
        await seed();
        await expectLater(
          endpoints.interview.createInterview(alice.session, c),
          throwsA(isA<AppException>()
              .having((e) => e.code, 'code', 'validation')
              .having((e) => e.message, 'message', contains(fragment))),
        );
      }

      test('requires a job role', () => rejects(cfg(role: '   '), 'Job role'));
      test('rejects a duration that is not offered', () => rejects(cfg(minutes: 15), 'duration'));
      test('rejects zero questions', () => rejects(cfg(count: 0), 'between 1 and'));
      test('rejects too many questions', () => rejects(cfg(count: 31, minutes: 45), 'between 1 and'));
      test('rejects more questions than the time allows',
          () => rejects(cfg(count: 20, minutes: 10), 'too many for 10 minutes'));
      test('rejects an unknown subject',
          () => rejects(cfg(subjects: ['Astrology']), 'Unknown subject'));
      test('rejects an over-long job description',
          () => rejects(cfg(jd: 'x' * 8001), 'Job description'));

      test('limits how many interviews can be left unfinished', () async {
        final alice = await user('a@example.com');
        await seed();
        for (var i = 0; i < 5; i++) {
          await endpoints.interview.createInterview(alice.session, cfg(count: 1));
        }
        await expectLater(
          endpoints.interview.createInterview(alice.session, cfg(count: 1)),
          appException('validation'),
        );
      });
    });

    group('answering', () {
      test('answers progress the interview and the last one completes it', () async {
        final alice = await user('a@example.com');
        final v = await start(alice, cfg(count: 3));
        final q1 = v.questions[0];
        final after1 = await endpoints.interview.submitAnswer(alice.session,
            interviewId: v.session.id!,
            questionId: q1.id!,
            text: '  Pointers hold addresses.  ',
            inputMode: AnswerInputMode.text,
            timeSpentSeconds: 12,
            elapsedSeconds: 12);
        expect(after1.answers.single.text, 'Pointers hold addresses.');
        expect(after1.answers.single.skipped, isFalse);
        expect(after1.currentQuestionId, v.questions[1].id);
        expect(after1.session.status, SessionStatus.inProgress);

        final done = await answerAll(alice, after1);
        expect(done.session.status, SessionStatus.completed);
        expect(done.session.completedAt, isNotNull);
        expect(done.currentQuestionId, isNull);
        expect(done.answers.length, 3);
      });

      test('skipping records a skipped answer and still moves on', () async {
        final alice = await user('a@example.com');
        final v = await start(alice, cfg(count: 2));
        final skipped = await endpoints.interview.skipQuestion(alice.session,
            interviewId: v.session.id!,
            questionId: v.questions[0].id!,
            timeSpentSeconds: 3,
            elapsedSeconds: 3);
        expect(skipped.answers.single.skipped, isTrue);
        expect(skipped.answers.single.text, '');
        expect(skipped.currentQuestionId, v.questions[1].id);
      });

      test('an empty or over-long answer is rejected', () async {
        final alice = await user('a@example.com');
        final v = await start(alice, cfg(count: 2));
        Future<InterviewView> send(String text) => endpoints.interview.submitAnswer(
            alice.session,
            interviewId: v.session.id!,
            questionId: v.questions[0].id!,
            text: text,
            inputMode: AnswerInputMode.text,
            timeSpentSeconds: 1,
            elapsedSeconds: 1);
        await expectLater(send('   '), appException('validation'));
        await expectLater(send('x' * 10001), appException('validation'));
      });

      test('voice and both answer modes are accepted and stored', () async {
        final alice = await user('a@example.com');
        final voice = await start(alice, cfg(mode: AnswerMode.voice));
        expect(voice.session.answerMode, AnswerMode.voice);
        final both = await endpoints.interview.createInterview(alice.session, cfg(mode: AnswerMode.both));
        expect(both.session.answerMode, AnswerMode.both);
      });

      test('a voice answer is stored as voice, a typed one as text, in a voice interview', () async {
        final alice = await user('a@example.com');
        final v = await start(alice, cfg(count: 3, mode: AnswerMode.both));
        Future<InterviewView> send(int i, AnswerInputMode mode) => endpoints.interview.submitAnswer(
            alice.session,
            interviewId: v.session.id!,
            questionId: v.questions[i].id!,
            text: 'answer $i',
            inputMode: mode,
            timeSpentSeconds: 2,
            elapsedSeconds: 3);
        await send(0, AnswerInputMode.voice);
        await send(1, AnswerInputMode.text);
        final rows = await InterviewAnswer.db.find(sessionBuilder.build(),
            where: (t) => t.interviewId.equals(v.session.id!));
        rows.sort((a, b) => a.questionId.compareTo(b.questionId));
        expect(rows.map((r) => r.inputMode), [AnswerInputMode.voice, AnswerInputMode.text]);
      });

      test('no audio is ever part of an answer: only text is stored', () async {
        final alice = await user('a@example.com');
        final v = await start(alice, cfg(count: 2, mode: AnswerMode.voice));
        await endpoints.interview.submitAnswer(alice.session,
            interviewId: v.session.id!,
            questionId: v.questions[0].id!,
            text: 'spoken words, transcribed in the browser',
            inputMode: AnswerInputMode.voice,
            timeSpentSeconds: 2,
            elapsedSeconds: 3);
        final cols = await sessionBuilder.build().db.unsafeQuery(
            "select column_name from information_schema.columns where table_name = 'interview_answer'");
        final names = cols.map((r) => r.first.toString()).toList();
        expect(names.where((n) => n.toLowerCase().contains('audio') || n.toLowerCase().contains('recording')), isEmpty);
      });

      test('voice input is refused on a text-only interview', () async {
        final alice = await user('a@example.com');
        final v = await start(alice, cfg(count: 2));
        await expectLater(
          endpoints.interview.submitAnswer(alice.session,
              interviewId: v.session.id!,
              questionId: v.questions[0].id!,
              text: 'spoken',
              inputMode: AnswerInputMode.voice,
              timeSpentSeconds: 1,
              elapsedSeconds: 1),
          appException('validation'),
        );
      });

      test('re-sending an answer is safe and keeps the first one', () async {
        final alice = await user('a@example.com');
        final v = await start(alice, cfg(count: 3));
        Future<InterviewView> send(String text) => endpoints.interview.submitAnswer(
            alice.session,
            interviewId: v.session.id!,
            questionId: v.questions[0].id!,
            text: text,
            inputMode: AnswerInputMode.text,
            timeSpentSeconds: 1,
            elapsedSeconds: 1);
        await send('first');
        final again = await send('second try');
        expect(again.answers.length, 1);
        expect(again.answers.single.text, 'first');
      });

      test('a question from another interview is not found', () async {
        final alice = await user('a@example.com');
        final one = await start(alice, cfg(count: 2));
        final two = await endpoints.interview.createInterview(alice.session, cfg(count: 2));
        await expectLater(
          endpoints.interview.submitAnswer(alice.session,
              interviewId: one.session.id!,
              questionId: two.questions[0].id!,
              text: 'wrong place',
              inputMode: AnswerInputMode.text,
              timeSpentSeconds: 1,
              elapsedSeconds: 1),
          appException('notFound'),
        );
      });
    });

    group('ownership', () {
      test("another user cannot read or change someone's interview", () async {
        final alice = await user('a@example.com');
        final bob = await user('b@example.com');
        final v = await start(alice, cfg(count: 3));
        final id = v.session.id!;

        await expectLater(endpoints.interview.getInterview(bob.session, id), appException('notFound'));
        await expectLater(
            endpoints.interview.submitAnswer(bob.session,
                interviewId: id,
                questionId: v.questions[0].id!,
                text: 'hijack',
                inputMode: AnswerInputMode.text,
                timeSpentSeconds: 1,
                elapsedSeconds: 1),
            appException('notFound'));
        await expectLater(
            endpoints.interview.skipQuestion(bob.session,
                interviewId: id,
                questionId: v.questions[0].id!,
                timeSpentSeconds: 1,
                elapsedSeconds: 1),
            appException('notFound'));
        await expectLater(endpoints.interview.pauseInterview(bob.session, id, 1), appException('notFound'));
        await expectLater(endpoints.interview.resumeInterview(bob.session, id), appException('notFound'));
        await expectLater(endpoints.interview.saveProgress(bob.session, id, 1), appException('notFound'));
        await expectLater(endpoints.interview.endInterview(bob.session, id, 1), appException('notFound'));

        // Nothing changed for the owner.
        final still = await endpoints.interview.getInterview(alice.session, id);
        expect(still.session.status, SessionStatus.inProgress);
        expect(still.answers, isEmpty);
        // And Bob has no unfinished interview of his own.
        expect(await endpoints.interview.getActiveInterview(bob.session), isNull);
      });
    });

    group('pausing, resuming and ending', () {
      test('a paused interview does not accept answers until resumed', () async {
        final alice = await user('a@example.com');
        final v = await start(alice, cfg(count: 3));
        final paused = await endpoints.interview.pauseInterview(alice.session, v.session.id!, 4);
        expect(paused.session.status, SessionStatus.paused);
        // Pausing twice is harmless.
        expect((await endpoints.interview.pauseInterview(alice.session, v.session.id!, 4)).session.status,
            SessionStatus.paused);

        await expectLater(
          endpoints.interview.submitAnswer(alice.session,
              interviewId: v.session.id!,
              questionId: v.questions[0].id!,
              text: 'too early',
              inputMode: AnswerInputMode.text,
              timeSpentSeconds: 1,
              elapsedSeconds: 4),
          appException('conflict'),
        );
        final resumed = await endpoints.interview.resumeInterview(alice.session, v.session.id!);
        expect(resumed.session.status, SessionStatus.inProgress);
        final ok = await endpoints.interview.submitAnswer(alice.session,
            interviewId: v.session.id!,
            questionId: v.questions[0].id!,
            text: 'now fine',
            inputMode: AnswerInputMode.text,
            timeSpentSeconds: 1,
            elapsedSeconds: 5);
        expect(ok.answers.length, 1);
      });

      test('ending early keeps the answers and closes the interview', () async {
        final alice = await user('a@example.com');
        final v = await start(alice, cfg(count: 3));
        await endpoints.interview.submitAnswer(alice.session,
            interviewId: v.session.id!,
            questionId: v.questions[0].id!,
            text: 'one answer',
            inputMode: AnswerInputMode.text,
            timeSpentSeconds: 2,
            elapsedSeconds: 2);
        final ended = await endpoints.interview.endInterview(alice.session, v.session.id!, 3);
        expect(ended.session.status, SessionStatus.abandoned);
        expect(ended.session.completedAt, isNotNull);
        expect(ended.answers.length, 1);
        expect(ended.currentQuestionId, isNull);
        // Ending twice is harmless, and nothing more can be answered.
        expect((await endpoints.interview.endInterview(alice.session, v.session.id!, 3)).session.status,
            SessionStatus.abandoned);
        await expectLater(
          endpoints.interview.skipQuestion(alice.session,
              interviewId: v.session.id!,
              questionId: v.questions[1].id!,
              timeSpentSeconds: 1,
              elapsedSeconds: 3),
          appException('conflict'),
        );
        await expectLater(endpoints.interview.pauseInterview(alice.session, v.session.id!, 3),
            appException('conflict'));
      });

      test('the active interview is found for recovery until it is finished', () async {
        final alice = await user('a@example.com');
        expect(await endpoints.interview.getActiveInterview(alice.session), isNull);
        final v = await start(alice, cfg(count: 2));
        final active = await endpoints.interview.getActiveInterview(alice.session);
        expect(active?.session.id, v.session.id);
        await answerAll(alice, v);
        expect(await endpoints.interview.getActiveInterview(alice.session), isNull);
      });
    });

    group('time tracking', () {
      test('elapsed time cannot run faster than the server clock', () async {
        final alice = await user('a@example.com');
        final v = await start(alice, cfg(count: 2));
        final saved = await endpoints.interview.saveProgress(alice.session, v.session.id!, 100000);
        expect(saved.session.elapsedSeconds, lessThanOrEqualTo(10));
      });

      test('elapsed time never goes backwards', () async {
        final alice = await user('a@example.com');
        final v = await start(alice, cfg(count: 2));
        final first = await endpoints.interview.saveProgress(alice.session, v.session.id!, 4);
        expect(first.session.elapsedSeconds, 4);
        final lower = await endpoints.interview.saveProgress(alice.session, v.session.id!, 1);
        expect(lower.session.elapsedSeconds, 4);
      });
    });

    group('dashboard integration', () {
      test('a finished interview appears in the dashboard figures', () async {
        final alice = await user('a@example.com');
        final v = await start(alice, cfg(count: 3));
        await answerAll(alice, v, skipLast: true);
        final d = await endpoints.dashboard.getDashboard(alice.session);
        expect(d.stats.totalInterviews, 1);
        expect(d.stats.completedInterviews, 1);
        expect(d.stats.questionsAnswered, 2); // the skipped one is not counted
        expect(d.recentInterviews.single.id, v.session.id);
        expect(d.recentActivity.map((a) => a.description), contains('Completed an interview'));
      });
    });
  });
}
