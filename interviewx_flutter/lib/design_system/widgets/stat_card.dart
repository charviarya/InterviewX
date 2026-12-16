import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../tokens.dart';
import 'app_card.dart';

/// Single headline number with an icon and a hint line.
class StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String? hint;

  const StatCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(Gaps.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(icon, size: 18, color: context.colors.primary),
            const SizedBox(width: Gaps.sm),
            Expanded(
              child: Text(label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.labelLarge
                      ?.copyWith(color: context.colors.onSurfaceVariant)),
            ),
          ]),
          const SizedBox(height: Gaps.sm),
          Text(value,
              style: context.text.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w700)),
          if (hint != null) ...[
            const SizedBox(height: 2),
            Text(hint!,
                style: context.text.bodySmall
                    ?.copyWith(color: context.colors.onSurfaceVariant)),
          ],
        ],
      ),
    );
  }
}
