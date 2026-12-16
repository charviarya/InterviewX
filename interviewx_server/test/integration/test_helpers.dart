import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_test/serverpod_test.dart';
import 'package:test/test.dart';

import 'package:interviewx_server/src/generated/protocol.dart';

/// Initialises Serverpod's auth services once per test group. `withServerpod`
/// does not run `run()` from server.dart, so this mirrors what it sets up.
void initAuthServicesForTests() {
  setUpAll(() {
    Serverpod.instance.initializeAuthServices(
      tokenManagerBuilders: [JwtConfigFromPasswords()],
    );
  });
}

/// A signed-in test user: creates a real AuthUser + auth profile row (so the
/// foreign keys are satisfied) and returns a session builder authenticated as it.
class TestUser {
  final UuidValue id;
  final TestSessionBuilder session;
  TestUser(this.id, this.session);
}

Future<TestUser> createTestUser(
  TestSessionBuilder base, {
  required String email,
  String fullName = 'Test User',
}) async {
  final s = base.build();
  final user = await AuthServices.instance.authUsers.create(s);
  await AuthServices.instance.userProfiles.createUserProfile(
    s,
    user.id,
    UserProfileData(email: email, fullName: fullName),
  );
  return TestUser(
    user.id,
    base.copyWith(
      authentication:
          AuthenticationOverride.authenticationInfo(user.id.uuid, {}),
    ),
  );
}

Matcher appException(String code) => throwsA(
      isA<AppException>().having((e) => e.code, 'code', code),
    );
