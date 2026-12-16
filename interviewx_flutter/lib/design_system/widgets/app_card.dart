import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../tokens.dart';

/// Rounded surface used for every panel. Optionally tappable or highlighted
/// with the subtle brand gradient.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final bool gradient;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(Gaps.lg),
    this.onTap,
    this.gradient = false,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(Radii.lg);
    final palette = context.palette;
    final content = Padding(padding: padding, child: child);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: gradient
            ? BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    palette.gradientStart.withValues(alpha: 0.16),
                    palette.gradientEnd.withValues(alpha: 0.06),
                  ],
                ),
              )
            : null,
        child: onTap == null
            ? content
            : InkWell(borderRadius: radius, onTap: onTap, child: content),
      ),
    );
  }
}
