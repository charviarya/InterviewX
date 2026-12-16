import 'package:flutter_test/flutter_test.dart';
import 'package:interviewx/core/constants/labels.dart';
import 'package:interviewx/core/errors/error_text.dart';
import 'package:interviewx_client/interviewx_client.dart';

void main() {
  group('friendlyError', () {
    test('shows the server message for structured app errors', () {
      final e = AppException(code: 'validation', message: 'Full name is required.');
      expect(friendlyError(e), 'Full name is required.');
    });

    test('explains an expired session', () {
      expect(friendlyError(ServerpodClientUnauthorized()),
          contains('sign in again'));
    });

    test('explains a permission problem', () {
      expect(friendlyError(ServerpodClientForbidden()), contains('permission'));
    });

    test('explains a network problem', () {
      expect(friendlyError(ServerpodClientNetworkException('offline')),
          contains('Cannot reach the server'));
    });

    test('never leaks internal details for unknown errors', () {
      final text = friendlyError(StateError('secret stack detail'));
      expect(text, isNot(contains('secret')));
      expect(text, contains('try again'));
    });
  });

  group('labels', () {
    test('every experience level and difficulty has a label', () {
      for (final e in ExperienceLevel.values) {
        expect(e.label, isNotEmpty);
      }
      for (final d in Difficulty.values) {
        expect(d.label, isNotEmpty);
      }
    });

    test('job roles include the roles required by the product spec', () {
      expect(jobRoles, containsAll(['Software Developer', 'Cloud Engineer', 'UI/UX Designer']));
    });
  });
}
