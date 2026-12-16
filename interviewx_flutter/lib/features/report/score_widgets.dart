import 'package:flutter/material.dart';

import '../../core/constants/rubric.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';

Color scoreColor(BuildContext context, double score) {
  final p = context.palette;
  return switch (scoreBand(score)) {
    ScoreBand.strong => p.success,
    ScoreBand.solid => p.info,
    ScoreBand.partial => p.warning,
    ScoreBand.weak => context.colors.error,
  };
}

/// Large circular score with its band underneath.
class ScoreRing extends StatelessWidget {
  final double score;
  final double size;
  const ScoreRing({super.key, required this.score, this.size = 132});

  @override
  Widget build(BuildContext context) {
    final color = scoreColor(context, score);
    return Semantics(
      label: 'Overall score ${score.round()} out of 100, ${scoreBand(score).label}',
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(alignment: Alignment.center, children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: (score / 100).clamp(0.0, 1.0),
              strokeWidth: size / 12,
              strokeCap: StrokeCap.round,
              color: color,
              backgroundColor: context.colors.outlineVariant.withValues(alpha: 0.5),
            ),
          ),
          Column(mainAxisSize: MainAxisSize.min, children: [
            Text(score.toStringAsFixed(score == score.roundToDouble() ? 0 : 1),
                style: context.text.displaySmall?.copyWith(fontWeight: FontWeight.w700)),
            Text(scoreBand(score).label,
                style: context.text.labelMedium?.copyWith(color: color)),
          ]),
        ]),
      ),
    );
  }
}

/// A labelled horizontal bar for a 0-100 score.
class ScoreBar extends StatelessWidget {
  final String label;
  final double score;
  final String? caption;
  const ScoreBar({super.key, required this.label, required this.score, this.caption});

  @override
  Widget build(BuildContext context) {
    final color = scoreColor(context, score);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Semantics(
        label: '$label ${score.round()} out of 100',
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(label, style: context.text.bodyMedium)),
            Text('${score.round()}',
                style: context.text.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
          ]),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: (score / 100).clamp(0.0, 1.0),
              minHeight: 8,
              color: color,
              backgroundColor: context.colors.outlineVariant.withValues(alpha: 0.5),
            ),
          ),
          if (caption != null)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(caption!,
                  style: context.text.bodySmall
                      ?.copyWith(color: context.colors.onSurfaceVariant)),
            ),
        ]),
      ),
    );
  }
}

/// Small rounded score used in lists.
class ScoreBadge extends StatelessWidget {
  final double score;
  const ScoreBadge({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    final color = scoreColor(context, score);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(Radii.md),
      ),
      child: Text('${score.round()}/100',
          style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 13)),
    );
  }
}
