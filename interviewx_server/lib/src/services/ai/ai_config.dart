import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../common/secrets.dart';

/// Where AI calls go and how they are limited. Read from the server's secrets
/// and environment only; nothing here is ever sent to the Flutter app except
/// the harmless provider host name and model.
class AiConfig {
  final String apiKey;
  final Uri baseUrl;
  final String model;
  final Duration timeout;
  final int ratePerHour;
  final bool jsonMode;

  const AiConfig({
    required this.apiKey,
    required this.baseUrl,
    required this.model,
    this.timeout = const Duration(seconds: 30),
    this.ratePerHour = 60,
    this.jsonMode = true,
  });

  bool get isConfigured => apiKey.trim().isNotEmpty;

  static const defaultBaseUrl = 'https://api.openai.com/v1';
  static const defaultModel = 'gpt-4o-mini';

  /// Reads the key from the Serverpod password `aiApiKey` (config/passwords.yaml
  /// or the `SERVERPOD_PASSWORD_aiApiKey` environment variable) and the rest
  /// from `INTERVIEWX_AI_*` environment variables.
  static AiConfig fromServer(Session session, {Map<String, String>? env}) {
    final e = env ?? Platform.environment;
    return AiConfig(
      apiKey: secret(session, 'aiApiKey'),
      baseUrl: parseBaseUrl(e['INTERVIEWX_AI_BASE_URL']),
      model: _nonEmpty(e['INTERVIEWX_AI_MODEL']) ?? defaultModel,
      timeout: Duration(
          seconds: _intIn(e['INTERVIEWX_AI_TIMEOUT_SECONDS'], 30, 5, 120)),
      ratePerHour: _intIn(e['INTERVIEWX_AI_RATE_LIMIT_PER_HOUR'], 60, 1, 10000),
      jsonMode: (e['INTERVIEWX_AI_JSON_MODE'] ?? 'true').toLowerCase() != 'false',
    );
  }

  /// Only HTTPS is accepted for remote providers, so the API key is never sent
  /// in clear text. Plain HTTP is allowed for a model running on this machine.
  static Uri parseBaseUrl(String? raw) {
    final text = _nonEmpty(raw) ?? defaultBaseUrl;
    final uri = Uri.tryParse(text);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
      throw ArgumentError('INTERVIEWX_AI_BASE_URL is not a valid URL.');
    }
    final local = uri.host == 'localhost' ||
        uri.host == '127.0.0.1' ||
        uri.host == '::1' ||
        uri.host.endsWith('.localhost');
    if (uri.scheme != 'https' && !(uri.scheme == 'http' && local)) {
      throw ArgumentError(
          'INTERVIEWX_AI_BASE_URL must use https (http is only allowed for localhost).');
    }
    return uri;
  }

  static String? _nonEmpty(String? v) {
    final t = v?.trim();
    return (t == null || t.isEmpty) ? null : t;
  }

  static int _intIn(String? raw, int fallback, int min, int max) {
    final v = int.tryParse(raw?.trim() ?? '');
    if (v == null) return fallback;
    return v < min ? min : (v > max ? max : v);
  }
}
