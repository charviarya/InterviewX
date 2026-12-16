import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../common/secrets.dart';

/// Where submitted code is sent to be run. The Serverpod server never runs
/// user code itself: it only talks to a separate sandbox service that has its
/// own isolation (Judge0, self-hosted or hosted).
///
/// Read from environment variables and one secret only. Nothing here is ever
/// sent to the Flutter app except the provider's host name.
class CodeExecConfig {
  final Uri baseUrl;
  final String apiKey;
  final String authHeader;

  /// App language key (python, javascript, ...) to the provider's language id.
  final Map<String, int> languageIds;

  /// CPU time per test case, in seconds.
  final double cpuSeconds;

  /// Memory per test case, in kilobytes.
  final int memoryKb;

  /// Longest the server waits for the provider to answer one test case.
  final Duration timeout;

  /// Runs plus submissions one user may start in ten minutes.
  final int perTenMinutes;

  const CodeExecConfig({
    required this.baseUrl,
    this.apiKey = '',
    this.authHeader = 'X-Auth-Token',
    required this.languageIds,
    this.cpuSeconds = 3,
    this.memoryKb = 128 * 1024,
    this.timeout = const Duration(seconds: 20),
    this.perTenMinutes = 30,
  });

  /// Judge0 CE 1.13 language ids. Other versions or hosted services number
  /// their languages differently, so they can be overridden.
  static const defaultLanguageIds = <String, int>{
    'python': 71,
    'javascript': 63,
    'java': 62,
    'cpp': 54,
    'c': 50,
  };

  static const languageNames = <String, String>{
    'python': 'Python 3',
    'javascript': 'JavaScript (Node.js)',
    'java': 'Java',
    'cpp': 'C++',
    'c': 'C',
  };

  /// Returns null when no execution provider is configured (practice-only
  /// mode). `INTERVIEWX_CODE_EXEC_URL` switches execution on; the optional
  /// token is the server password `codeExecApiKey`.
  static CodeExecConfig? fromServer(Session session, {Map<String, String>? env}) {
    final e = env ?? Platform.environment;
    final raw = e['INTERVIEWX_CODE_EXEC_URL']?.trim() ?? '';
    if (raw.isEmpty) return null;
    final uri = parseBaseUrl(raw);
    if (uri == null) {
      session.log(
          'INTERVIEWX_CODE_EXEC_URL is not a usable URL (use https, or http for localhost); code execution stays off.',
          level: LogLevel.warning);
      return null;
    }
    return CodeExecConfig(
      baseUrl: uri,
      apiKey: secret(session, 'codeExecApiKey'),
      authHeader: _nonEmpty(e['INTERVIEWX_CODE_EXEC_AUTH_HEADER']) ?? 'X-Auth-Token',
      languageIds: parseLanguages(e['INTERVIEWX_CODE_EXEC_LANGUAGES']),
      cpuSeconds: _num(e['INTERVIEWX_CODE_EXEC_CPU_SECONDS'], 3, 1, 15),
      memoryKb: _int(e['INTERVIEWX_CODE_EXEC_MEMORY_MB'], 128, 32, 1024) * 1024,
      timeout: Duration(seconds: _int(e['INTERVIEWX_CODE_EXEC_TIMEOUT_SECONDS'], 20, 5, 120)),
      perTenMinutes: _int(e['INTERVIEWX_CODE_EXEC_RATE_PER_10_MIN'], 30, 1, 1000),
    );
  }

  /// HTTPS only for remote providers, so source code and the token are never
  /// sent in clear text. Plain HTTP is allowed for a service on this machine.
  static Uri? parseBaseUrl(String text) {
    final uri = Uri.tryParse(text);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) return null;
    final local = uri.host == 'localhost' ||
        uri.host == '127.0.0.1' ||
        uri.host == '::1' ||
        uri.host.endsWith('.localhost');
    if (uri.scheme == 'https' || (uri.scheme == 'http' && local)) return uri;
    return null;
  }

  /// "python=71,java=62" keeps only the languages the app has starter code
  /// for. An empty or unreadable value means the defaults.
  static Map<String, int> parseLanguages(String? raw) {
    final text = raw?.trim() ?? '';
    if (text.isEmpty) return defaultLanguageIds;
    final out = <String, int>{};
    for (final part in text.split(',')) {
      final kv = part.split('=');
      if (kv.length != 2) continue;
      final key = kv[0].trim().toLowerCase();
      final id = int.tryParse(kv[1].trim());
      if (id != null && id > 0 && languageNames.containsKey(key)) out[key] = id;
    }
    return out.isEmpty ? defaultLanguageIds : out;
  }

  static String? _nonEmpty(String? v) {
    final t = v?.trim();
    return t == null || t.isEmpty ? null : t;
  }

  static int _int(String? v, int fallback, int min, int max) {
    final n = int.tryParse(v?.trim() ?? '');
    if (n == null) return fallback;
    return n.clamp(min, max);
  }

  static double _num(String? v, double fallback, double min, double max) {
    final n = double.tryParse(v?.trim() ?? '');
    if (n == null) return fallback;
    return n.clamp(min, max);
  }
}
