// End-to-end smoke test of authentication and profile endpoints against a
// RUNNING dev server. In development Serverpod logs verification codes instead
// of emailing them, so the script reads them from the server's log file.
//
//   dart run tool/smoke_auth.dart <server-log-file> [serverUrl]
//
// Uses throw-away test accounts on the example.test domain, never real emails.
import 'dart:io';

import 'package:interviewx_client/interviewx_client.dart';
// ignore: depend_on_referenced_packages
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart';
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';

late String logPath;
int failures = 0;

void check(String name, bool ok, [String detail = '']) {
  stdout.writeln('${ok ? 'PASS' : 'FAIL'}  $name${detail.isEmpty ? '' : '  ($detail)'}');
  if (!ok) failures++;
}

/// Finds the newest verification code logged for [email] after [offset].
Future<String> readCode(String email, int offset) async {
  for (var i = 0; i < 20; i++) {
    final text = (await File(logPath).readAsString());
    final tail = text.substring(offset.clamp(0, text.length));
    // Dev log format: "Registration code for <email>: <12345678>"
    final match = RegExp('code for ${RegExp.escape(email)}: <(\\d+)>')
        .allMatches(tail)
        .lastOrNull;
    if (match != null) return match.group(1)!;
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }
  throw StateError('No verification code found in log for $email');
}

Future<int> logLength() async => (await File(logPath).readAsString()).length;

/// Keeps the signed-in session in memory only.
class _MemoryStorage implements ClientAuthSuccessStorage {
  AuthSuccess? _data;
  @override
  Future<AuthSuccess?> get() async => _data;
  @override
  Future<void> set(AuthSuccess? data) async => _data = data;
}

final _managers = Expando<ClientAuthSessionManager>();

Client newClient(String url) {
  final manager = ClientAuthSessionManager(storage: _MemoryStorage());
  final client = Client(url)..authSessionManager = manager;
  _managers[client] = manager;
  return client;
}

/// The client's session manager (the `client.auth` shortcut is Flutter-only).
ClientAuthSessionManager mgr(Client c) => _managers[c]!;

Future<Client> registerAndLogin(String url, String email, String password) async {
  final c = newClient(url);
  final mark = await logLength();
  final requestId = await c.emailIdp.startRegistration(email: email);
  final code = await readCode(email, mark);
  final token = await c.emailIdp
      .verifyRegistrationCode(accountRequestId: requestId, verificationCode: code);
  final auth = await c.emailIdp
      .finishRegistration(registrationToken: token, password: password);
  await mgr(c).updateSignedInUser(auth);
  return c;
}

Future<void> expectApp(String name, Future<Object?> Function() f, String code) async {
  try {
    await f();
    check(name, false, 'expected $code, call succeeded');
  } on AppException catch (e) {
    check(name, e.code == code, 'got ${e.code}');
  } on ServerpodClientUnauthorized {
    check(name, code == 'unauthenticated', 'http 401');
  } on ServerpodClientForbidden {
    check(name, code == 'forbidden', 'http 403');
  }
}

Future<void> main(List<String> args) async {
  logPath = args[0];
  final url = args.length > 1 ? args[1] : 'http://localhost:8080/';
  final stamp = DateTime.now().millisecondsSinceEpoch;
  final alice = 'e2e-alice-$stamp@example.test';
  final pw = 'Sm0ke-Test-Pass-$stamp!';

  // 1. Unauthenticated access is rejected
  final anon = newClient(url);
  await expectApp('anonymous cannot read a profile', () => anon.profile.getMyProfile(), 'unauthenticated');

  // 2. Registration with email verification
  final a = await registerAndLogin(url, alice, pw);
  check('registration + email code verification + sign-in', mgr(a).isAuthenticated);

  // 3. Profile is created on first use
  var me = await a.profile.getMyProfile();
  check('profile auto-created with email', me.profile.email == alice, me.profile.email);
  check('default role is user', me.profile.role == UserRole.user);

  // 4. Wrong password is rejected, correct login works
  final fresh = newClient(url);
  try {
    await fresh.emailIdp.login(email: alice, password: 'definitely-wrong');
    check('wrong password rejected', false);
  } on EmailAccountLoginException catch (_) {
    check('wrong password rejected', true);
  }
  final again = await fresh.emailIdp.login(email: alice, password: pw);
  await mgr(fresh).updateSignedInUser(again);
  check('login with correct password', mgr(fresh).isAuthenticated);

  // 5. Profile update + validation, persisted across a second session
  await a.profile.updateProfile(ProfileUpdateRequest(
    fullName: 'Alice E2E',
    education: 'B.Tech CSE',
    experienceLevel: ExperienceLevel.fresher,
    targetRole: 'Backend Developer',
    careerInterests: ['Cloud', 'AI'],
  ));
  await a.profile.setSkills([SkillInput(name: 'Dart', level: Difficulty.advanced)]);
  me = await fresh.profile.getMyProfile();
  check('profile changes persisted (read from another session)',
      me.profile.fullName == 'Alice E2E' && me.skills.length == 1);
  await expectApp('invalid name rejected with structured error',
      () => a.profile.updateProfile(ProfileUpdateRequest(fullName: 'A', careerInterests: [])), 'validation');

  // 6. Authorization: normal user is not an admin
  await expectApp('normal user forbidden from admin endpoint', () => a.admin.countUsers(), 'forbidden');

  // 7. Data isolation between two users
  final bob = 'e2e-bob-$stamp@example.test';
  final b = await registerAndLogin(url, bob, pw);
  final bobMe = await b.profile.getMyProfile();
  check("second user does not see first user's data",
      bobMe.profile.email == bob && bobMe.skills.isEmpty && bobMe.profile.fullName != 'Alice E2E');

  // 8. Admin bootstrap through INTERVIEWX_ADMIN_EMAIL (server must be started with it)
  final adminEmail = Platform.environment['E2E_ADMIN_EMAIL'];
  if (adminEmail != null) {
    const adminPw = 'Adm1n-Test-Pass-9!';
    Client adm;
    try {
      adm = await registerAndLogin(url, adminEmail, adminPw);
    } on Object {
      // Account exists from an earlier run: just sign in.
      adm = newClient(url);
      await mgr(adm).updateSignedInUser(
          await adm.emailIdp.login(email: adminEmail, password: adminPw));
    }
    final n = await adm.admin.countUsers();
    check('bootstrap admin can call admin endpoint', n >= 2, 'users=$n');
  }

  // 9. Sign out invalidates the session
  await mgr(b).signOutDevice();
  await expectApp('after sign-out the old session is rejected', () => b.profile.getMyProfile(), 'unauthenticated');

  // 10. Account deletion removes the account; sign-in no longer works
  await expectApp('delete requires DELETE confirmation', () => a.profile.deleteMyAccount('nope'), 'validation');
  await a.profile.deleteMyAccount('DELETE');
  try {
    await newClient(url).emailIdp.login(email: alice, password: pw);
    check('deleted account cannot sign in', false);
  } on EmailAccountLoginException catch (_) {
    check('deleted account cannot sign in', true);
  }

  stdout.writeln(failures == 0 ? '\nALL CHECKS PASSED' : '\n$failures CHECK(S) FAILED');
  exit(failures == 0 ? 0 : 1);
}
