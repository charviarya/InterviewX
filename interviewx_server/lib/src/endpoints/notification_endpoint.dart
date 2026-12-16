import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth/auth_guard.dart';
import '../services/notifications/notification_service.dart';

/// The signed-in user's notification centre. Polling `getUnreadCount` also
/// creates any reminder or weekly summary that is due.
class NotificationEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<int> getUnreadCount(Session session) async {
    final id = AuthGuard.requireUserId(session);
    await NotificationService.ensureScheduled(session, id);
    return NotificationService.unreadCount(session, id);
  }

  Future<NotificationPage> listNotifications(Session session,
      {bool? unreadOnly, int? offset, int? limit}) async {
    final id = AuthGuard.requireUserId(session);
    await NotificationService.ensureScheduled(session, id);
    return NotificationService.list(session, id,
        unreadOnly: unreadOnly ?? false, offset: offset ?? 0, limit: limit ?? 20);
  }

  Future<void> markRead(Session session, int notificationId) =>
      NotificationService.markRead(
          session, AuthGuard.requireUserId(session), notificationId);

  Future<void> markAllRead(Session session) =>
      NotificationService.markAllRead(session, AuthGuard.requireUserId(session));

  Future<void> deleteNotification(Session session, int notificationId) =>
      NotificationService.delete(
          session, AuthGuard.requireUserId(session), notificationId);
}
