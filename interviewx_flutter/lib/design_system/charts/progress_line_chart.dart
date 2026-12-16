import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../app_theme.dart';

/// Line chart of 0-100 scores. Periods without a score leave a gap instead of
/// drawing a misleading zero.
class ProgressLineChart extends StatelessWidget {
  final List<ProgressPoint> points;
  final double height;
  const ProgressLineChart({super.key, required this.points, this.height = 220});

  @override
  Widget build(BuildContext context) {
    final color = context.colors.primary;
    final grid = context.colors.outlineVariant;
    final labelStyle = TextStyle(
        fontSize: 11, color: context.colors.onSurfaceVariant);

    final spots = [
      for (var i = 0; i < points.length; i++)
        points[i].averageScore == null
            ? FlSpot.nullSpot
            : FlSpot(i.toDouble(), points[i].averageScore!),
    ];
    final step = points.length > 8 ? (points.length / 6).ceil() : 1;

    return SizedBox(
      height: height,
      child: LineChart(
        LineChartData(
          minY: 0,
          maxY: 100,
          minX: 0,
          maxX: (points.length - 1).clamp(1, 1000).toDouble(),
          gridData: FlGridData(
            drawVerticalLine: false,
            horizontalInterval: 25,
            getDrawingHorizontalLine: (_) =>
                FlLine(color: grid.withValues(alpha: 0.6), strokeWidth: 1),
          ),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 25,
                reservedSize: 32,
                getTitlesWidget: (v, meta) =>
                    Text(v.toInt().toString(), style: labelStyle),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                reservedSize: 28,
                getTitlesWidget: (v, meta) {
                  final i = v.toInt();
                  if (i < 0 || i >= points.length || i % step != 0) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(points[i].label, style: labelStyle),
                  );
                },
              ),
            ),
          ),
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              getTooltipItems: (spots) => [
                for (final s in spots)
                  LineTooltipItem(
                    '${points[s.x.toInt()].label}\n'
                    'Score ${s.y.toStringAsFixed(0)}  ·  '
                    '${points[s.x.toInt()].interviewCount} interview'
                    '${points[s.x.toInt()].interviewCount == 1 ? '' : 's'}',
                    TextStyle(
                        color: context.colors.onSurface,
                        fontWeight: FontWeight.w600,
                        fontSize: 12),
                  ),
              ],
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              curveSmoothness: 0.25,
              preventCurveOverShooting: true,
              color: color,
              barWidth: 3,
              dotData: const FlDotData(show: true),
              belowBarData: BarAreaData(
                show: true,
                color: color.withValues(alpha: 0.12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
