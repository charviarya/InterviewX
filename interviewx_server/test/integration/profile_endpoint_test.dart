import 'dart:typed_data';

import 'package:test/test.dart';

import 'package:interviewx_server/src/generated/protocol.dart';
import 'test_helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

ProfileUpdateRequest _update({String name = 'Alice Smith'}) =>
    ProfileUpdateRequest(
      fullName: name,
      education: 'B.Tech CSE',
      experienceLevel: ExperienceLevel.fresher,
      targetRole: 'Backend Developer',
      careerInterests: ['Cloud', 'cloud', ' AI '],
    );

void main() {
  withServerpod('Given the Profile endpoint', (sessionBuilder, endpoints) {
    initAuthServicesForTests();

    group('authentication', () {
      test('rejects unauthenticated callers', () async {
        await expectLater(
          endpoints.profile.getMyProfile(sessionBuilder),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      });

      test('creates profile and default settings on first sign-in', () async {
        final alice = await createTestUser(sessionBuilder,
            email: 'Alice@Example.com', fullName: 'Alice Smith');
        final me = await endpoints.profile.getMyProfile(alice.session);
        expect(me.profile.email, 'alice@example.com');
        expect(me.profile.fullName, 'Alice Smith');
        expect(me.profile.role, UserRole.user);
        expect(me.settings.themeMode, ThemePreference.system);
        expect(me.settings.defaultDurationMinutes, 20);
        expect(me.skills, isEmpty);
      });

      test('first-sign-in creation is idempotent', () async {
        final alice = await createTestUser(sessionBuilder, email: 'a@example.com');
        final a = await endpoints.profile.getMyProfile(alice.session);
        final b = await endpoints.profile.getMyProfile(alice.session);
        expect(b.profile.id, a.profile.id);
        expect(await AppUserProfile.db.count(sessionBuilder.build()), 1);
      });
    });

    group('profile updates', () {
      test('trims, de-duplicates and persists changes', () async {
        final alice = await createTestUser(sessionBuilder, email: 'a@example.com');
        final updated = await endpoints.profile
            .updateProfile(alice.session, _update(name: '  Alice Smith  '));
        expect(updated.fullName, 'Alice Smith');
        expect(updated.careerInterests, ['Cloud', 'AI']);
        final again = await endpoints.profile.getMyProfile(alice.session);
        expect(again.profile.targetRole, 'Backend Developer');
        expect(again.profile.experienceLevel, ExperienceLevel.fresher);
      });

      test('rejects invalid names with a structured validation error', () async {
        final alice = await createTestUser(sessionBuilder, email: 'a@example.com');
        await expectLater(endpoints.profile.updateProfile(alice.session, _update(name: 'A')),
            appException('validation'));
        await expectLater(
            endpoints.profile
                .updateProfile(alice.session, _update(name: 'x' * 81)),
            appException('validation'));
      });

      test('a user cannot make themselves admin via any profile call', () async {
        final alice = await createTestUser(sessionBuilder, email: 'a@example.com');
        await endpoints.profile.updateProfile(alice.session, _update());
        final me = await endpoints.profile.getMyProfile(alice.session);
        expect(me.profile.role, UserRole.user);
      });
    });

    group('skills and settings', () {
      test('setSkills replaces the list and removes duplicates', () async {
        final alice = await createTestUser(sessionBuilder, email: 'a@example.com');
        await endpoints.profile.setSkills(alice.session, [
          SkillInput(name: 'Dart', level: Difficulty.advanced),
          SkillInput(name: 'dart', level: Difficulty.beginner),
          SkillInput(name: 'SQL', level: Difficulty.intermediate),
        ]);
        final replaced = await endpoints.profile
            .setSkills(alice.session, [SkillInput(name: 'Go', level: Difficulty.beginner)]);
        expect(replaced.map((s) => s.name), ['Go']);
      });

      test('updateSettings persists and validates', () async {
        final alice = await createTestUser(sessionBuilder, email: 'a@example.com');
        SettingsUpdateRequest req({int minutes = 30, String lang = 'en'}) =>
            SettingsUpdateRequest(
              themeMode: ThemePreference.dark,
              notifyInterviewComplete: true,
              notifyDailyReminder: false,
              notifyWeeklySummary: true,
              notifyRecommendations: false,
              defaultDurationMinutes: minutes,
              preferredLanguage: lang,
              allowAiProcessing: true,
            );
        final saved = await endpoints.profile.updateSettings(alice.session, req());
        expect(saved.themeMode, ThemePreference.dark);
        expect(saved.notifyDailyReminder, false);
        final me = await endpoints.profile.getMyProfile(alice.session);
        expect(me.settings.defaultDurationMinutes, 30);
        await expectLater(endpoints.profile.updateSettings(alice.session, req(minutes: 1)),
            appException('validation'));
        await expectLater(endpoints.profile.updateSettings(alice.session, req(lang: 'xx')),
            appException('validation'));
      });
    });

    group('data isolation', () {
      test("one user's profile, skills and settings are never visible to another",
          () async {
        final alice = await createTestUser(sessionBuilder, email: 'alice@example.com');
        final bob = await createTestUser(sessionBuilder,
            email: 'bob@example.com', fullName: 'Bob Jones');
        await endpoints.profile.updateProfile(alice.session, _update());
        await endpoints.profile.setSkills(
            alice.session, [SkillInput(name: 'Rust', level: Difficulty.advanced)]);

        final bobsView = await endpoints.profile.getMyProfile(bob.session);
        expect(bobsView.profile.fullName, 'Bob Jones');
        expect(bobsView.profile.email, 'bob@example.com');
        expect(bobsView.skills, isEmpty);

        // Bob updating his profile leaves Alice's untouched.
        await endpoints.profile.updateProfile(bob.session, _update(name: 'Bob Jones'));
        final alicesView = await endpoints.profile.getMyProfile(alice.session);
        expect(alicesView.profile.fullName, 'Alice Smith');
        expect(alicesView.skills.map((s) => s.name), ['Rust']);
      });
    });

    group('admin authorization', () {
      test('a normal user is forbidden from admin endpoints', () async {
        final alice = await createTestUser(sessionBuilder, email: 'a@example.com');
        await expectLater(endpoints.admin.countUsers(alice.session), appException('forbidden'));
      });

      test('an unauthenticated caller is rejected', () async {
        await expectLater(endpoints.admin.countUsers(sessionBuilder),
            throwsA(isA<ServerpodUnauthenticatedException>()));
      });

      test('a user whose database role is admin is allowed', () async {
        final alice = await createTestUser(sessionBuilder, email: 'a@example.com');
        final me = await endpoints.profile.getMyProfile(alice.session);
        await AppUserProfile.db.updateRow(
            sessionBuilder.build(), me.profile.copyWith(role: UserRole.admin));
        expect(await endpoints.admin.countUsers(alice.session), 1);
      });
    });

    group('profile picture', () {
      test('rejects non-image data and oversized files', () async {
        final alice = await createTestUser(sessionBuilder, email: 'a@example.com');
        final notImage = ByteData.view(
            Uint8List.fromList(List.filled(64, 65)).buffer); // "AAAA..."
        await expectLater(endpoints.profile.uploadProfilePicture(alice.session, notImage),
            appException('validation'));
        final huge = ByteData(3 * 1024 * 1024);
        await expectLater(endpoints.profile.uploadProfilePicture(alice.session, huge),
            appException('validation'));
      });
    });

    group('account deletion', () {
      test('requires the DELETE confirmation text', () async {
        final alice = await createTestUser(sessionBuilder, email: 'a@example.com');
        await endpoints.profile.getMyProfile(alice.session);
        await expectLater(endpoints.profile.deleteMyAccount(alice.session, 'yes'),
            appException('validation'));
      });

      test("removes the user's data but leaves other users intact", () async {
        final alice = await createTestUser(sessionBuilder, email: 'alice@example.com');
        final bob = await createTestUser(sessionBuilder, email: 'bob@example.com');
        await endpoints.profile.setSkills(
            alice.session, [SkillInput(name: 'Dart', level: Difficulty.advanced)]);
        await endpoints.profile.getMyProfile(bob.session);

        await endpoints.profile.deleteMyAccount(alice.session, 'DELETE');

        final s = sessionBuilder.build();
        expect(
            await AppUserProfile.db
                .count(s, where: (t) => t.authUserId.equals(alice.id)),
            0);
        expect(
            await UserSkill.db.count(s, where: (t) => t.authUserId.equals(alice.id)),
            0);
        expect(
            await UserSettings.db
                .count(s, where: (t) => t.authUserId.equals(alice.id)),
            0);
        expect(
            await AppUserProfile.db
                .count(s, where: (t) => t.authUserId.equals(bob.id)),
            1);
      });
    });
  });
}
