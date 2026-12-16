import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../../generated/protocol.dart';
import '../common/app_errors.dart';
import '../user/profile_service.dart';

/// Central place for authentication and authorization checks. Every endpoint
/// that touches user data goes through here, so the frontend is never trusted.
class AuthGuard {
  /// The signed-in user's id, or throws `unauthenticated`.
  static UuidValue requireUserId(Session session) {
    final info = session.authenticated;
    if (info == null) throw Errors.unauthenticated();
    return info.authUserId;
  }

  /// The signed-in user's application profile (created on first use).
  static Future<AppUserProfile> requireProfile(Session session) {
    return ProfileService.ensureProfile(session, requireUserId(session));
  }

  /// Like [requireProfile] but also demands the admin role stored in the DB.
  static Future<AppUserProfile> requireAdmin(Session session) async {
    final profile = await requireProfile(session);
    if (profile.role != UserRole.admin) {
      session.log('Admin access denied',
          level: LogLevel.warning);
      throw Errors.forbidden('Administrator access is required.');
    }
    return profile;
  }
}
