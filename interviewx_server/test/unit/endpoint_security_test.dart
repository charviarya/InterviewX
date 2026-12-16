import 'dart:io';

import 'package:test/test.dart';

/// Source-level guard: every endpoint class must demand a signed-in user, so a
/// new endpoint cannot be added open by accident. The only endpoints allowed
/// to be open are the sign-in ones, which come from Serverpod's auth module.
void main() {
  final dir = Directory('lib/src/endpoints');
  final files = dir
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('_endpoint.dart'))
      .toList();

  test('there are endpoints to check', () => expect(files, isNotEmpty));

  for (final f in files) {
    final name = f.uri.pathSegments.last;
    test('$name requires login', () {
      final source = f.readAsStringSync();
      expect(source, contains('bool get requireLogin => true'),
          reason: '$name must override requireLogin to true');
    });
  }

  test('admin methods all check the admin role', () {
    final source = File('lib/src/endpoints/admin_endpoint.dart').readAsStringSync();
    final methods = RegExp(r'Future<[^>]*>\s+(\w+)\(\s*Session').allMatches(source).length;
    final checks = RegExp(r'AuthGuard\.requireAdmin\(session\)').allMatches(source).length;
    expect(methods, greaterThan(0));
    expect(checks, methods);
  });

  test('question bank management methods check the admin role', () {
    final source =
        File('lib/src/endpoints/question_bank_endpoint.dart').readAsStringSync();
    for (final m in ['adminListQuestions', 'adminSaveQuestion', 'adminDeleteQuestion']) {
      final start = source.indexOf(m);
      expect(start, greaterThan(-1), reason: m);
      final body = source.substring(start, (start + 220).clamp(0, source.length));
      expect(body, contains('requireAdmin'), reason: m);
    }
  });

  test('no source file logs request bodies, answers or keys', () {
    final risky = RegExp(r'session\.log\([^;]*(answer|apiKey|password|resumeText|\.text)',
        caseSensitive: false);
    for (final f in Directory('lib/src').listSync(recursive: true).whereType<File>()) {
      if (!f.path.endsWith('.dart') || f.path.contains('generated')) continue;
      expect(risky.hasMatch(f.readAsStringSync()), isFalse, reason: f.path);
    }
  });
}
