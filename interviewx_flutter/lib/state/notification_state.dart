import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../core/api/client.dart';
import 'auth_state.dart';

/// The notification centre. Notices are stored on the server; the app polls
/// for the unread count (there is no push), so a notice appears within a
/// minute of being created, or the next time the app is opened.
abstract class NotificationRepository {
  Future<int> unreadCount();
  Future<NotificationPage> list({bool unreadOnly = false, int limit = 20});
  Future<void> markRead(int id);
  Future<void> markAllRead();
  Future<void> delete(int id);
}

class ServerNotificationRepository implements NotificationRepository {
  @override
  Future<int> unreadCount() => client.notification.getUnreadCount();

  @override
  Future<NotificationPage> list({bool unreadOnly = false, int limit = 20}) =>
      client.notification.listNotifications(unreadOnly: unreadOnly, offset: 0, limit: limit);

  @override
  Future<void> markRead(int id) => client.notification.markRead(id);

  @override
  Future<void> markAllRead() => client.notification.markAllRead();

  @override
  Future<void> delete(int id) => client.notification.deleteNotification(id);
}

final notificationRepositoryProvider =
    Provider<NotificationRepository>((ref) => ServerNotificationRepository());

/// How often the unread count is refreshed while the app is open.
const notificationPollInterval = Duration(seconds: 60);

/// The unread count shown on the bell. Polls while signed in; a failed poll
/// keeps the last known count instead of showing an error on every page.
class UnreadCountNotifier extends Notifier<int> {
  Timer? _timer;

  @override
  int build() {
    ref.onDispose(() => _timer?.cancel());
    if (!ref.watch(authProvider)) return 0;
    _timer = Timer.periodic(notificationPollInterval, (_) => refresh());
    Future.microtask(refresh);
    return 0;
  }

  Future<void> refresh() async {
    try {
      final n = await ref.read(notificationRepositoryProvider).unreadCount();
      if (ref.mounted) state = n;
    } catch (_) {
      // Keep the previous count; the next poll tries again.
    }
  }

  void set(int n) => state = n;
}

final unreadCountProvider =
    NotifierProvider<UnreadCountNotifier, int>(UnreadCountNotifier.new);

/// The notification list on the notification page.
final notificationListProvider =
    FutureProvider.autoDispose.family<NotificationPage, ({bool unreadOnly, int limit})>(
        (ref, q) async {
  final page = await ref
      .watch(notificationRepositoryProvider)
      .list(unreadOnly: q.unreadOnly, limit: q.limit);
  // The list call also refreshes anything that was due: sync the bell.
  Future.microtask(() {
    if (ref.mounted) ref.read(unreadCountProvider.notifier).set(page.unread);
  });
  return page;
});
