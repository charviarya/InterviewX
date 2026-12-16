import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/constants/labels.dart';
import '../../core/errors/error_text.dart';
import '../../core/format.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/charts/progress_line_chart.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_card.dart';
import '../../design_system/widgets/page_scaffold.dart';
import '../../design_system/widgets/section_header.dart';
import '../../design_system/widgets/stat_card.dart';
import '../../design_system/widgets/state_views.dart';
import '../../design_system/widgets/status_chip.dart';
import '../../state/dashboard_state.dart';
import '../../state/profile_state.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    final dash = ref.watch(dashboardProvider);

    if (profile.isLoading || dash.isLoading) {
      return const LoadingState(message: 'Loading your dashboard…');
    }
    final error = profile.error ?? dash.error;
    if (error != null) {
      return ErrorState(
        message: friendlyError(error),
        onRetry: () {
          ref.read(profileProvider.notifier).refresh();
          ref.invalidate(dashboardProvider);
        },
      );
    }
    final me = profile.asData?.value;
    final data = dash.asData?.value;
    if (me == null || data == null) return const SizedBox.shrink();

    final profileComplete =
        me.profile.targetRole != null && me.profile.experienceLevel != null;

    return RefreshIndicator(
      onRefresh: () async => ref.refresh(dashboardProvider.future),
      child: PageBody(children: [
        Text('Welcome back, ${me.profile.fullName}!',
            style: context.text.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: Gaps.xs),
        Text(
          data.stats.totalInterviews == 0
              ? "Let's get your first practice session going."
              : 'Here is how your practice is going.',
          style: context.text.bodyLarge
              ?.copyWith(color: context.colors.onSurfaceVariant),
        ),
        const SizedBox(height: Gaps.lg),
        if (!profileComplete) ...[
          const _OnboardingCard(),
          const SizedBox(height: Gaps.lg),
        ],
        _StatsGrid(stats: data.stats),
        const SizedBox(height: Gaps.lg),
        _TwoColumn(
          left: _PerformanceCard(data: data),
          right: const _QuickActions(),
        ),
        const SizedBox(height: Gaps.lg),
        _RecentInterviews(items: data.recentInterviews),
        const SizedBox(height: Gaps.lg),
        _TwoColumn(
          left: _Recommended(items: data.recommendations),
          right: _RecentActivity(items: data.recentActivity),
        ),
      ]),
    );
  }
}

class _TwoColumn extends StatelessWidget {
  final Widget left;
  final Widget right;
  const _TwoColumn({required this.left, required this.right});

  @override
  Widget build(BuildContext context) {
    if (context.screenWidth < 1000) {
      return Column(children: [left, const SizedBox(height: Gaps.lg), right]);
    }
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(flex: 3, child: left),
      const SizedBox(width: Gaps.lg),
      Expanded(flex: 2, child: right),
    ]);
  }
}

class _OnboardingCard extends StatelessWidget {
  const _OnboardingCard();

  @override
  Widget build(BuildContext context) => AppCard(
        gradient: true,
        onTap: () => context.go('/app/profile'),
        child: Row(children: [
          Icon(Icons.rocket_launch_outlined, color: context.colors.primary),
          const SizedBox(width: Gaps.md),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Finish setting up your profile', style: context.text.titleMedium),
              const SizedBox(height: 2),
              Text(
                  'Add your target role and experience level so interviews can be tailored to you.',
                  style: context.text.bodyMedium
                      ?.copyWith(color: context.colors.onSurfaceVariant)),
            ]),
          ),
          const Icon(Icons.chevron_right),
        ]),
      );
}

class _StatsGrid extends StatelessWidget {
  final DashboardStats stats;
  const _StatsGrid({required this.stats});

  @override
  Widget build(BuildContext context) {
    final cols = context.isMobile ? 2 : (context.isTablet ? 3 : 5);
    final cards = [
      StatCard(
          icon: Icons.event_note_outlined,
          label: 'Total Interviews',
          value: '${stats.totalInterviews}',
          hint: '${stats.completedInterviews} completed'),
      StatCard(
          icon: Icons.speed_outlined,
          label: 'Average Score',
          value: stats.averageScore == null ? '-' : formatScore(stats.averageScore),
          hint: stats.averageScore == null ? 'No scored interviews yet' : 'out of 100'),
      StatCard(
          icon: Icons.emoji_events_outlined,
          label: 'Best Performance',
          value: stats.bestScore == null ? '-' : formatScore(stats.bestScore),
          hint: stats.bestScore == null ? 'No scored interviews yet' : 'out of 100'),
      StatCard(
          icon: Icons.timer_outlined,
          label: 'Practice Hours',
          value: formatHours(stats.practiceSeconds),
          hint: formatDuration(stats.practiceSeconds)),
      StatCard(
          icon: Icons.question_answer_outlined,
          label: 'Questions Answered',
          value: '${stats.questionsAnswered}',
          hint: 'skipped ones not counted'),
    ];
    return LayoutBuilder(builder: (context, c) {
      const gap = Gaps.md;
      final w = (c.maxWidth - gap * (cols - 1)) / cols;
      return Wrap(spacing: gap, runSpacing: gap, children: [
        for (final card in cards) SizedBox(width: w, child: card),
      ]);
    });
  }
}

enum _Range { trend, weekly, monthly }

class _PerformanceCard extends StatefulWidget {
  final DashboardData data;
  const _PerformanceCard({required this.data});

  @override
  State<_PerformanceCard> createState() => _PerformanceCardState();
}

class _PerformanceCardState extends State<_PerformanceCard> {
  _Range _range = _Range.trend;

  @override
  Widget build(BuildContext context) {
    final points = switch (_range) {
      _Range.trend => widget.data.scoreTrend,
      _Range.weekly => widget.data.weeklyProgress,
      _Range.monthly => widget.data.monthlyProgress,
    };
    final hasScores = points.any((p) => p.averageScore != null);
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SectionHeader(
          title: 'Performance overview',
          subtitle: switch (_range) {
            _Range.trend => 'Score of each completed interview',
            _Range.weekly => 'Average score per week',
            _Range.monthly => 'Average score per month',
          },
        ),
        const SizedBox(height: Gaps.md),
        SegmentedButton<_Range>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(value: _Range.trend, label: Text('Score trend')),
            ButtonSegment(value: _Range.weekly, label: Text('Weekly')),
            ButtonSegment(value: _Range.monthly, label: Text('Monthly')),
          ],
          selected: {_range},
          onSelectionChanged: (s) => setState(() => _range = s.first),
        ),
        const SizedBox(height: Gaps.lg),
        if (hasScores)
          ProgressLineChart(points: points)
        else
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 220),
            child: const EmptyState(
              icon: Icons.show_chart,
              title: 'No scores to chart yet',
              message: 'Complete an interview and your results will appear here.',
            ),
          ),
      ]),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionHeader(title: 'Quick actions'),
        const SizedBox(height: Gaps.md),
        Padding(
          padding: const EdgeInsets.only(bottom: Gaps.sm),
          child: ListTile(
            dense: true,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Radii.md),
                side: BorderSide(color: context.colors.primary)),
            leading: Icon(Icons.play_circle_outline, color: context.colors.primary),
            title: const Text('Start New Interview'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/app/interview/new'),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: Gaps.sm),
          child: ListTile(
            dense: true,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Radii.md),
                side: BorderSide(color: context.colors.outlineVariant)),
            leading: const Icon(Icons.upload_file_outlined),
            title: const Text('Upload Resume'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/app/resume'),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: Gaps.sm),
          child: ListTile(
            dense: true,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Radii.md),
                side: BorderSide(color: context.colors.outlineVariant)),
            leading: const Icon(Icons.code),
            title: const Text('Practice Coding'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/app/coding'),
          ),
        ),
        ListTile(
          dense: true,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Radii.md),
              side: BorderSide(color: context.colors.outlineVariant)),
          leading: const Icon(Icons.bar_chart_outlined),
          title: const Text('View Analytics'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.go('/app/analytics'),
        ),
      ]),
    );
  }
}

class _RecentInterviews extends StatelessWidget {
  final List<InterviewSummary> items;
  const _RecentInterviews({required this.items});

  StatusTone _tone(SessionStatus s) => switch (s) {
        SessionStatus.completed => StatusTone.success,
        SessionStatus.inProgress || SessionStatus.paused => StatusTone.info,
        SessionStatus.abandoned => StatusTone.neutral,
      };

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionHeader(title: 'Recent interviews'),
        const SizedBox(height: Gaps.md),
        if (items.isEmpty)
          const EmptyState(
            icon: Icons.event_note_outlined,
            title: 'No interviews yet',
            message: 'Your completed and in-progress interviews will be listed here.',
          )
        else
          for (final i in items) ...[
            ListTile(
              contentPadding: EdgeInsets.zero,
              onTap: () => context.go('/app/interview/${i.id}'),
              title: Text(i.title, overflow: TextOverflow.ellipsis),
              subtitle: Text(
                  '${i.interviewType.label} · ${i.jobRole} · ${formatDate(i.startedAt)} · ${formatDuration(i.durationSeconds)}'),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                Text(formatScore(i.score), style: context.text.titleMedium),
                const SizedBox(width: Gaps.sm),
                StatusChip(label: i.status.label, tone: _tone(i.status)),
              ]),
            ),
            if (i != items.last) const Divider(),
          ],
      ]),
    );
  }
}

class _Recommended extends StatelessWidget {
  final List<LearningRecommendation> items;
  const _Recommended({required this.items});

  @override
  Widget build(BuildContext context) => AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SectionHeader(
              title: 'Recommended practice',
              subtitle: 'Based on your interview results'),
          const SizedBox(height: Gaps.md),
          if (items.isEmpty)
            const EmptyState(
              icon: Icons.lightbulb_outline,
              title: 'Nothing to recommend yet',
              message:
                  'Once you have completed an interview, weak areas and topics to practise will show up here.',
            )
          else
            for (final r in items)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.lightbulb_outline),
                title: Text(r.title),
                subtitle: Text(r.body),
                trailing: StatusChip(
                  label: switch (r.source) {
                    ContentSource.ai => 'AI',
                    ContentSource.questionBank => 'Question bank',
                    ContentSource.demo => 'Demo data',
                    ContentSource.computed => 'Calculated',
                  },
                  tone: r.source == ContentSource.demo
                      ? StatusTone.warning
                      : StatusTone.info,
                ),
              ),
        ]),
      );
}

class _RecentActivity extends StatelessWidget {
  final List<ActivityItem> items;
  const _RecentActivity({required this.items});

  @override
  Widget build(BuildContext context) => AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SectionHeader(title: 'Recent activity'),
          const SizedBox(height: Gaps.md),
          if (items.isEmpty)
            const EmptyState(
                icon: Icons.history,
                title: 'No activity yet',
                message: 'What you do in InterviewX will be listed here.')
          else
            for (final a in items)
              ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                leading: const Icon(Icons.circle, size: 8),
                title: Text(a.description),
                trailing: Text(formatRelative(a.occurredAt),
                    style: context.text.bodySmall
                        ?.copyWith(color: context.colors.onSurfaceVariant)),
              ),
        ]),
      );
}
