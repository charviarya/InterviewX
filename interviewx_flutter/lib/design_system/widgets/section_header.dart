import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../tokens.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? trailing;
  const SectionHeader(
      {super.key, required this.title, this.subtitle, this.trailing});

  @override
  Widget build(BuildContext context) => Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.text.titleMedium),
                if (subtitle != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(subtitle!,
                        style: context.text.bodySmall?.copyWith(
                            color: context.colors.onSurfaceVariant)),
                  ),
              ],
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: Gaps.sm), trailing!],
        ],
      );
}
