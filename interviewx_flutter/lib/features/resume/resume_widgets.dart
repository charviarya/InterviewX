import 'package:flutter/material.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/status_chip.dart';

/// Wrapping chips for short items such as skills.
class ChipWrap extends StatelessWidget {
  final List<String> items;
  final StatusTone tone;
  const ChipWrap({super.key, required this.items, this.tone = StatusTone.info});

  @override
  Widget build(BuildContext context) => Wrap(
        spacing: Gaps.sm,
        runSpacing: Gaps.sm,
        children: [for (final i in items) StatusChip(label: i, tone: tone)],
      );
}

/// A simple bulleted list of sentences.
class Bullets extends StatelessWidget {
  final List<String> items;
  const Bullets({super.key, required this.items});

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final i in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Padding(
                  padding: const EdgeInsets.only(top: 7, right: 10),
                  child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                          color: context.colors.primary, shape: BoxShape.circle)),
                ),
                Expanded(child: SelectableText(i, style: context.text.bodyMedium)),
              ]),
            ),
        ],
      );
}

/// A titled block inside a report card; hidden when there is nothing to show.
class ReportBlock extends StatelessWidget {
  final String title;
  final Widget child;
  const ReportBlock({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: Gaps.lg),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title,
              style: context.text.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: Gaps.sm),
          child,
        ]),
      );
}

/// Says who wrote an analysis, so rule-based and AI results are never mixed up.
class SourceChip extends StatelessWidget {
  final ContentSource source;
  final String? model;
  const SourceChip({super.key, required this.source, this.model});

  @override
  Widget build(BuildContext context) => switch (source) {
        ContentSource.ai => StatusChip(
            label: model == null ? 'Written by AI' : 'Written by AI ($model)',
            tone: StatusTone.info,
            icon: Icons.auto_awesome),
        _ => const StatusChip(
            label: 'Calculated by rules, not AI',
            tone: StatusTone.neutral,
            icon: Icons.calculate_outlined),
      };
}

/// A 0-100 score as a number with a bar.
class ScoreBar extends StatelessWidget {
  final int score;
  final String label;
  const ScoreBar({super.key, required this.score, required this.label});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final color = score >= 70 ? p.success : (score >= 45 ? p.warning : context.colors.error);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        Text('$score',
            style: context.text.displaySmall
                ?.copyWith(fontWeight: FontWeight.w800, color: color)),
        const SizedBox(width: 6),
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text('/ 100', style: context.text.bodyMedium),
        ),
      ]),
      const SizedBox(height: 4),
      ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: LinearProgressIndicator(
            value: score / 100,
            minHeight: 8,
            color: color,
            backgroundColor: context.colors.surfaceContainerHighest),
      ),
      const SizedBox(height: 4),
      Text(label,
          style: context.text.bodySmall
              ?.copyWith(color: context.colors.onSurfaceVariant)),
    ]);
  }
}
