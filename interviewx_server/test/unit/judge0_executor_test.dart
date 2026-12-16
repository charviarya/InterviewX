import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';

import 'package:interviewx_server/src/services/coding/code_exec_config.dart';
import 'package:interviewx_server/src/services/coding/code_executor.dart';
import 'package:interviewx_server/src/services/coding/judge0_executor.dart';

String b64(String s) => base64.encode(utf8.encode(s));

/// Judge0 wraps long base64 values across lines; mimic that.
String wrapped(String s) {
  final e = b64(s);
  return [for (var i = 0; i < e.length; i += 20) e.substring(i, (i + 20).clamp(0, e.length))]
      .join('\n');
}

String result(int status, {String? stdout, String? stderr, String? compile, String? message, String? time = '0.012', int? memory = 3200}) =>
    jsonEncode({
      'status': {'id': status, 'description': 'x'},
      'stdout': stdout == null ? null : wrapped(stdout),
      'stderr': stderr == null ? null : wrapped(stderr),
      'compile_output': compile == null ? null : wrapped(compile),
      'message': message == null ? null : b64(message),
      'time': time,
      'memory': memory,
    });

CodeExecConfig config({String apiKey = '', String authHeader = 'X-Auth-Token'}) => CodeExecConfig(
      baseUrl: Uri.parse('https://judge.example.com/'),
      apiKey: apiKey,
      authHeader: authHeader,
      languageIds: const {'python': 71, 'java': 62},
      cpuSeconds: 2,
      memoryKb: 65536,
      timeout: const Duration(seconds: 5),
    );

void main() {
  group('Judge0Executor.parse', () {
    test('accepted: decodes line-wrapped base64 output, time and memory', () {
      final o = Judge0Executor.parse(result(3, stdout: 'a long answer that wraps across several base64 lines\n'));
      expect(o.kind, ExecKind.ok);
      expect(o.stdout, 'a long answer that wraps across several base64 lines\n');
      expect(o.timeMs, 12);
      expect(o.memoryKb, 3200);
    });

    test('status 4 is treated as a normal finish (the app compares the output)', () {
      expect(Judge0Executor.parse(result(4, stdout: 'x')).kind, ExecKind.ok);
    });

    test('time limit, compile error and runtime errors map to their kinds', () {
      expect(Judge0Executor.parse(result(5)).kind, ExecKind.timeLimit);
      final c = Judge0Executor.parse(result(6, compile: 'Main.java:1: error: oops'));
      expect(c.kind, ExecKind.compileError);
      expect(c.compileOutput, 'Main.java:1: error: oops');
      for (final id in [7, 8, 9, 10, 11, 12, 14]) {
        expect(Judge0Executor.parse(result(id, stderr: 'boom')).kind, ExecKind.runtimeError, reason: '$id');
      }
      expect(Judge0Executor.parse(result(11, stderr: 'Traceback')).stderr, 'Traceback');
    });

    test('a message is used as the error text when there is no stderr', () {
      expect(Judge0Executor.parse(result(11, message: 'Exited with error status 1')).stderr,
          'Exited with error status 1');
    });

    test('missing time and null fields are fine', () {
      final o = Judge0Executor.parse(result(3, time: null, memory: null));
      expect(o.timeMs, isNull);
      expect(o.memoryKb, isNull);
      expect(o.stdout, '');
    });

    test('an internal error, an unfinished result and junk are provider failures', () {
      for (final body in [result(13), result(2), result(1), '{}', 'not json', '[]']) {
        expect(() => Judge0Executor.parse(body), throwsA(isA<ExecException>()), reason: body);
      }
    });

    test('broken base64 does not crash', () {
      final o = Judge0Executor.parse(jsonEncode({
        'status': {'id': 3},
        'stdout': '!!!not base64!!!',
      }));
      expect(o.stdout, '');
    });
  });

  group('Judge0Executor.run', () {
    test('sends base64 code and input, the language id and the limits, and waits for the result', () async {
      late http.Request seen;
      final client = MockClient((req) async {
        seen = req;
        return http.Response(result(3, stdout: 'hi'), 200);
      });
      final ex = Judge0Executor(config(), httpClient: client);
      final out = await ex.run(language: 'python', source: 'print("hi")', stdin: '5\n');
      expect(out.stdout, 'hi');

      expect(seen.method, 'POST');
      expect(seen.url.host, 'judge.example.com');
      expect(seen.url.path, '/submissions');
      expect(seen.url.queryParameters, {'base64_encoded': 'true', 'wait': 'true'});
      final body = jsonDecode(seen.body) as Map<String, dynamic>;
      expect(utf8.decode(base64.decode(body['source_code'] as String)), 'print("hi")');
      expect(utf8.decode(base64.decode(body['stdin'] as String)), '5\n');
      expect(body['language_id'], 71);
      expect(body['cpu_time_limit'], 2);
      expect(body['memory_limit'], 65536);
      expect(seen.headers.keys.map((k) => k.toLowerCase()), isNot(contains('x-auth-token')),
          reason: 'no token is sent when none is configured');
    });

    test('sends the token in the configured header', () async {
      late http.Request seen;
      final client = MockClient((req) async {
        seen = req;
        return http.Response(result(3, stdout: ''), 200);
      });
      await Judge0Executor(config(apiKey: 's3cret', authHeader: 'X-Custom'), httpClient: client)
          .run(language: 'java', source: 'x', stdin: '');
      expect(seen.headers['X-Custom'], 's3cret');
    });

    test('knows its host and languages', () {
      final ex = Judge0Executor(config());
      expect(ex.providerLabel, 'judge.example.com');
      expect(ex.languages, {'python', 'java'});
    });

    test('a language it has no id for is refused before any request', () async {
      var calls = 0;
      final ex = Judge0Executor(config(), httpClient: MockClient((_) async {
        calls++;
        return http.Response('', 200);
      }));
      await expectLater(ex.run(language: 'cpp', source: 'x', stdin: ''),
          throwsA(isA<ExecException>().having((e) => e.code, 'code', 'unsupportedLanguage')));
      expect(calls, 0);
    });

    Future<ExecException> failure(http.Client client) async {
      try {
        await Judge0Executor(config(apiKey: 'tok'), httpClient: client)
            .run(language: 'python', source: 'SECRET_SOURCE', stdin: '');
      } on ExecException catch (e) {
        return e;
      }
      fail('expected an ExecException');
    }

    test('HTTP errors become clear codes', () async {
      expect((await failure(MockClient((_) async => http.Response('', 401)))).code, 'auth');
      expect((await failure(MockClient((_) async => http.Response('', 403)))).code, 'auth');
      expect((await failure(MockClient((_) async => http.Response('', 429)))).code, 'server');
      expect((await failure(MockClient((_) async => http.Response('', 503)))).code, 'server');
      expect((await failure(MockClient((_) async => http.Response('', 422)))).code, 'badResponse');
    });

    test('a network failure and a timeout never leak the code, the URL or the token', () async {
      final net = await failure(MockClient((_) async => throw http.ClientException('connect to https://judge.example.com failed')));
      expect(net.code, 'network');
      final slow = await failure(MockClient((_) async => throw TimeoutException('slow')));
      expect(slow.code, 'timeout');
      for (final e in [net, slow]) {
        expect(e.message, isNot(contains('SECRET_SOURCE')));
        expect(e.message, isNot(contains('judge.example.com')));
        expect(e.message, isNot(contains('tok')));
      }
    });

    test('an unreadable success body is a provider failure', () async {
      expect((await failure(MockClient((_) async => http.Response('<html>', 200)))).code, 'badResponse');
    });
  });
}
