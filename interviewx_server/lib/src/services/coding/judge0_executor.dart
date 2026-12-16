import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'code_exec_config.dart';
import 'code_executor.dart';

/// Runs code through a Judge0 server (https://judge0.com). Judge0 compiles and
/// runs each program in its own isolate with CPU, wall-clock and memory limits,
/// no network and a restricted file system, so nothing user-written runs here.
///
/// Uses `POST /submissions?base64_encoded=true&wait=true`. Keep the instance's
/// network access switched off (its default).
class Judge0Executor implements CodeExecutor {
  final CodeExecConfig config;
  final http.Client _http;

  Judge0Executor(this.config, {http.Client? httpClient})
      : _http = httpClient ?? http.Client();

  @override
  String get providerLabel => config.baseUrl.host;

  @override
  Set<String> get languages => config.languageIds.keys.toSet();

  Uri get _endpoint {
    final base = config.baseUrl.toString().replaceAll(RegExp(r'/+$'), '');
    return Uri.parse('$base/submissions?base64_encoded=true&wait=true');
  }

  static String _b64(String s) => base64.encode(utf8.encode(s));

  static String _unb64(Object? v) {
    if (v is! String || v.isEmpty) return '';
    // Judge0 wraps long base64 values across lines.
    final clean = v.replaceAll(RegExp(r'\s'), '');
    try {
      return utf8.decode(base64.decode(clean), allowMalformed: true);
    } catch (_) {
      return '';
    }
  }

  @override
  Future<ExecOutcome> run({
    required String language,
    required String source,
    required String stdin,
  }) async {
    final id = config.languageIds[language];
    if (id == null) {
      throw const ExecException(
          'unsupportedLanguage', 'That language is not available on the execution service.');
    }

    final body = jsonEncode({
      'source_code': _b64(source),
      'language_id': id,
      'stdin': _b64(stdin),
      'cpu_time_limit': config.cpuSeconds,
      'memory_limit': config.memoryKb,
    });

    final http.Response res;
    try {
      res = await _http
          .post(
            _endpoint,
            headers: {
              'Content-Type': 'application/json',
              if (config.apiKey.isNotEmpty) config.authHeader: config.apiKey,
            },
            body: body,
          )
          // The service enforces the program's own limits; this only bounds
          // how long the server waits for an answer (compiling can be slow).
          .timeout(config.timeout);
    } on TimeoutException {
      throw const ExecException('timeout', 'The code execution service took too long to answer.');
    } catch (_) {
      // Do not include the underlying error: it can contain the URL.
      throw const ExecException('network', 'Could not reach the code execution service.');
    }

    final status = res.statusCode;
    if (status == 401 || status == 403) {
      throw const ExecException('auth', 'The code execution service rejected the server credentials.');
    }
    if (status == 429) {
      throw const ExecException('server', 'The code execution service is busy. Please try again shortly.');
    }
    if (status >= 500) {
      throw ExecException('server', 'The code execution service had an error (HTTP $status).');
    }
    if (status < 200 || status >= 300) {
      throw ExecException('badResponse', 'The code execution service refused the request (HTTP $status).');
    }
    return parse(utf8.decode(res.bodyBytes));
  }

  /// Turns a Judge0 submission result into an [ExecOutcome]. Public so the
  /// mapping can be tested without a server.
  static ExecOutcome parse(String bodyText) {
    final Map<String, dynamic> json;
    try {
      json = jsonDecode(bodyText) as Map<String, dynamic>;
    } catch (_) {
      throw const ExecException('badResponse', 'The code execution service sent an unreadable response.');
    }
    final statusId = ((json['status'] as Map?)?['id'] as num?)?.toInt();
    if (statusId == null || statusId <= 2) {
      // 1 = in queue, 2 = processing: the service did not wait for the result.
      throw const ExecException('badResponse',
          'The code execution service did not return a finished result.');
    }
    final seconds = double.tryParse('${json['time']}');
    final timeMs = seconds == null ? null : (seconds * 1000).round();
    final memory = (json['memory'] as num?)?.toInt();
    final stdout = _unb64(json['stdout']);
    final stderr = _unb64(json['stderr']);
    final compile = _unb64(json['compile_output']);
    final message = _unb64(json['message']);

    ExecOutcome outcome(ExecKind k) => ExecOutcome(k,
        stdout: stdout,
        stderr: stderr.isNotEmpty ? stderr : message,
        compileOutput: compile,
        timeMs: timeMs,
        memoryKb: memory);

    switch (statusId) {
      case 3:
      case 4: // wrong answer is decided by the app, not the service
        return outcome(ExecKind.ok);
      case 5:
        return outcome(ExecKind.timeLimit);
      case 6:
        return outcome(ExecKind.compileError);
      case 7: // SIGSEGV, also what a memory limit usually looks like
      case 8:
      case 9:
      case 10:
      case 11:
      case 12:
        return outcome(ExecKind.runtimeError);
      case 14:
        return outcome(ExecKind.runtimeError);
      default: // 13 internal error and anything unknown
        throw const ExecException(
            'server', 'The code execution service reported an internal error.');
    }
  }
}
