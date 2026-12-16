import 'package:serverpod/serverpod.dart';

/// Reads a custom server secret by name.
///
/// Secrets come from `config/passwords.yaml` (names keep their case) or from
/// `SERVERPOD_PASSWORD_<name>` environment variables. Dart upper-cases
/// environment variable names on Windows, so `SERVERPOD_PASSWORD_aiApiKey`
/// arrives as `AIAPIKEY` there. Matching ignores case so both work everywhere.
String secretFrom(Map<String, String> passwords, String name) {
  final exact = passwords[name];
  if (exact != null) return exact;
  final lower = name.toLowerCase();
  for (final e in passwords.entries) {
    if (e.key.toLowerCase() == lower) return e.value;
  }
  return '';
}

String secret(Session session, String name) =>
    secretFrom(session.passwords, name);
