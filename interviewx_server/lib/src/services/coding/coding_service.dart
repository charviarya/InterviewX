import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../common/activity_logger.dart';
import '../common/app_errors.dart';
import 'code_exec_config.dart';
import 'code_executor.dart';
import 'coding_seed.dart';
import 'judge0_executor.dart';
import 'output_compare.dart';

/// Coding practice. The server never runs submitted code: with an execution
/// provider configured it sends the code to that sandbox, and without one the
/// editor is practice-only and says so.
class CodingService {
  CodingService._();

  static const maxCodeChars = 20000;
  static const _maxShown = 2000;
  static const _history = 20;
  static const _parallel = 3;

  /// Tests replace the provider with a fake that never runs real code.
  static CodeExecutor? testExecutor;
  static int? testPerTenMinutes;

  static CodeExecutor? _cached;
  static String? _cachedKey;

  static ({CodeExecutor executor, int perTenMinutes})? _resolve(Session session) {
    final fake = testExecutor;
    if (fake != null) return (executor: fake, perTenMinutes: testPerTenMinutes ?? 30);
    final config = CodeExecConfig.fromServer(session);
    if (config == null) return null;
    final key = '${config.baseUrl}|${config.languageIds}|${config.cpuSeconds}|'
        '${config.memoryKb}|${config.timeout}|${config.authHeader}|${config.apiKey.hashCode}';
    if (_cached == null || _cachedKey != key) {
      _cached = Judge0Executor(config);
      _cachedKey = key;
    }
    return (executor: _cached!, perTenMinutes: config.perTenMinutes);
  }

  // ------------------------------------------------------------ status

  static CodingStatus status(Session session) {
    final r = _resolve(session);
    if (r == null) {
      return CodingStatus(
        executionAvailable: false,
        languages: const [],
        message: 'Code execution is not set up on this server, so Run and Submit are '
            'unavailable. You can write code here and save it as practice, but it is '
            'not run or checked.',
      );
    }
    final langs = CodeExecConfig.languageNames.keys
        .where(r.executor.languages.contains)
        .toList();
    return CodingStatus(
      executionAvailable: true,
      providerHost: r.executor.providerLabel,
      languages: langs,
      message: 'Your code is sent to ${r.executor.providerLabel} and run in a sandbox '
          'with time and memory limits. It never runs on this app\'s own server.',
    );
  }

  // ------------------------------------------------------------ seeding

  static Future<int> seedIfEmpty(Session session) async {
    if (await CodingChallenge.db.count(session) > 0) return 0;
    final rows = builtInCodingChallenges();
    await CodingChallenge.db.insert(session, rows);
    session.log('Seeded ${rows.length} built-in coding challenges.');
    return rows.length;
  }

  // ------------------------------------------------------------ reading

  static CodingChallenge _public(CodingChallenge c) => c.copyWith(hiddenTests: null);

  static Future<CodingChallengeView> _view(
      Session session, UuidValue userId, CodingChallenge c) async {
    final attempts = await CodingSubmission.db.count(session,
        where: (t) => t.authUserId.equals(userId) & t.challengeId.equals(c.id!));
    final solved = await CodingSubmission.db.count(session,
        where: (t) =>
            t.authUserId.equals(userId) &
            t.challengeId.equals(c.id!) &
            t.status.equals(SubmissionStatus.accepted));
    return CodingChallengeView(
      challenge: _public(c),
      testCount: c.sampleTests.length + (c.hiddenTests?.length ?? 0),
      solved: solved > 0,
      attempts: attempts,
    );
  }

  static Future<List<CodingChallengeView>> list(Session session, UuidValue userId) async {
    final rows = await CodingChallenge.db
        .find(session, where: (t) => t.isActive.equals(true), orderBy: (t) => t.id);
    rows.sort((a, b) {
      final d = a.difficulty.index.compareTo(b.difficulty.index);
      return d != 0 ? d : a.id!.compareTo(b.id!);
    });
    return [for (final c in rows) await _view(session, userId, c)];
  }

  static Future<CodingChallenge> _load(Session session, int id) async {
    final c = await CodingChallenge.db.findById(session, id);
    if (c == null || !c.isActive) throw Errors.notFound('That challenge');
    return c;
  }

  static Future<CodingChallengeView> get(Session session, UuidValue userId, int id) async =>
      _view(session, userId, await _load(session, id));

  static Future<List<CodingSubmission>> submissions(
      Session session, UuidValue userId, int challengeId) {
    return CodingSubmission.db.find(
      session,
      where: (t) => t.authUserId.equals(userId) & t.challengeId.equals(challengeId),
      orderByList: (t) => [t.createdAt.desc()],
      limit: _history,
    );
  }

  // ------------------------------------------------------------ running

  /// "Run": the sample tests only, nothing stored.
  static Future<CodingRunResult> run(Session session, UuidValue userId,
      {required int challengeId, required String language, required String code}) async {
    final resolved = _resolve(session);
    if (resolved == null) throw Errors.codeExecutionUnavailable();
    final challenge = await _load(session, challengeId);
    final lang = _validate(challenge, language, code, resolved.executor);
    await _limit(session, userId, resolved.perTenMinutes);
    await ActivityLogger.log(session,
        action: 'code_run', userId: userId, entityType: 'coding_challenge', entityId: challengeId);
    final tests = [for (final t in challenge.sampleTests) (test: t, hidden: false)];
    final eval = await _evaluate(resolved.executor, lang, code, tests);
    return _result(eval, resolved.executor.providerLabel, null);
  }

  /// "Submit": sample and hidden tests, stored in the user's history. Without
  /// an execution provider the attempt is saved as practice and not run.
  static Future<CodingRunResult> submit(Session session, UuidValue userId,
      {required int challengeId, required String language, required String code}) async {
    final resolved = _resolve(session);
    final challenge = await _load(session, challengeId);
    final lang = _validate(challenge, language, code, resolved?.executor);
    final total = challenge.sampleTests.length + (challenge.hiddenTests?.length ?? 0);

    if (resolved == null) {
      final saved = await CodingSubmission.db.insertRow(
        session,
        CodingSubmission(
          authUserId: userId,
          challengeId: challengeId,
          language: lang,
          code: code,
          status: SubmissionStatus.practiceOnly,
          executionMode: ExecutionMode.practiceOnly,
          passedCount: 0,
          totalCount: total,
          output: 'Saved as practice. Not run.',
        ),
      );
      await ActivityLogger.log(session,
          action: 'code_saved_practice',
          userId: userId,
          entityType: 'coding_challenge',
          entityId: challengeId);
      return CodingRunResult(
        status: SubmissionStatus.practiceOnly,
        mode: ExecutionMode.practiceOnly,
        passed: 0,
        total: total,
        cases: const [],
        message: 'Saved to your history as practice. Code execution is not set up on '
            'this server, so this attempt was not run or checked.',
        submissionId: saved.id,
      );
    }

    await _limit(session, userId, resolved.perTenMinutes);
    await ActivityLogger.log(session,
        action: 'code_submitted',
        userId: userId,
        entityType: 'coding_challenge',
        entityId: challengeId);
    final tests = [
      for (final t in challenge.sampleTests) (test: t, hidden: false),
      for (final t in challenge.hiddenTests ?? const <CodingTestCase>[]) (test: t, hidden: true),
    ];
    final eval = await _evaluate(resolved.executor, lang, code, tests);
    final saved = await CodingSubmission.db.insertRow(
      session,
      CodingSubmission(
        authUserId: userId,
        challengeId: challengeId,
        language: lang,
        code: code,
        status: eval.status,
        executionMode: ExecutionMode.sandbox,
        passedCount: eval.passed,
        totalCount: eval.total,
        runtimeMs: eval.runtimeMs,
        output: eval.message,
        errorMessage: eval.compileOutput ?? eval.firstError,
      ),
    );
    return _result(eval, resolved.executor.providerLabel, saved.id);
  }

  // ------------------------------------------------------------ helpers

  static String _validate(
      CodingChallenge c, String language, String code, CodeExecutor? exec) {
    final lang = language.trim().toLowerCase();
    if (!c.starterCode.containsKey(lang)) {
      throw Errors.validation('That language is not offered for this challenge.');
    }
    if (exec != null && !exec.languages.contains(lang)) {
      throw Errors.validation(
          '${CodeExecConfig.languageNames[lang] ?? lang} is not available on this server\'s code execution service.');
    }
    if (code.trim().isEmpty) throw Errors.validation('Write some code first.');
    if (code.length > maxCodeChars) {
      throw Errors.validation('Code can be at most $maxCodeChars characters.');
    }
    if (code.contains('\u0000')) throw Errors.validation('Code cannot contain null characters.');
    return lang;
  }

  static Future<void> _limit(Session session, UuidValue userId, int perTenMinutes) async {
    final since = DateTime.now().toUtc().subtract(const Duration(minutes: 10));
    final recent = await ActivityLog.db.count(
      session,
      where: (t) =>
          t.authUserId.equals(userId) &
          (t.action.equals('code_run') | t.action.equals('code_submitted')) &
          (t.createdAt > since),
    );
    if (recent >= perTenMinutes) {
      throw Errors.rateLimited(
          'You have run code $perTenMinutes times in the last 10 minutes. Please wait a little.');
    }
  }

  static String _clip(String s, [int max = _maxShown]) =>
      s.length <= max ? s : '${s.substring(0, max)}\n... (cut)';

  static CodingCaseResult _case(
      int index, bool hidden, CodingTestCase t, ExecOutcome o) {
    final String verdict;
    switch (o.kind) {
      case ExecKind.ok:
        verdict = OutputCompare.matches(t.expectedOutput, o.stdout) ? 'passed' : 'wrongAnswer';
      case ExecKind.compileError:
        verdict = 'compileError';
      case ExecKind.runtimeError:
        verdict = 'runtimeError';
      case ExecKind.timeLimit:
        verdict = 'timeLimit';
      case ExecKind.memoryLimit:
        verdict = 'memoryLimit';
    }
    return CodingCaseResult(
      index: index,
      isHidden: hidden,
      passed: verdict == 'passed',
      verdict: verdict,
      // Hidden cases reveal nothing but the verdict and the time.
      input: hidden ? null : _clip(t.input.trimRight()),
      expectedOutput: hidden ? null : _clip(t.expectedOutput),
      actualOutput: hidden ? null : _clip(o.stdout),
      error: hidden || o.stderr.isEmpty ? null : _clip(o.stderr),
      timeMs: o.timeMs,
    );
  }

  static Future<_Evaluation> _evaluate(CodeExecutor exec, String language, String code,
      List<({CodingTestCase test, bool hidden})> tests) async {
    final cases = <CodingCaseResult>[];
    String? compileOutput;

    Future<CodingCaseResult> one(int i) async {
      final t = tests[i];
      final out = await _execute(exec, language, code, t.test.input);
      if (out.kind == ExecKind.compileError && compileOutput == null) {
        compileOutput = _clip(out.compileOutput.isNotEmpty ? out.compileOutput : out.stderr);
      }
      return _case(i, t.hidden, t.test, out);
    }

    // The first case alone: a program that does not compile fails them all,
    // so there is no point sending the others.
    cases.add(await one(0));
    if (cases.first.verdict != 'compileError') {
      for (var i = 1; i < tests.length; i += _parallel) {
        final end = (i + _parallel).clamp(0, tests.length);
        cases.addAll(await Future.wait([for (var j = i; j < end; j++) one(j)]));
      }
    }
    return _Evaluation(cases, tests.length, compileOutput);
  }

  static Future<ExecOutcome> _execute(
      CodeExecutor exec, String language, String code, String input) async {
    try {
      return await exec.run(language: language, source: code, stdin: input);
    } on ExecException catch (e) {
      throw Errors.codeExecutionFailed(e.message);
    }
  }

  static CodingRunResult _result(_Evaluation e, String provider, int? submissionId) =>
      CodingRunResult(
        status: e.status,
        mode: ExecutionMode.sandbox,
        passed: e.passed,
        total: e.total,
        runtimeMs: e.runtimeMs,
        cases: e.cases,
        message: e.message,
        compileOutput: e.compileOutput,
        providerHost: provider,
        submissionId: submissionId,
      );
}

class _Evaluation {
  final List<CodingCaseResult> cases;
  final int total;
  final String? compileOutput;
  _Evaluation(this.cases, this.total, this.compileOutput);

  int get passed => cases.where((c) => c.passed).length;

  int? get runtimeMs {
    final times = cases.map((c) => c.timeMs).whereType<int>();
    return times.isEmpty ? null : times.reduce((a, b) => a > b ? a : b);
  }

  CodingCaseResult? get firstFailure {
    for (final c in cases) {
      if (!c.passed) return c;
    }
    return null;
  }

  String? get firstError => firstFailure?.isHidden == false ? firstFailure?.error : null;

  SubmissionStatus get status {
    final f = firstFailure;
    if (f == null && cases.length == total) return SubmissionStatus.accepted;
    switch (f?.verdict) {
      case 'wrongAnswer':
        return SubmissionStatus.wrongAnswer;
      case 'timeLimit':
        return SubmissionStatus.timeLimitExceeded;
      default:
        return SubmissionStatus.runtimeError;
    }
  }

  String get message {
    final f = firstFailure;
    if (f == null && cases.length == total) {
      return 'All $total test case${total == 1 ? '' : 's'} passed.';
    }
    final where = f == null
        ? ''
        : f.isHidden
            ? 'a hidden test case'
            : 'sample test case ${f.index + 1}';
    switch (f?.verdict) {
      case 'compileError':
        return 'Your code did not compile, so no test case was run.';
      case 'wrongAnswer':
        return 'Passed $passed of $total. The output was wrong on $where.';
      case 'timeLimit':
        return 'Passed $passed of $total. The code took too long on $where.';
      case 'memoryLimit':
        return 'Passed $passed of $total. The code used too much memory on $where.';
      default:
        return 'Passed $passed of $total. The code crashed on $where.';
    }
  }
}
