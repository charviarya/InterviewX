import 'package:serverpod/serverpod.dart' show Session;
import 'package:test/test.dart';

import 'package:interviewx_server/src/generated/protocol.dart';
import 'package:interviewx_server/src/services/coding/code_executor.dart';
import 'package:interviewx_server/src/services/coding/coding_service.dart';
import 'fake_executor.dart';
import 'test_helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

const goodCode = 'print("hello")';

void main() {
  withServerpod('Given coding practice', (sessionBuilder, endpoints) {
    initAuthServicesForTests();

    FakeExecutor? fake;
    setUp(() async {
      fake = null;
      CodingService.testExecutor = null;
      CodingService.testPerTenMinutes = null;
      await CodingService.seedIfEmpty(sessionBuilder.build());
    });
    tearDown(() {
      CodingService.testExecutor = null;
      CodingService.testPerTenMinutes = null;
    });

    Session db() => sessionBuilder.build();
    Future<TestUser> user(String email) => createTestUser(sessionBuilder, email: email);

    /// A sandbox that answers every test of [slug] correctly.
    Future<CodingChallenge> withSolver(String slug) async {
      final c = (await CodingChallenge.db.find(db(), where: (t) => t.slug.equals(slug))).single;
      fake = FakeExecutor(answers: FakeExecutor.allCorrect(c));
      CodingService.testExecutor = fake;
      return c;
    }

    Future<int> idOf(TestUser u, String slug) async {
      final all = await endpoints.coding.listChallenges(u.session);
      return all.firstWhere((v) => v.challenge.slug == slug).challenge.id!;
    }

    group('access', () {
      test('every method needs a signed-in user', () async {
        final anon = sessionBuilder;
        await expectLater(endpoints.coding.getStatus(anon), throwsA(anything));
        await expectLater(endpoints.coding.listChallenges(anon), throwsA(anything));
        await expectLater(endpoints.coding.getChallenge(anon, 1), throwsA(anything));
        await expectLater(
            endpoints.coding.runCode(anon, challengeId: 1, language: 'python', code: goodCode),
            throwsA(anything));
        await expectLater(
            endpoints.coding.submitCode(anon, challengeId: 1, language: 'python', code: goodCode),
            throwsA(anything));
        await expectLater(endpoints.coding.getSubmissions(anon, 1), throwsA(anything));
      });
    });

    group('challenges', () {
      test('the built-in challenges are listed easiest first and never include hidden tests', () async {
        final alice = await user('a@example.com');
        final all = await endpoints.coding.listChallenges(alice.session);
        expect(all.length, greaterThanOrEqualTo(10));
        final order = all.map((v) => v.challenge.difficulty.index).toList();
        expect(order, [...order]..sort(), reason: 'beginner, then intermediate, then advanced');
        for (final v in all) {
          expect(v.challenge.hiddenTests, isNull, reason: 'hidden tests stay on the server');
          expect(v.challenge.sampleTests, isNotEmpty);
          expect(v.testCount, greaterThan(v.challenge.sampleTests.length));
          expect(v.solved, isFalse);
          expect(v.attempts, 0);
        }
        final one = await endpoints.coding.getChallenge(alice.session, all.first.challenge.id!);
        expect(one.challenge.hiddenTests, isNull);
        expect(one.challenge.starterCode.keys, containsAll(['python', 'java']));
      });

      test('seeding twice does not duplicate', () async {
        final before = await CodingChallenge.db.count(db());
        expect(await CodingService.seedIfEmpty(db()), 0);
        expect(await CodingChallenge.db.count(db()), before);
      });

      test('an unknown challenge is not found', () async {
        final alice = await user('a@example.com');
        await expectLater(endpoints.coding.getChallenge(alice.session, 999999), appException('notFound'));
      });
    });

    group('without a code execution provider', () {
      test('status says so plainly', () async {
        final alice = await user('a@example.com');
        final s = await endpoints.coding.getStatus(alice.session);
        expect(s.executionAvailable, isFalse);
        expect(s.providerHost, isNull);
        expect(s.languages, isEmpty);
        expect(s.message, contains('not set up'));
      });

      test('Run is refused, never pretended', () async {
        final alice = await user('a@example.com');
        final id = await idOf(alice, 'fizz-buzz');
        await expectLater(
            endpoints.coding.runCode(alice.session, challengeId: id, language: 'python', code: goodCode),
            appException('codeExecutionUnavailable'));
      });

      test('Submit saves a practice-only attempt that is not marked as solved', () async {
        final alice = await user('a@example.com');
        final id = await idOf(alice, 'fizz-buzz');
        final r = await endpoints.coding
            .submitCode(alice.session, challengeId: id, language: 'python', code: goodCode);
        expect(r.status, SubmissionStatus.practiceOnly);
        expect(r.mode, ExecutionMode.practiceOnly);
        expect(r.passed, 0);
        expect(r.cases, isEmpty);
        expect(r.message, contains('not run'));
        final history = await endpoints.coding.getSubmissions(alice.session, id);
        expect(history.single.status, SubmissionStatus.practiceOnly);
        expect(history.single.executionMode, ExecutionMode.practiceOnly);
        expect(history.single.code, goodCode);
        final v = await endpoints.coding.getChallenge(alice.session, id);
        expect(v.solved, isFalse);
        expect(v.attempts, 1);
      });
    });

    group('with a code execution provider', () {
      test('status names the host and the languages', () async {
        final alice = await user('a@example.com');
        await withSolver('fizz-buzz');
        final s = await endpoints.coding.getStatus(alice.session);
        expect(s.executionAvailable, isTrue);
        expect(s.providerHost, 'fake-sandbox.test');
        expect(s.languages, containsAll(['python', 'java', 'cpp']));
        expect(s.message, contains('never runs on this app'));
      });

      test('Run checks only the sample tests and stores nothing', () async {
        final alice = await user('a@example.com');
        final c = await withSolver('fizz-buzz');
        final r = await endpoints.coding
            .runCode(alice.session, challengeId: c.id!, language: 'python', code: goodCode);
        expect(r.status, SubmissionStatus.accepted);
        expect(r.mode, ExecutionMode.sandbox);
        expect(r.total, c.sampleTests.length);
        expect(r.passed, r.total);
        expect(r.submissionId, isNull);
        expect(r.providerHost, 'fake-sandbox.test');
        expect(fake!.calls.length, c.sampleTests.length);
        expect(fake!.calls.every((x) => x.source == goodCode && x.language == 'python'), isTrue);
        expect(await CodingSubmission.db.count(db()), 0);
        // Sample cases show everything.
        expect(r.cases.first.input, isNotNull);
        expect(r.cases.first.expectedOutput, c.sampleTests.first.expectedOutput);
        expect(r.cases.first.actualOutput, c.sampleTests.first.expectedOutput);
      });

      test('a wrong answer on a sample shows input, expected and actual output', () async {
        final alice = await user('a@example.com');
        final c = await withSolver('reverse-string');
        fake!.handler = (_) => const ExecOutcome(ExecKind.ok, stdout: 'nope\n', timeMs: 5);
        final r = await endpoints.coding
            .runCode(alice.session, challengeId: c.id!, language: 'python', code: goodCode);
        expect(r.status, SubmissionStatus.wrongAnswer);
        expect(r.passed, 0);
        expect(r.message, contains('sample test case 1'));
        expect(r.cases.first.verdict, 'wrongAnswer');
        expect(r.cases.first.actualOutput, 'nope\n');
        expect(r.cases.first.expectedOutput, 'olleh');
      });

      test('Submit runs every test, stores the attempt and marks the challenge solved', () async {
        final alice = await user('a@example.com');
        final c = await withSolver('climbing-stairs');
        final total = c.sampleTests.length + c.hiddenTests!.length;
        final r = await endpoints.coding
            .submitCode(alice.session, challengeId: c.id!, language: 'python', code: goodCode);
        expect(r.status, SubmissionStatus.accepted);
        expect(r.passed, total);
        expect(r.total, total);
        expect(r.message, 'All $total test cases passed.');
        expect(r.runtimeMs, 12);
        expect(fake!.calls.length, total);

        final v = await endpoints.coding.getChallenge(alice.session, c.id!);
        expect(v.solved, isTrue);
        expect(v.attempts, 1);
        final history = await endpoints.coding.getSubmissions(alice.session, c.id!);
        expect(history.single.id, r.submissionId);
        expect(history.single.status, SubmissionStatus.accepted);
        expect(history.single.executionMode, ExecutionMode.sandbox);
        expect(history.single.passedCount, total);
        expect(history.single.language, 'python');
      });

      test('hidden test cases reveal only the verdict, never input or outputs', () async {
        final alice = await user('a@example.com');
        final c = await withSolver('climbing-stairs');
        // Right on the samples, wrong on everything hidden.
        final sampleInputs = c.sampleTests.map((t) => t.input).toSet();
        fake!.handler = (call) => ExecOutcome(ExecKind.ok,
            stdout: sampleInputs.contains(call.stdin) ? fake!.answers[call.stdin]! : 'wrong',
            stderr: 'secret input detail',
            timeMs: 7);
        final r = await endpoints.coding
            .submitCode(alice.session, challengeId: c.id!, language: 'python', code: goodCode);
        expect(r.status, SubmissionStatus.wrongAnswer);
        expect(r.passed, c.sampleTests.length);
        expect(r.message, contains('hidden test case'));
        final hidden = r.cases.where((x) => x.isHidden).toList();
        expect(hidden, hasLength(c.hiddenTests!.length));
        for (final h in hidden) {
          expect(h.passed, isFalse);
          expect(h.input, isNull);
          expect(h.expectedOutput, isNull);
          expect(h.actualOutput, isNull);
          expect(h.error, isNull);
          expect(h.timeMs, 7);
        }
        final stored = (await endpoints.coding.getSubmissions(alice.session, c.id!)).single;
        expect(stored.errorMessage, isNull, reason: 'no hidden-case detail is stored as an error');
        expect((await endpoints.coding.getChallenge(alice.session, c.id!)).solved, isFalse);
      });

      test('output differences that do not matter are accepted', () async {
        final alice = await user('a@example.com');
        final c = await withSolver('reverse-string');
        fake!.handler = (call) => ExecOutcome(ExecKind.ok,
            stdout: '${fake!.answers[call.stdin]!.replaceAll('\n', '  \r\n')}\r\n\r\n');
        final r = await endpoints.coding
            .runCode(alice.session, challengeId: c.id!, language: 'python', code: goodCode);
        expect(r.status, SubmissionStatus.accepted);
      });

      test('a compile error stops after the first case and shows the compiler output', () async {
        final alice = await user('a@example.com');
        final c = await withSolver('two-sum');
        fake!.handler = (_) => const ExecOutcome(ExecKind.compileError,
            compileOutput: 'Main.java:3: error: missing semicolon');
        final r = await endpoints.coding
            .submitCode(alice.session, challengeId: c.id!, language: 'java', code: 'class Main {');
        expect(r.status, SubmissionStatus.runtimeError);
        expect(r.compileOutput, contains('missing semicolon'));
        expect(r.message, contains('did not compile'));
        expect(r.passed, 0);
        expect(fake!.calls.length, 1, reason: 'the other cases would fail the same way');
        final stored = (await endpoints.coding.getSubmissions(alice.session, c.id!)).single;
        expect(stored.errorMessage, contains('missing semicolon'));
      });

      test('a runtime error and a time limit are reported separately', () async {
        final alice = await user('a@example.com');
        final c = await withSolver('fizz-buzz');
        fake!.handler = (_) => const ExecOutcome(ExecKind.runtimeError, stderr: 'ZeroDivisionError');
        var r = await endpoints.coding
            .runCode(alice.session, challengeId: c.id!, language: 'python', code: goodCode);
        expect(r.status, SubmissionStatus.runtimeError);
        expect(r.cases.first.verdict, 'runtimeError');
        expect(r.cases.first.error, 'ZeroDivisionError');
        expect(r.message, contains('crashed'));

        fake!.handler = (_) => const ExecOutcome(ExecKind.timeLimit, timeMs: 3000);
        r = await endpoints.coding
            .runCode(alice.session, challengeId: c.id!, language: 'python', code: goodCode);
        expect(r.status, SubmissionStatus.timeLimitExceeded);
        expect(r.message, contains('too long'));
      });

      test('when the provider fails nothing is stored and the message has no code in it', () async {
        final alice = await user('a@example.com');
        final c = await withSolver('fizz-buzz');
        fake!.failWith = const ExecException('network', 'Could not reach the code execution service.');
        await expectLater(
            endpoints.coding.submitCode(alice.session, challengeId: c.id!, language: 'python', code: 'SECRET_CODE_MARKER'),
            throwsA(isA<AppException>()
                .having((e) => e.code, 'code', 'codeExecutionFailed')
                .having((e) => e.message, 'message', isNot(contains('SECRET_CODE_MARKER')))));
        expect(await CodingSubmission.db.count(db()), 0);
      });

      test('each user sees only their own attempts and progress', () async {
        final alice = await user('a@example.com');
        final bob = await user('b@example.com');
        final c = await withSolver('fizz-buzz');
        await endpoints.coding
            .submitCode(alice.session, challengeId: c.id!, language: 'python', code: goodCode);
        expect(await endpoints.coding.getSubmissions(bob.session, c.id!), isEmpty);
        final bobView = await endpoints.coding.getChallenge(bob.session, c.id!);
        expect(bobView.solved, isFalse);
        expect(bobView.attempts, 0);
        expect((await endpoints.coding.getSubmissions(alice.session, c.id!)), hasLength(1));
      });

      test('history is newest first and limited to the last 20', () async {
        final alice = await user('a@example.com');
        final c = await withSolver('fizz-buzz');
        for (var i = 0; i < 22; i++) {
          await endpoints.coding.submitCode(alice.session,
              challengeId: c.id!, language: 'python', code: 'print($i)');
        }
        final history = await endpoints.coding.getSubmissions(alice.session, c.id!);
        expect(history, hasLength(20));
        expect(history.first.code, 'print(21)');
        expect(history.last.code, 'print(2)');
      });
    });

    group('validation and limits', () {
      test('rejects a language the challenge does not offer', () async {
        final alice = await user('a@example.com');
        final c = await withSolver('fizz-buzz');
        await expectLater(
            endpoints.coding.runCode(alice.session, challengeId: c.id!, language: 'brainfuck', code: goodCode),
            appException('validation'));
      });

      test('rejects a language the provider cannot run', () async {
        final alice = await user('a@example.com');
        final c = await withSolver('fizz-buzz');
        CodingService.testExecutor = FakeExecutor(supported: const {'python'});
        await expectLater(
            endpoints.coding.runCode(alice.session, challengeId: c.id!, language: 'java', code: goodCode),
            appException('validation'));
      });

      test('rejects empty, huge and null-byte code', () async {
        final alice = await user('a@example.com');
        final c = await withSolver('fizz-buzz');
        for (final bad in ['   \n', 'x' * (CodingService.maxCodeChars + 1), 'a\u0000b']) {
          await expectLater(
              endpoints.coding.runCode(alice.session, challengeId: c.id!, language: 'python', code: bad),
              appException('validation'));
        }
        expect(fake!.calls, isEmpty);
      });

      test('the language name is not case sensitive', () async {
        final alice = await user('a@example.com');
        final c = await withSolver('fizz-buzz');
        final r = await endpoints.coding
            .runCode(alice.session, challengeId: c.id!, language: ' Python ', code: goodCode);
        expect(r.status, SubmissionStatus.accepted);
        expect(fake!.calls.first.language, 'python');
      });

      test('running too often is rate limited, per user', () async {
        final alice = await user('a@example.com');
        final bob = await user('b@example.com');
        final c = await withSolver('fizz-buzz');
        CodingService.testPerTenMinutes = 2;
        await endpoints.coding.runCode(alice.session, challengeId: c.id!, language: 'python', code: goodCode);
        await endpoints.coding.submitCode(alice.session, challengeId: c.id!, language: 'python', code: goodCode);
        await expectLater(
            endpoints.coding.runCode(alice.session, challengeId: c.id!, language: 'python', code: goodCode),
            appException('rateLimited'));
        // Someone else is not affected.
        await endpoints.coding.runCode(bob.session, challengeId: c.id!, language: 'python', code: goodCode);
      });

      test('practice-only saves are not rate limited by the sandbox limit', () async {
        final alice = await user('a@example.com');
        final id = await idOf(alice, 'fizz-buzz');
        CodingService.testPerTenMinutes = 1;
        for (var i = 0; i < 3; i++) {
          await endpoints.coding
              .submitCode(alice.session, challengeId: id, language: 'python', code: 'print($i)');
        }
        expect(await endpoints.coding.getSubmissions(alice.session, id), hasLength(3));
      });
    });

    test('deleting an account removes its submissions', () async {
      final alice = await user('a@example.com');
      final c = await withSolver('fizz-buzz');
      await endpoints.coding.submitCode(alice.session, challengeId: c.id!, language: 'python', code: goodCode);
      expect(await CodingSubmission.db.count(db()), 1);
      await endpoints.profile.deleteMyAccount(alice.session, 'DELETE');
      expect(await CodingSubmission.db.count(db()), 0);
    });
  });
}
