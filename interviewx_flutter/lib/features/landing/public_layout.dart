import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/api/client.dart';
import '../../core/config/site_config.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_button.dart';
import '../../design_system/widgets/brand_logo.dart';
import '../../design_system/widgets/theme_toggle.dart';
import '../../state/auth_state.dart';

class NavLink {
  final String label;
  final VoidCallback onTap;
  const NavLink(this.label, this.onTap);
}

/// Top navigation of every public page.
class PublicNavBar extends ConsumerWidget implements PreferredSizeWidget {
  final List<NavLink> links;
  const PublicNavBar({super.key, required this.links});

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(authProvider); // rebuild when signing in or out
    final signedIn = client.auth.isAuthenticated;
    final narrow = context.screenWidth < 860;
    return Material(
      color: context.colors.surface.withValues(alpha: 0.96),
      child: Container(
        height: 64,
        padding: EdgeInsets.symmetric(horizontal: context.pagePadding),
        decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: context.colors.outlineVariant))),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Row(children: [
              InkWell(
                onTap: () => context.go('/'),
                borderRadius: BorderRadius.circular(8),
                child: const BrandLogo(),
              ),
              const Spacer(),
              if (!narrow)
                for (final l in links)
                  TextButton(onPressed: l.onTap, child: Text(l.label)),
              const SizedBox(width: Gaps.sm),
              const ThemeToggleButton(),
              if (!signedIn && !narrow)
                TextButton(
                    onPressed: () => context.go('/login'),
                    child: const Text('Login')),
              const SizedBox(width: Gaps.xs),
              AppButton(
                label: signedIn ? 'Open app' : 'Get Started',
                onPressed: () => context.go(signedIn ? '/app' : '/login'),
              ),
              if (narrow)
                PopupMenuButton<int>(
                  tooltip: 'Menu',
                  icon: const Icon(Icons.menu),
                  onSelected: (i) =>
                      i < links.length ? links[i].onTap() : context.go('/login'),
                  itemBuilder: (_) => [
                    for (var i = 0; i < links.length; i++)
                      PopupMenuItem(value: i, child: Text(links[i].label)),
                    if (!signedIn)
                      PopupMenuItem(
                          value: links.length, child: const Text('Login')),
                  ],
                ),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Footer shared by all public pages. Social links appear only when they have
/// been configured at build time (see SiteConfig); nothing points nowhere.
class PublicFooter extends StatelessWidget {
  const PublicFooter({super.key});

  Future<void> _open(String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final socials = <(IconData, String, String)>[
      if (SiteConfig.githubUrl.isNotEmpty)
        (Icons.code, 'GitHub', SiteConfig.githubUrl),
      if (SiteConfig.linkedinUrl.isNotEmpty)
        (Icons.work_outline, 'LinkedIn', SiteConfig.linkedinUrl),
      if (SiteConfig.xUrl.isNotEmpty)
        (Icons.alternate_email, 'X', SiteConfig.xUrl),
    ];
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
          horizontal: context.pagePadding, vertical: Gaps.xl),
      decoration: BoxDecoration(
          border: Border(top: BorderSide(color: context.colors.outlineVariant))),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Wrap(
              spacing: Gaps.lg,
              runSpacing: Gaps.md,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const BrandLogo(),
                for (final l in const [
                  ('About', '/about'),
                  ('Contact', '/contact'),
                  ('Privacy Policy', '/privacy'),
                  ('Terms and Conditions', '/terms'),
                ])
                  TextButton(
                      onPressed: () => context.go(l.$2), child: Text(l.$1)),
                for (final s in socials)
                  IconButton(
                      tooltip: s.$2,
                      icon: Icon(s.$1),
                      onPressed: () => _open(s.$3)),
              ],
            ),
            const SizedBox(height: Gaps.md),
            Text(
              '© ${DateTime.now().year} InterviewX. AI feedback is practice guidance, '
              'not a prediction of hiring outcomes.',
              style: context.text.bodySmall
                  ?.copyWith(color: context.colors.onSurfaceVariant),
            ),
          ]),
        ),
      ),
    );
  }
}
