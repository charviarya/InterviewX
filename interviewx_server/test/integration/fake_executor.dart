import 'package:interviewx_server/src/generated/protocol.dart';
import 'package:interviewx_server/src/services/coding/code_executor.dart';

typedef ExecCall = ({String language, String source, String stdin});

/// A stand-in for a code execution provider. It NEVER runs any code: it looks
/// the program input up in a table of prepared answers (or calls a handler),
/// so tests can check how the app reacts to correct answers, wrong answers,
/// compile errors, timeouts and provider failures. Every call is recorded.
class FakeExecutor implements CodeExecutor {
  /// Input text to the output the "program" prints for it.
  final Map<String, String> answers;
  final Set<String> supported;
  ExecOutcome Function(ExecCall call)? handler;
  Object? failWith;
  final List<ExecCall> calls = [];

  FakeExecutor({
    this.answers = const {},
    this.supported = const {'python', 'javascript', 'java', 'cpp', 'c'},
    this.handler,
  });

  /// Answers every test of [c] correctly (the server-side object still has
  /// its hidden tests).
  static Map<String, String> allCorrect(CodingChallenge c) => {
        for (final t in [...c.sampleTests, ...?c.hiddenTests]) t.input: t.expectedOutput,
      };

  @override
  String get providerLabel => 'fake-sandbox.test';

  @override
  Set<String> get languages => supported;

  @override
  Future<ExecOutcome> run({
    required String language,
    required String source,
    required String stdin,
  }) async {
    final call = (language: language, source: source, stdin: stdin);
    calls.add(call);
    final f = failWith;
    if (f != null) throw f;
    final h = handler;
    if (h != null) return h(call);
    return ExecOutcome(ExecKind.ok, stdout: answers[stdin] ?? '', timeMs: 12, memoryKb: 3000);
  }
}
