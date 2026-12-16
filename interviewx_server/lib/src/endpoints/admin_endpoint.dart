import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/admin/admin_service.dart';
import '../services/auth/auth_guard.dart';

/// Administrator operations. Every method re-checks the admin role in the
/// database; the frontend's role check is only cosmetic.
class AdminEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Total number of registered users (admin only).
  Future<int> countUsers(Session session) async {
    await AuthGuard.requireAdmin(session);
    return AppUserProfile.db.count(session);
  }

  Future<AdminOverview> getOverview(Session session) async {
    await AuthGuard.requireAdmin(session);
    return AdminService.overview(session);
  }

  Future<AdminUserPage> listUsers(Session session,
      {String? search, int? offset, int? limit}) async {
    await AuthGuard.requireAdmin(session);
    return AdminService.users(session,
        search: search, offset: offset ?? 0, limit: limit ?? 20);
  }

  Future<AdminUserRow> setUserRole(
      Session session, UuidValue userId, UserRole role) async {
    final admin = await AuthGuard.requireAdmin(session);
    return AdminService.setRole(session, admin.authUserId, userId, role);
  }

  Future<AdminReportPage> listReports(Session session,
      {int? offset, int? limit}) async {
    await AuthGuard.requireAdmin(session);
    return AdminService.reports(session, offset: offset ?? 0, limit: limit ?? 20);
  }

  Future<void> deleteReport(Session session, int interviewId) async {
    final admin = await AuthGuard.requireAdmin(session);
    return AdminService.deleteReport(session, admin.authUserId, interviewId);
  }
}
