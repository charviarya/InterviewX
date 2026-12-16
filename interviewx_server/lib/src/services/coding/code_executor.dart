/// How one run of a program ended, in terms the rest of the app can act on.
enum ExecKind { ok, compileError, runtimeError, timeLimit, memoryLimit }

class ExecOutcome {
  final ExecKind kind;
  final String stdout;
  final String stderr;
  final String compileOutput;
  final int? timeMs;
  final int? memoryKb;

  const ExecOutcome(
    this.kind, {
    this.stdout = '',
    this.stderr = '',
    this.compileOutput = '',
    this.timeMs,
    this.memoryKb,
  });
}

/// The execution service could not be used (as opposed to the user's program
/// failing). The message never contains source code, the URL or a token.
/// [code]: network, timeout, auth, server, badResponse, unsupportedLanguage.
class ExecException implements Exception {
  final String code;
  final String message;
  const ExecException(this.code, this.message);

  @override
  String toString() => 'ExecException($code): $message';
}

/// Runs one program against one input inside an isolated sandbox that is NOT
/// the Serverpod process. Implementations must enforce time and memory limits
/// and keep the program away from the network and the file system.
abstract class CodeExecutor {
  /// Host name shown to users ("your code is sent to ...").
  String get providerLabel;

  /// App language keys this executor can run.
  Set<String> get languages;

  Future<ExecOutcome> run({
    required String language,
    required String source,
    required String stdin,
  });
}
