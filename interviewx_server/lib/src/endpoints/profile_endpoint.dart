import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth/auth_guard.dart';
import '../services/common/app_errors.dart';
import '../services/user/profile_service.dart';

/// Profile, settings, skills and account management for the signed-in user.
/// The user id always comes from the session, never from a client argument.
class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<MyProfile> getMyProfile(Session session) =>
      ProfileService.getMyProfile(session, AuthGuard.requireUserId(session));

  Future<AppUserProfile> updateProfile(
          Session session, ProfileUpdateRequest request) =>
      ProfileService.updateProfile(
          session, AuthGuard.requireUserId(session), request);

  Future<List<UserSkill>> setSkills(Session session, List<SkillInput> skills) =>
      ProfileService.replaceSkills(
          session, AuthGuard.requireUserId(session), skills);

  Future<UserSettings> updateSettings(
          Session session, SettingsUpdateRequest request) =>
      ProfileService.updateSettings(
          session, AuthGuard.requireUserId(session), request);

  Future<AppUserProfile> uploadProfilePicture(
          Session session, ByteData imageData) =>
      ProfileService.setProfilePicture(
          session, AuthGuard.requireUserId(session), imageData);

  Future<AppUserProfile> removeProfilePicture(Session session) =>
      ProfileService.removeProfilePicture(
          session, AuthGuard.requireUserId(session));

  Future<AccountInfo> getAccountInfo(Session session) =>
      ProfileService.accountInfo(session, AuthGuard.requireUserId(session));

  /// Irreversibly deletes the account and all of its data. The caller must
  /// pass the literal text `DELETE` to confirm.
  Future<void> deleteMyAccount(Session session, String confirmation) {
    final userId = AuthGuard.requireUserId(session);
    if (confirmation.trim() != 'DELETE') {
      throw Errors.validation('Type DELETE to confirm account deletion.');
    }
    return ProfileService.deleteAccount(session, userId);
  }
}
