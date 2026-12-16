import 'dart:io';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../../generated/protocol.dart';
import '../common/activity_logger.dart';
import '../common/app_errors.dart';
import '../common/validators.dart';

/// Business logic for profiles, settings, skills and account lifecycle.
/// All methods take the owner's id explicitly and scope every query by it.
class ProfileService {
  static const maxImageBytes = 2 * 1024 * 1024;
  static const maxSkills = 40;

  /// Email that is promoted to admin (set via `INTERVIEWX_ADMIN_EMAIL`).
  static String? get _bootstrapAdminEmail {
    final v = Platform.environment['INTERVIEWX_ADMIN_EMAIL']?.trim().toLowerCase();
    return (v == null || v.isEmpty) ? null : v;
  }

  /// Returns the profile for [userId], creating it (and default settings) on
  /// first use from the verified details held by the auth module.
  static Future<AppUserProfile> ensureProfile(
      Session session, UuidValue userId) async {
    final existing = await _find(session, userId);
    AppUserProfile profile;
    if (existing != null) {
      profile = existing;
    } else {
      final authProfile = await AuthServices.instance.userProfiles
          .maybeFindUserProfileByUserId(session, userId);
      final email = (authProfile?.email ?? '').trim().toLowerCase();
      final name = (authProfile?.fullName ?? authProfile?.userName ?? '').trim();
      try {
        profile = await session.db.transaction((tx) async {
          final created = await AppUserProfile.db.insertRow(
            session,
            AppUserProfile(
              authUserId: userId,
              fullName: name.isNotEmpty
                  ? name
                  : (email.contains('@') ? email.split('@').first : 'New user'),
              email: email,
              imageUrl: authProfile?.imageUrl?.toString(),
              careerInterests: [],
              role: UserRole.user,
            ),
            transaction: tx,
          );
          final hasSettings = await UserSettings.db.count(session,
                  where: (t) => t.authUserId.equals(userId), transaction: tx) >
              0;
          if (!hasSettings) {
            await UserSettings.db.insertRow(
              session,
              UserSettings(authUserId: userId),
              transaction: tx,
            );
          }
          return created;
        });
        await ActivityLogger.log(session,
            action: 'user_registered', userId: userId, entityType: 'user');
      } on DatabaseException {
        // A parallel first request created it; read the winner.
        final winner = await _find(session, userId);
        if (winner == null) rethrow;
        profile = winner;
      }
    }

    final adminEmail = _bootstrapAdminEmail;
    if (adminEmail != null &&
        profile.role != UserRole.admin &&
        profile.email == adminEmail) {
      profile = await AppUserProfile.db.updateRow(
        session,
        profile.copyWith(role: UserRole.admin, updatedAt: DateTime.now()),
      );
      await ActivityLogger.log(session,
          action: 'admin_bootstrap', userId: userId, entityType: 'user');
    }
    return profile;
  }

  static Future<AppUserProfile?> _find(Session session, UuidValue userId) =>
      AppUserProfile.db
          .findFirstRow(session, where: (t) => t.authUserId.equals(userId));

  static Future<UserSettings> ensureSettings(
      Session session, UuidValue userId) async {
    final existing = await UserSettings.db
        .findFirstRow(session, where: (t) => t.authUserId.equals(userId));
    if (existing != null) return existing;
    try {
      return await UserSettings.db
          .insertRow(session, UserSettings(authUserId: userId));
    } on DatabaseException {
      // Created concurrently by another request: return that row.
      final winner = await UserSettings.db
          .findFirstRow(session, where: (t) => t.authUserId.equals(userId));
      if (winner == null) rethrow;
      return winner;
    }
  }

  static Future<List<UserSkill>> listSkills(Session session, UuidValue userId) =>
      UserSkill.db.find(session,
          where: (t) => t.authUserId.equals(userId),
          orderBy: (t) => t.name);

  static Future<MyProfile> getMyProfile(Session session, UuidValue userId) async {
    final profile = await ensureProfile(session, userId);
    return MyProfile(
      profile: profile,
      settings: await ensureSettings(session, userId),
      skills: await listSkills(session, userId),
    );
  }

  static Future<AppUserProfile> updateProfile(
      Session session, UuidValue userId, ProfileUpdateRequest req) async {
    final profile = await ensureProfile(session, userId);
    final updated = await AppUserProfile.db.updateRow(
      session,
      profile.copyWith(
        fullName: Validators.requiredText(req.fullName, 'Full name',
            min: 2, max: 80),
        education: Validators.optionalText(req.education, 'Education'),
        experienceLevel: req.experienceLevel,
        targetRole: Validators.optionalText(req.targetRole, 'Target role', max: 80),
        careerInterests: Validators.stringList(
            req.careerInterests, 'Career interests'),
        updatedAt: DateTime.now(),
      ),
    );
    await ActivityLogger.log(session,
        action: 'profile_updated', userId: userId, entityType: 'profile');
    return updated;
  }

  /// Replaces the user's skill list atomically.
  static Future<List<UserSkill>> replaceSkills(
      Session session, UuidValue userId, List<SkillInput> input) async {
    await ensureProfile(session, userId);
    final seen = <String>{};
    final rows = <UserSkill>[];
    for (final s in input) {
      final name = Validators.requiredText(s.name, 'Skill name', max: 40);
      if (!seen.add(name.toLowerCase())) continue;
      rows.add(UserSkill(authUserId: userId, name: name, level: s.level));
    }
    if (rows.length > maxSkills) {
      throw Errors.validation('You can add at most $maxSkills skills.');
    }
    await session.db.transaction((tx) async {
      await UserSkill.db.deleteWhere(session,
          where: (t) => t.authUserId.equals(userId), transaction: tx);
      if (rows.isNotEmpty) {
        await UserSkill.db.insert(session, rows, transaction: tx);
      }
    });
    return listSkills(session, userId);
  }

  static Future<UserSettings> updateSettings(
      Session session, UuidValue userId, SettingsUpdateRequest req) async {
    if (req.defaultDurationMinutes < 5 || req.defaultDurationMinutes > 120) {
      throw Errors.validation('Default duration must be between 5 and 120 minutes.');
    }
    if (!Validators.supportedLanguages.contains(req.preferredLanguage)) {
      throw Errors.validation('Unsupported interview language.');
    }
    await ensureProfile(session, userId);
    final settings = await ensureSettings(session, userId);
    return UserSettings.db.updateRow(
      session,
      settings.copyWith(
        themeMode: req.themeMode,
        notifyInterviewComplete: req.notifyInterviewComplete,
        notifyDailyReminder: req.notifyDailyReminder,
        notifyWeeklySummary: req.notifyWeeklySummary,
        notifyRecommendations: req.notifyRecommendations,
        defaultDurationMinutes: req.defaultDurationMinutes,
        preferredLanguage: req.preferredLanguage,
        allowAiProcessing: req.allowAiProcessing,
        updatedAt: DateTime.now(),
      ),
    );
  }

  static Future<AppUserProfile> setProfilePicture(
      Session session, UuidValue userId, ByteData data) async {
    final profile = await ensureProfile(session, userId);
    if (data.lengthInBytes == 0) {
      throw Errors.validation('The image is empty.');
    }
    if (data.lengthInBytes > maxImageBytes) {
      throw Errors.validation('The image must be smaller than 2 MB.');
    }
    final bytes = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
    if (!_looksLikeSupportedImage(bytes)) {
      throw Errors.validation('Please upload a PNG, JPEG or WebP image.');
    }
    final model = await AuthServices.instance.userProfiles
        .setUserImageFromBytes(session, userId, Uint8List.fromList(bytes))
        .catchError((Object e) {
      throw Errors.validation('That image could not be processed.');
    });
    final updated = await AppUserProfile.db.updateRow(
      session,
      profile.copyWith(
          imageUrl: model.imageUrl?.toString(), updatedAt: DateTime.now()),
    );
    await ActivityLogger.log(session,
        action: 'profile_picture_updated', userId: userId, entityType: 'profile');
    return updated;
  }

  static Future<AppUserProfile> removeProfilePicture(
      Session session, UuidValue userId) async {
    final profile = await ensureProfile(session, userId);
    await AuthServices.instance.userProfiles.removeUserImage(session, userId);
    return AppUserProfile.db.updateRow(
        session, profile.copyWith(imageUrl: null, updatedAt: DateTime.now()));
  }

  static Future<AccountInfo> accountInfo(Session session, UuidValue userId) async {
    final profile = await ensureProfile(session, userId);
    return AccountInfo(
      email: profile.email,
      role: profile.role,
      memberSince: profile.createdAt,
      signInMethod: 'Email and password',
      tokenType: 'JWT access + refresh tokens',
      hasProfilePicture: profile.imageUrl != null,
    );
  }

  /// Permanently deletes the account. All owned rows are removed by the
  /// `ON DELETE CASCADE` foreign keys on `authUserId`.
  static Future<void> deleteAccount(Session session, UuidValue userId) async {
    await ActivityLogger.log(session,
        action: 'account_deleted', entityType: 'user',
        details: 'self-service deletion');
    await session.db.transaction((tx) async {
      await AuthServices.instance.userProfiles
          .deleteProfileForUser(session, userId, transaction: tx);
      await AuthServices.instance.authUsers
          .delete(session, authUserId: userId, transaction: tx);
    });
    await session.messages
        .authenticationRevoked(userId.uuid, RevokedAuthenticationUser());
  }

  static bool _looksLikeSupportedImage(Uint8List b) {
    if (b.length < 12) return false;
    final png = b[0] == 0x89 && b[1] == 0x50 && b[2] == 0x4E && b[3] == 0x47;
    final jpeg = b[0] == 0xFF && b[1] == 0xD8 && b[2] == 0xFF;
    final webp = b[0] == 0x52 && b[1] == 0x49 && b[2] == 0x46 && b[3] == 0x46 &&
        b[8] == 0x57 && b[9] == 0x45 && b[10] == 0x42 && b[11] == 0x50;
    return png || jpeg || webp;
  }
}
