import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/errors/error_text.dart';
import '../../core/format.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/charts/bar_charts.dart';
import '../../design_system/charts/progress_line_chart.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_card.dart';
import '../../design_system/widgets/page_scaffold.dart';
import '../../design_system/widgets/section_header.dart';
import '../../design_system/widgets/stat_card.dart';
import '../../design_system/widgets/state_views.dart';
import '../../state/analytics_state.dart';

String rangeLabel(AnalyticsRange r) => switch (r) {
      AnalyticsRange.days7 => 'Last 7 days',
      AnalyticsRange.days30 => 'Last 30 days',
      AnalyticsRange.days90 => 'Last 90 days',
      AnalyticsRange.allTime => 'All time',
    };

/// Performance analytics: every number comes from the user's own stored
/// interviews and answer scores, for the chosen period.
class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final range = ref.watch(analyticsRangeProvider);
    final data = ref.watch(analyticsProvider);
    return PageBody(children: [
      Text('Analytics',
          style: context.text.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: Gaps.xs),
      Text('How your practice is going, calculated from your own interviews.',
          style: context.text.bodyLarge?.copyWith(color: context.colors.onSurfaceVariant)),
      const SizedBox(height: Gaps.lg),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SegmentedButton<AnalyticsRange>(
          showSelectedIcon: false,
          segments: [
            for (final r in AnalyticsRange.values)
              ButtonSegment(value: r, label: Text(rangeLabel(r))),
          ],
          selected: {range},
          onSelectionChanged: (s) => ref.read(analyticsRangeProvider.notifier).select(s.first),
        ),
      ),
      const SizedBox(height: Gaps.lg),
      data.when(
        loading: () => const Padding(
            padding: EdgeInsets.all(Gaps.xl), child: LoadingState(message: 'Loading analytics')),
        error: (e, _) => ErrorState(
            message: friendlyError(e), onRetry: () => ref.invalidate(analyticsProvider)),
        data: (d) => d == null ? const SizedBox.shrink() : _Body(data: d, range: range),
      ),
    ]);
  }
}

class _Body extends StatelessWidget {
  final AnalyticsData data;
  final AnalyticsRange range;
  const _Body({required this.data, required this.range});

  @override
  Widget build(BuildContext context) {
    final d = data;
    if (d.interviewsStarted == 0 && d.answersEvaluated == 0) {
      return EmptyState(
        icon: Icons.insights_outlined,
        title: range == AnalyticsRange.allTime
            ? 'No practice recorded yet'
            : 'No practice in this period',
        message: range == AnalyticsRange.allTime
            ? 'Finish an interview and score its answers to see your analytics here.'
            : 'Try a longer period, or start an interview.',
        actionLabel: 'Start an interview',
        onAction: () => context.go('/app/interview/new'),
      );
    }

    final cards = <Widget>[
      StatCard(
          icon: Icons.emoji_events_outlined,
          label: 'Overall interview score',
          value: formatScore(d.averageInterviewScore),
          hint: d.scoredInterviews == 0
              ? 'No scored interviews yet'
              : '${d.scoredInterviews} scored interview${d.scoredInterviews == 1 ? '' : 's'}'),
      StatCard(
          icon: Icons.quiz_outlined,
          label: 'Average answer score',
          value: formatScore(d.averageAnswerScore),
          hint: '${d.answersEvaluated} scored answer${d.answersEvaluated == 1 ? '' : 's'}'),
      StatCard(
          icon: Icons.memory,
          label: 'Technical performance',
          value: formatScore(d.technicalScore),
          hint: d.technicalAnswers == 0 ? 'No technical answers' : '${d.technicalAnswers} answers'),
      StatCard(
          icon: Icons.groups_outlined,
          label: 'HR performance',
          value: formatScore(d.hrScore),
          hint: d.hrAnswers == 0 ? 'No HR answers' : '${d.hrAnswers} answers'),
      StatCard(
          icon: Icons.record_voice_over_outlined,
          label: 'Communication in answers',
          value: formatScore(d.communicationScore),
          hint: 'Structure and wording'),
      StatCard(
          icon: Icons.task_alt,
          label: 'Completion rate',
          value: d.completionRate == null ? '-' : '${d.completionRate!.round()}%',
          hint: '${d.interviewsCompleted} of ${d.interviewsStarted} finished'),
      StatCard(
          icon: Icons.timer_outlined,
          label: 'Practice time',
          value: formatDuration(d.practiceSeconds),
          hint: '${d.questionsAnswered} questions answered'),
    ];

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      LayoutBuilder(builder: (context, box) {
        final cols = box.maxWidth >= 900 ? 4 : (box.maxWidth >= 560 ? 3 : 2);
        final w = (box.maxWidth - (cols - 1) * Gaps.md) / cols;
        return Wrap(spacing: Gaps.md, runSpacing: Gaps.md, children: [
          for (final c in cards) SizedBox(width: w, child: c),
        ]);
      }),
      const SizedBox(height: Gaps.sm),
      _SourceNote(data: d),
      const SizedBox(height: Gaps.lg),
      _ChartGrid(children: [
        _ChartCard(
          title: 'Performance over time',
          subtitle: 'Score of each scored interview',
          empty: d.performance.length < 2 ? 'Score at least two interviews to see a trend.' : null,
          child: ProgressLineChart(points: d.performance),
        ),
        _ChartCard(
          title: 'Score distribution',
          subtitle: 'How many answers fell in each score band',
          empty: d.answersEvaluated == 0 ? 'No scored answers yet.' : null,
          child: ValueBarChart(
            bars: [for (final b in d.scoreDistribution) BarDatum(b.label, b.count.toDouble())],
            unit: ' answers',
          ),
        ),
        _ChartCard(
          title: 'Technical vs HR',
          subtitle: 'Average answer score by interview side',
          empty: d.technicalScore == null && d.hrScore == null
              ? 'Answer some technical and HR questions to compare them.'
              : null,
          child: ValueBarChart(
            maxY: 100,
            bars: [
              BarDatum('Technical', d.technicalScore ?? 0, color: context.colors.primary),
              BarDatum('HR', d.hrScore ?? 0, color: context.palette.info),
            ],
          ),
        ),
        _ChartCard(
          title: d.activityUnit == 'day' ? 'Daily practice activity' : 'Weekly practice activity',
          subtitle: 'Minutes spent practising',
          empty: d.activity.every((p) => p.practiceMinutes == 0) ? 'No practice time in this period.' : null,
          child: ValueBarChart(
            bars: [for (final p in d.activity) BarDatum(p.label, p.practiceMinutes.toDouble())],
            unit: ' min',
          ),
        ),
      ]),
      const SizedBox(height: Gaps.md),
      AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SectionHeader(
              title: 'Topic-wise performance',
              subtitle: 'Average answer score per topic, weakest first'),
          const SizedBox(height: Gaps.md),
          if (d.topics.isEmpty)
            const _Hint('Topics appear once you have scored answers.')
          else
            TopicBars(topics: d.topics),
        ]),
      ),
      const SizedBox(height: Gaps.md),
      LayoutBuilder(builder: (context, box) {
        final two = box.maxWidth >= 700;
        final weakest = _TopicList(
            title: 'Weakest topics', icon: Icons.trending_down, topics: d.weakestTopics, tone: context.colors.error);
        final strongest = _TopicList(
            title: 'Strongest topics', icon: Icons.trending_up, topics: d.strongestTopics, tone: context.palette.success);
        return two
            ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: weakest),
                const SizedBox(width: Gaps.md),
                Expanded(child: strongest),
              ])
            : Column(children: [weakest, const SizedBox(height: Gaps.md), strongest]);
      }),
      const SizedBox(height: Gaps.lg),
      Text(
        'Communication feedback describes the structure and wording of your written or '
        'transcribed answers. It does not measure confidence, personality or honesty.',
        style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant),
      ),
    ]);
  }
}

class _SourceNote extends StatelessWidget {
  final AnalyticsData data;
  const _SourceNote({required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.answersEvaluated == 0) return const SizedBox.shrink();
    final parts = [
      if (data.aiScoredAnswers > 0) '${data.aiScoredAnswers} scored by an AI model',
      if (data.calculatedAnswers > 0) '${data.calculatedAnswers} scored by built-in rules',
      if (data.demoAnswers > 0) '${data.demoAnswers} are demo sample data',
    ];
    return Text('Answer scores: ${parts.join(', ')}.',
        style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant));
  }
}

class _ChartGrid extends StatelessWidget {
  final List<Widget> children;
  const _ChartGrid({required this.children});

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final two = box.maxWidth >= 820;
        final w = two ? (box.maxWidth - Gaps.md) / 2 : box.maxWidth;
        return Wrap(spacing: Gaps.md, runSpacing: Gaps.md, children: [
          for (final c in children) SizedBox(width: w, child: c),
        ]);
      });
}

class _ChartCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? empty;
  final Widget child;
  const _ChartCard({required this.title, required this.subtitle, this.empty, required this.child});

  @override
  Widget build(BuildContext context) => AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SectionHeader(title: title, subtitle: subtitle),
          const SizedBox(height: Gaps.md),
          if (empty != null)
            SizedBox(height: 120, child: Center(child: _Hint(empty!)))
          else
            child,
        ]),
      );
}

class _Hint extends StatelessWidget {
  final String text;
  const _Hint(this.text);
  @override
  Widget build(BuildContext context) => Text(text,
      textAlign: TextAlign.center,
      style: context.text.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant));
}

class _TopicList extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<TopicStat> topics;
  final Color tone;
  const _TopicList({required this.title, required this.icon, required this.topics, required this.tone});

  @override
  Widget build(BuildContext context) => AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(icon, color: tone, size: 20),
            const SizedBox(width: Gaps.sm),
            Text(title, style: context.text.titleMedium),
          ]),
          const SizedBox(height: Gaps.sm),
          if (topics.isEmpty)
            const _Hint('Needs scored answers on at least two topics.')
          else
            for (final t in topics)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(children: [
                  Expanded(child: Text(t.topic, overflow: TextOverflow.ellipsis)),
                  Text('${t.averageScore.round()}/100',
                      style: context.text.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                ]),
              ),
        ]),
      );
}
