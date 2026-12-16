// A STAND-IN for a Judge0 code execution service, for trying the coding pages
// without a real sandbox. IT NEVER RUNS ANY CODE and is not a sandbox.
//
// It speaks just enough of the Judge0 protocol (POST /submissions?base64_encoded=true&wait=true)
// for the server's client to work, and answers from the built-in tests'
// expected outputs. What it answers is steered by a marker in the submitted
// source (put it in a comment):
//
//   FAKE_PASS <slug>          every test passes   (slug e.g. fizz-buzz)
//   FAKE_PASS_SAMPLES <slug>  sample tests pass, hidden tests answer wrongly
//   FAKE_WRONG                prints the wrong answer
//   FAKE_COMPILE              compile error
//   FAKE_CRASH                runtime error
//   FAKE_SLOW                 time limit exceeded
//   (no marker)               prints nothing, so tests fail
//
// Usage (from interviewx_server):
//   dart run tool/fake_judge0.dart 2358
// then start the server with INTERVIEWX_CODE_EXEC_URL=http://127.0.0.1:2358
import 'dart:convert';
import 'dart:io';

import 'package:interviewx_server/src/generated/protocol.dart';
import 'package:interviewx_server/src/services/coding/coding_seed.dart';

String _b64(String s) => base64.encode(utf8.encode(s));
String _text(Object? v) => utf8.decode(base64.decode(((v as String?) ?? '').replaceAll(RegExp(r'\s'), '')));

Future<void> main(List<String> args) async {
  final port = args.isNotEmpty ? int.parse(args.first) : 2358;
  final challenges = {for (final c in builtInCodingChallenges()) c.slug: c};
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
  stdout.writeln('fake Judge0 (NOT a real sandbox, never runs code) on http://127.0.0.1:$port');
  var count = 0;

  await for (final req in server) {
    count++;
    if (req.method != 'POST' || req.uri.path != '/submissions') {
      req.response
        ..statusCode = 404
        ..write('not found');
      await req.response.close();
      continue;
    }
    final body = jsonDecode(await utf8.decoder.bind(req).join()) as Map<String, dynamic>;
    final source = _text(body['source_code']);
    final stdin = _text(body['stdin']);
    stdout.writeln('#$count language_id=${body['language_id']} cpu=${body['cpu_time_limit']} '
        'mem=${body['memory_limit']} source_chars=${source.length} stdin=${stdin.length > 20 ? '${stdin.substring(0, 20)}...' : stdin.replaceAll('\n', '\\n')}');

    Map<String, dynamic> reply(int status, String description,
            {String out = '', String err = '', String compile = ''}) =>
        {
          'status': {'id': status, 'description': description},
          'stdout': out.isEmpty ? null : _b64(out),
          'stderr': err.isEmpty ? null : _b64(err),
          'compile_output': compile.isEmpty ? null : _b64(compile),
          'message': null,
          'time': '0.0${status == 3 ? 12 : 5}',
          'memory': 3100,
        };

    String? expected(String slug, {required bool samplesOnly}) {
      final c = challenges[slug];
      if (c == null) return null;
      for (final t in c.sampleTests) {
        if (t.input == stdin) return t.expectedOutput;
      }
      if (samplesOnly) return 'wrong (hidden test)';
      for (final t in c.hiddenTests ?? const <CodingTestCase>[]) {
        if (t.input == stdin) return t.expectedOutput;
      }
      return null;
    }

    Map<String, dynamic> result;
    final pass = RegExp(r'FAKE_PASS(_SAMPLES)?\s+([a-z0-9-]+)').firstMatch(source);
    if (source.contains('FAKE_COMPILE')) {
      result = reply(6, 'Compilation Error', compile: 'Main: error: stand-in compile error (FAKE_COMPILE)');
    } else if (source.contains('FAKE_CRASH')) {
      result = reply(11, 'Runtime Error (NZEC)', err: 'Traceback (most recent call last):\n  stand-in crash (FAKE_CRASH)');
    } else if (source.contains('FAKE_SLOW')) {
      result = reply(5, 'Time Limit Exceeded');
    } else if (source.contains('FAKE_WRONG')) {
      result = reply(3, 'Accepted', out: 'wrong answer\n');
    } else if (pass != null) {
      final out = expected(pass.group(2)!, samplesOnly: pass.group(1) != null);
      result = reply(3, 'Accepted', out: out == null ? 'no expected output known\n' : '$out\n');
    } else {
      result = reply(3, 'Accepted');
    }
    req.response
      ..headers.contentType = ContentType.json
      ..headers.set('X-Fake-Judge', 'stand-in, never runs code')
      ..write(jsonEncode(result));
    await req.response.close();
  }
}
