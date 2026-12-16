import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../app_theme.dart';
import '../tokens.dart';

/// One bar: a label under it and a value that sets its height.
class BarDatum {
  final String label;
  final double value;
  final Color? color;
  const BarDatum(this.label, this.value, {this.color});
}

/// Vertical bar chart. [maxY] fixes the scale (for example 100 for scores);
/// without it the scale follows the largest bar. [unit] is added to tooltips.
class ValueBarChart extends StatelessWidget {
  final List<BarDatum> bars;
  final double? maxY;
  final String unit;
  final double height;
  const ValueBarChart({
    super.key,
    required this.bars,
    this.maxY,
    this.unit = '',
    this.height = 200,
  });

  @override
  Widget build(BuildContext context) {
    final labelStyle =
        TextStyle(fontSize: 11, color: context.colors.onSurfaceVariant);
    final top = maxY ??
        () {
          final m = bars.fold<double>(0, (a, b) => b.value > a ? b.value : a);
          return m <= 0 ? 4.0 : (m * 1.2).ceilToDouble();
        }();
    final step = bars.length > 10 ? (bars.length / 6).ceil() : 1;
    final interval = (top / 4).clamp(1, 1000).toDouble();
    final narrow = bars.length > 12;

    return SizedBox(
      height: height,
      child: BarChart(
        BarChartData(
          minY: 0,
          maxY: top,
          alignment: BarChartAlignment.spaceAround,
          gridData: FlGridData(
            drawVerticalLine: false,
            horizontalInterval: interval,
            getDrawingHorizontalLine: (_) => FlLine(
                color: context.colors.outlineVariant.withValues(alpha: 0.6),
                strokeWidth: 1),
          ),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 32,
                interval: interval,
                getTitlesWidget: (v, meta) =>
                    Text(v.round().toString(), style: labelStyle),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                getTitlesWidget: (v, meta) {
                  final i = v.toInt();
                  if (i < 0 || i >= bars.length || i % step != 0) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(bars[i].label, style: labelStyle),
                  );
                },
              ),
            ),
          ),
          barTouchData: BarTouchData(
            touchTooltipData: BarTouchTooltipData(
              getTooltipItem: (group, _, rod, _) => BarTooltipItem(
                '${bars[group.x].label}\n${_fmt(rod.toY)}$unit',
                TextStyle(
                    color: context.colors.onSurface,
                    fontWeight: FontWeight.w600,
                    fontSize: 12),
              ),
            ),
          ),
          barGroups: [
            for (var i = 0; i < bars.length; i++)
              BarChartGroupData(x: i, barRods: [
                BarChartRodData(
                  toY: bars[i].value,
                  width: narrow ? 8 : 22,
                  color: bars[i].color ?? context.colors.primary,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                ),
              ]),
          ],
        ),
      ),
    );
  }

  static String _fmt(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);
}

/// Horizontal bars for 0-100 topic averages: easy to read with long names.
class TopicBars extends StatelessWidget {
  final List<TopicStat> topics;
  const TopicBars({super.key, required this.topics});

  Color _color(BuildContext context, double score) {
    final p = context.palette;
    if (score >= 75) return p.success;
    if (score >= 50) return p.warning;
    return context.colors.error;
  }

  @override
  Widget build(BuildContext context) => Column(
        children: [
          for (final t in topics)
            Padding(
              padding: const EdgeInsets.only(bottom: Gaps.sm + 2),
              child: Semantics(
                label:
                    '${t.topic}: average ${t.averageScore.round()} out of 100, ${t.answerCount} answers',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Expanded(
                          child: Text(t.topic,
                              overflow: TextOverflow.ellipsis,
                              style: context.text.bodyMedium)),
                      Text(
                          '${t.averageScore.round()}  ·  ${t.answerCount} answer${t.answerCount == 1 ? '' : 's'}',
                          style: context.text.bodySmall?.copyWith(
                              color: context.colors.onSurfaceVariant)),
                    ]),
                    const SizedBox(height: 4),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: (t.averageScore / 100).clamp(0, 1),
                        minHeight: 8,
                        color: _color(context, t.averageScore),
                        backgroundColor: context.colors.surfaceContainerHighest,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      );
}
