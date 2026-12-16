import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/errors/error_text.dart';
import '../../core/format.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_button.dart';
import '../../design_system/widgets/app_card.dart';
import '../../design_system/widgets/page_scaffold.dart';
import '../../design_system/widgets/state_views.dart';
import '../../state/notification_state.dart';

IconData notificationIcon(NotificationKind k) => switch (k) {
      NotificationKind.interviewCompleted => Icons.check_circle_outline,
      NotificationKind.reportReady => Icons.assessment_outlined,
      NotificationKind.dailyReminder => Icons.alarm,
      NotificationKind.weeklySummary => Icons.calendar_view_week,
      NotificationKind.recommendedChallenge => Icons.lightbulb_outline,
      NotificationKind.system => Icons.info_outline,
    };

/// The bell in the app bar and navigation rail, with the unread count.
class NotificationBell extends ConsumerWidget {
  const NotificationBell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = ref.watch(unreadCountProvider);
    return IconButton(
      tooltip: unread == 0 ? 'Notifications' : 'Notifications, $unread unread',
      onPressed: () => context.go('/app/notifications'),
      icon: Badge(
        isLabelVisible: unread > 0,
        label: Text(unread > 99 ? '99+' : '$unread'),
        child: const Icon(Icons.notifications_outlined),
      ),
    );
  }
}

/// Notification centre: every notice, newest first, with read/unread state.
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  bool _unreadOnly = false;
  int _limit = 20;
  bool _busy = false;

  ({bool unreadOnly, int limit}) get _key => (unreadOnly: _unreadOnly, limit: _limit);

  void _toast(String m) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(m)));
  }

  Future<void> _run(Future<void> Function() action, String failure) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
      ref.invalidate(notificationListProvider);
      await ref.read(unreadCountProvider.notifier).refresh();
    } catch (e) {
      _toast('$failure ${friendlyError(e)}');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _open(AppNotification n) async {
    final repo = ref.read(notificationRepositoryProvider);
    if (!n.isRead) {
      await _run(() => repo.markRead(n.id!), 'Could not mark it as read.');
    }
    if (n.link != null && n.link!.startsWith('/app') && mounted) context.go(n.link!);
  }

  @override
  Widget build(BuildContext context) {
    final page = ref.watch(notificationListProvider(_key));
    final repo = ref.watch(notificationRepositoryProvider);
    final unread = page.asData?.value.unread ?? 0;
    return PageBody(maxWidth: 800, children: [
      Row(children: [
        Expanded(
          child: Text('Notifications',
              style: context.text.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
        ),
        AppButton(
          label: 'Mark all as read',
          icon: Icons.done_all,
          variant: AppButtonVariant.secondary,
          onPressed: unread == 0 || _busy
              ? null
              : () => _run(repo.markAllRead, 'Could not mark them as read.'),
        ),
      ]),
      const SizedBox(height: Gaps.xs),
      Text(
          'Reminders and summaries appear when you open the app: there is no email or push notification.',
          style: context.text.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant)),
      const SizedBox(height: Gaps.md),
      Wrap(spacing: Gaps.sm, children: [
        ChoiceChip(
            label: const Text('All'),
            selected: !_unreadOnly,
            onSelected: (_) => setState(() => _unreadOnly = false)),
        ChoiceChip(
            label: Text(unread > 0 ? 'Unread ($unread)' : 'Unread'),
            selected: _unreadOnly,
            onSelected: (_) => setState(() => _unreadOnly = true)),
      ]),
      const SizedBox(height: Gaps.md),
      page.when(
        loading: () => const Padding(
            padding: EdgeInsets.all(Gaps.xl), child: LoadingState(message: 'Loading notifications')),
        error: (e, _) => ErrorState(
            message: friendlyError(e),
            onRetry: () => ref.invalidate(notificationListProvider)),
        data: (p) {
          if (p.items.isEmpty) {
            return EmptyState(
              icon: Icons.notifications_none,
              title: _unreadOnly ? 'You are all caught up' : 'No notifications yet',
              message: _unreadOnly
                  ? 'There is nothing unread.'
                  : 'Completed interviews, new reports, reminders and weekly summaries will show up here.',
            );
          }
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (final n in p.items)
              Padding(
                padding: const EdgeInsets.only(bottom: Gaps.sm),
                child: _NotificationTile(
                  key: ValueKey(n.id),
                  notification: n,
                  onOpen: () => _open(n),
                  onDelete: () => _run(() => repo.delete(n.id!), 'Could not delete it.'),
                ),
              ),
            if (p.items.length < p.total)
              Center(
                child: AppButton(
                  label: 'Show more',
                  variant: AppButtonVariant.secondary,
                  onPressed: () => setState(() => _limit += 20),
                ),
              ),
          ]);
        },
      ),
    ]);
  }
}

class _NotificationTile extends StatelessWidget {
  final AppNotification notification;
  final VoidCallback onOpen;
  final VoidCallback onDelete;
  const _NotificationTile({
    super.key,
    required this.notification,
    required this.onOpen,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final n = notification;
    final unread = !n.isRead;
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: Gaps.md, vertical: Gaps.sm),
      onTap: onOpen,
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Icon(notificationIcon(n.kind),
              color: unread ? context.colors.primary : context.colors.onSurfaceVariant),
        ),
        const SizedBox(width: Gaps.md),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SizedBox(height: 6),
            Row(children: [
              if (unread)
                Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.only(right: 6),
                  decoration: BoxDecoration(color: context.colors.primary, shape: BoxShape.circle),
                ),
              Expanded(
                child: Text(n.title,
                    style: context.text.titleSmall
                        ?.copyWith(fontWeight: unread ? FontWeight.w700 : FontWeight.w500)),
              ),
              Text(formatRelative(n.createdAt),
                  style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant)),
            ]),
            const SizedBox(height: 2),
            Text(n.body,
                style: context.text.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant)),
            const SizedBox(height: 6),
          ]),
        ),
        IconButton(
          tooltip: 'Delete notification',
          icon: const Icon(Icons.delete_outline),
          onPressed: onDelete,
        ),
      ]),
    );
  }
}
