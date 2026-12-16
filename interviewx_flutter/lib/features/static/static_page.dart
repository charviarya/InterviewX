import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../landing/public_layout.dart';

class PageSection {
  final String heading;
  final String body;
  const PageSection(this.heading, this.body);
}

/// Simple long-form page (About, Privacy, Terms, Contact) inside the public layout.
class StaticPage extends StatelessWidget {
  final String title;
  final String? intro;
  final List<PageSection> sections;
  final List<Widget> extra;

  const StaticPage({
    super.key,
    required this.title,
    this.intro,
    this.sections = const [],
    this.extra = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PublicNavBar(links: [
        NavLink('Home', () => context.go('/')),
      ]),
      body: SingleChildScrollView(
        child: Column(children: [
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: context.pagePadding, vertical: Gaps.xxl),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title,
                      style: context.text.displaySmall
                          ?.copyWith(fontWeight: FontWeight.w800)),
                  if (intro != null) ...[
                    const SizedBox(height: Gaps.md),
                    Text(intro!,
                        style: context.text.titleMedium?.copyWith(
                            color: context.colors.onSurfaceVariant,
                            fontWeight: FontWeight.w400)),
                  ],
                  for (final s in sections) ...[
                    const SizedBox(height: Gaps.xl),
                    Text(s.heading, style: context.text.titleLarge),
                    const SizedBox(height: Gaps.sm),
                    Text(s.body, style: context.text.bodyLarge?.copyWith(height: 1.55)),
                  ],
                  ...extra,
                ]),
              ),
            ),
          ),
          const PublicFooter(),
        ]),
      ),
    );
  }
}
