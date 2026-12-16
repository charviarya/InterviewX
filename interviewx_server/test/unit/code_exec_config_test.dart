import 'package:test/test.dart';

import 'package:interviewx_server/src/services/coding/code_exec_config.dart';

void main() {
  group('CodeExecConfig.parseBaseUrl', () {
    test('accepts https for any host and http only for this machine', () {
      expect(CodeExecConfig.parseBaseUrl('https://judge.example.com'), isNotNull);
      expect(CodeExecConfig.parseBaseUrl('http://localhost:2358'), isNotNull);
      expect(CodeExecConfig.parseBaseUrl('http://127.0.0.1:2358'), isNotNull);
      expect(CodeExecConfig.parseBaseUrl('http://box.localhost'), isNotNull);
    });

    test('refuses plain http to a remote host, other schemes and junk', () {
      expect(CodeExecConfig.parseBaseUrl('http://judge.example.com'), isNull);
      expect(CodeExecConfig.parseBaseUrl('ftp://judge.example.com'), isNull);
      expect(CodeExecConfig.parseBaseUrl('judge.example.com'), isNull);
      expect(CodeExecConfig.parseBaseUrl(''), isNull);
      expect(CodeExecConfig.parseBaseUrl('https://'), isNull);
    });
  });

  group('CodeExecConfig.parseLanguages', () {
    test('uses the Judge0 defaults when unset or unreadable', () {
      expect(CodeExecConfig.parseLanguages(null), CodeExecConfig.defaultLanguageIds);
      expect(CodeExecConfig.parseLanguages('  '), CodeExecConfig.defaultLanguageIds);
      expect(CodeExecConfig.parseLanguages('nonsense'), CodeExecConfig.defaultLanguageIds);
    });

    test('keeps only known languages with a positive id', () {
      expect(CodeExecConfig.parseLanguages('python=100, java = 91, cobol=5, c=-1, cpp=x'),
          {'python': 100, 'java': 91});
    });

    test('language keys are case insensitive', () {
      expect(CodeExecConfig.parseLanguages('Python=71'), {'python': 71});
    });

    test('every default language has a display name', () {
      for (final k in CodeExecConfig.defaultLanguageIds.keys) {
        expect(CodeExecConfig.languageNames, contains(k));
      }
    });
  });
}
