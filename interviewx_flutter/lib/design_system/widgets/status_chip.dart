import 'package:flutter/material.dart';

import '../app_theme.dart';

enum StatusTone { success, warning, info, danger, neutral }

/// Small coloured pill for statuses ("Completed", "In progress", "Soon" ...).
class StatusChip extends StatelessWidget {
  final String label;
  final StatusTone tone;
  final IconData? icon;

  const StatusChip(
      {super.key, required this.label, this.tone = StatusTone.neutral, this.icon});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final c = context.colors;
    final color = switch (tone) {
      StatusTone.success => p.success,
      StatusTone.warning => p.warning,
      StatusTone.info => p.info,
      StatusTone.danger => c.error,
      StatusTone.neutral => c.onSurfaceVariant,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
        ],
        Text(label,
            style: TextStyle(
                color: color, fontSize: 12, fontWeight: FontWeight.w600)),
      ]),
    );
  }
}
