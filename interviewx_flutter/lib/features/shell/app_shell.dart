import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:interviewx_client/interviewx_client.dart' show UserRole;

import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/brand_logo.dart';
import '../../design_system/widgets/theme_toggle.dart';
import '../../state/auth_state.dart';
import '../../state/notification_state.dart';
import '../../state/profile_state.dart';
import '../notifications/notifications_screen.dart';

class _Destination {
  final String path;
  final String label;
  final IconData icon;

  /// Pages under this prefix keep the destination highlighted.
  final String prefix;
  const _Destination(this.path, this.label, this.icon, {String? prefix})
      : prefix = prefix ?? path;

  bool get isNotifications => path == '/app/notifications';

  bool matches(String location) => prefix == '/app'
      ? location == '/app'
      : location == prefix || location.startsWith('$prefix/');
}

const _destinations = [
  _Destination('/app', 'Dashboard', Icons.dashboard_outlined),
  _Destination('/app/interview/new', 'Interview', Icons.play_circle_outline,
      prefix: '/app/interview'),
  _Destination('/app/history', 'History', Icons.history),
  _Destination('/app/analytics', 'Analytics', Icons.insights_outlined),
  _Destination('/app/coach', 'Coach', Icons.school_outlined),
  _Destination('/app/questions', 'Question bank', Icons.quiz_outlined),
  _Destination('/app/resume', 'Resume', Icons.description_outlined),
  _Destination('/app/coding', 'Coding', Icons.code),
  _Destination('/app/notifications', 'Notifications', Icons.notifications_outlined),
  _Destination('/app/profile', 'Profile', Icons.person_outline),
  _Destination('/app/settings', 'Settings', Icons.tune),
  _Destination('/app/security', 'Security', Icons.lock_outline),
  _Destination('/app/admin', 'Admin', Icons.admin_panel_settings_outlined),
];

/// The destinations this user can see. The Admin page is listed only for
/// administrators; the server enforces the role on every call regardless.
List<_Destination> _visible(bool isAdmin) => [
      for (final d in _destinations)
        if (isAdmin || d.path != '/app/admin') d
    ];

/// Destinations shown directly in the bottom bar on narrow screens; the rest
/// are under "More".
const _primaryCount = 4;

/// Responsive frame for signed-in pages: a scrolling sidebar on wide screens
/// and a bottom bar with a "More" sheet on narrow ones.
class AppShell extends ConsumerWidget {
  final String location;
  final Widget child;
  const AppShell({super.key, required this.location, required this.child});

  int _index(List<_Destination> list) {
    final i = list.indexWhere((d) => d.matches(location));
    return i < 0 ? 0 : i;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = MediaQuery.sizeOf(context).width;
    final wide = width >= 840;
    final profile = ref.watch(profileProvider).asData?.value?.profile;
    final unread = ref.watch(unreadCountProvider);
    final dests = _visible(profile?.role == UserRole.admin);
    final index = _index(dests);

    final signOut = IconButton(
      tooltip: 'Sign out',
      icon: const Icon(Icons.logout),
      onPressed: () => ref.read(authProvider.notifier).signOut(),
    );

    if (wide) {
      final extended = width >= 1100;
      return Scaffold(
        body: Row(
          children: [
            _Sidebar(
              destinations: dests,
              extended: extended,
              selected: index,
              unread: unread,
              profileName: extended ? profile?.fullName : null,
              footer: [const ThemeToggleButton(), signOut],
              onSelect: (i) => context.go(dests[i].path),
            ),
            const VerticalDivider(width: 1),
            Expanded(child: child),
          ],
        ),
      );
    }

    final selected = index;
    return Scaffold(
      appBar: AppBar(
        title: const FittedBox(
            fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: BrandLogo()),
        actions: [const NotificationBell(), const ThemeToggleButton(), signOut],
      ),
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected < _primaryCount ? selected : _primaryCount,
        onDestinationSelected: (i) {
          if (i < _primaryCount) {
            context.go(dests[i].path);
          } else {
            _showMore(context, dests, selected, unread);
          }
        },
        destinations: [
          for (final d in dests.take(_primaryCount))
            NavigationDestination(icon: Icon(d.icon), label: d.label),
          const NavigationDestination(icon: Icon(Icons.more_horiz), label: 'More'),
        ],
      ),
    );
  }

  void _showMore(BuildContext context, List<_Destination> dests, int selected, int unread) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheet) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.8),
          child: ListView(
            shrinkWrap: true,
            children: [
              for (var i = _primaryCount; i < dests.length; i++)
                ListTile(
                  selected: i == selected,
                  leading: _icon(dests[i], unread),
                  title: Text(dests[i].label),
                  onTap: () {
                    Navigator.pop(sheet);
                    context.go(dests[i].path);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _icon(_Destination d, int unread) => d.isNotifications
    ? Badge(
        isLabelVisible: unread > 0,
        label: Text(unread > 99 ? '99+' : '$unread'),
        child: Icon(d.icon),
      )
    : Icon(d.icon);

/// Wide-screen navigation. Unlike a navigation rail it scrolls, so every
/// destination stays reachable in a short window.
class _Sidebar extends StatelessWidget {
  final List<_Destination> destinations;
  final bool extended;
  final int selected;
  final int unread;
  final String? profileName;
  final List<Widget> footer;
  final ValueChanged<int> onSelect;
  const _Sidebar({
    required this.destinations,
    required this.extended,
    required this.selected,
    required this.unread,
    required this.profileName,
    required this.footer,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: extended ? 232 : 76,
      color: context.colors.surface,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: Gaps.md),
            child: FittedBox(fit: BoxFit.scaleDown, child: BrandLogo(compact: !extended)),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: Gaps.sm),
              children: [
                for (var i = 0; i < destinations.length; i++)
                  _NavItem(
                    destination: destinations[i],
                    selected: i == selected,
                    extended: extended,
                    unread: unread,
                    onTap: () => onSelect(i),
                  ),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: Gaps.sm),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              if (profileName != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: Gaps.xs, left: Gaps.sm, right: Gaps.sm),
                  child: Text(profileName!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.labelMedium),
                ),
              ...footer,
            ]),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final _Destination destination;
  final bool selected;
  final bool extended;
  final int unread;
  final VoidCallback onTap;
  const _NavItem({
    required this.destination,
    required this.selected,
    required this.extended,
    required this.unread,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = selected ? colors.primary : colors.onSurfaceVariant;
    final tile = Semantics(
      button: true,
      selected: selected,
      label: destination.label,
      excludeSemantics: true,
      child: Material(
        color: selected ? colors.primary.withValues(alpha: 0.12) : Colors.transparent,
        borderRadius: BorderRadius.circular(Radii.md),
        child: InkWell(
          borderRadius: BorderRadius.circular(Radii.md),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: extended ? Gaps.md : 0, vertical: 12),
            child: Row(
              mainAxisAlignment:
                  extended ? MainAxisAlignment.start : MainAxisAlignment.center,
              children: [
                IconTheme(
                    data: IconThemeData(color: color, size: 22),
                    child: _icon(destination, unread)),
                if (extended) ...[
                  const SizedBox(width: Gaps.md),
                  Expanded(
                    child: Text(destination.label,
                        overflow: TextOverflow.ellipsis,
                        style: context.text.bodyMedium?.copyWith(
                            color: color,
                            fontWeight: selected ? FontWeight.w600 : FontWeight.w500)),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: extended ? tile : Tooltip(message: destination.label, child: tile),
    );
  }
}
