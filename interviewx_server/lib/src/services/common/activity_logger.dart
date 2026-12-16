import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

/// Writes audit entries. Callers must never pass passwords, tokens, API keys or
/// resume text in [details].
class ActivityLogger {
  static Future<void> log(
    Session session, {
    required String action,
    UuidValue? userId,
    String? entityType,
    int? entityId,
    String? details,
  }) async {
    try {
      await ActivityLog.db.insertRow(
        session,
        ActivityLog(
          authUserId: userId,
          action: action,
          entityType: entityType,
          entityId: entityId,
          details: details,
        ),
      );
    } catch (e, st) {
      // Audit logging must never break the user's request.
      session.log('Failed to write activity log "$action"',
          level: LogLevel.warning, exception: e, stackTrace: st);
    }
  }
}
