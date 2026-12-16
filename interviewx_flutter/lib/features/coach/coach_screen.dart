import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/constants/interview_options.dart';
import '../../core/constants/labels.dart';
import '../../core/errors/error_text.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/charts/bar_charts.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_button.dart';
import '../../design_system/widgets/app_card.dart';
import '../../design_system/widgets/confirm_dialog.dart';
import '../../design_system/widgets/page_scaffold.dart';
import '../../design_system/widgets/section_header.dart';
import '../../design_system/widgets/state_views.dart';
import '../../design_system/widgets/status_chip.dart';
import '../../state/ai_state.dart';
import '../../state/coach_state.dart';
import '../bank/bank_screen.dart';

String recommendationHeading(RecommendationKind k) => switch (k) {
      RecommendationKind.topic => 'Topics to improve',
      RecommendationKind.skill => 'Skills to strengthen',
      RecommendationKind.resource => 'What to study',
      RecommendationKind.dailyGoal => 'Daily practice goal',
      RecommendationKind.weeklyPlan => 'Weekly preparation plan',
      RecommendationKind.question => 'Questions to practise',
    };

IconData recommendationIcon(RecommendationKind k) => switch (k) {
      RecommendationKind.topic => Icons.trending_down,
      RecommendationKind.skill => Icons.fitness_center,
      RecommendationKind.resource => Icons.menu_book_outlined,
      RecommendationKind.dailyGoal => Icons.flag_outlined,
      RecommendationKind.weeklyPlan => Icons.calendar_month_outlined,
      RecommendationKind.question => Icons.quiz_outlined,
    };

/// The learning coach. Its advice is calculated from the user's own scored
/// answers; the optional AI plan is labelled and only ever receives topic
/// names and averages, never the answers themselves.
class CoachScreen extends ConsumerWidget {
  const CoachScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plan = ref.watch(coachProvider);
    return PageBody(children: [
      Text('Learning coach',
          style: context.text.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: Gaps.xs),
      Text('Advice built from your own scored answers: what to improve, what to study and what to do next.',
          style: context.text.bodyLarge?.copyWith(color: context.colors.onSurfaceVariant)),
      const SizedBox(height: Gaps.lg),
      plan.when(
        skipLoadingOnReload: true,
        loading: () => const Padding(
            padding: EdgeInsets.all(Gaps.xl), child: LoadingState(message: 'Reading your results')),
        error: (e, _) =>
            ErrorState(message: friendlyError(e), onRetry: () => ref.invalidate(coachProvider)),
        data: (p) => p == null ? const SizedBox.shrink() : _Body(plan: p),
      ),
    ]);
  }
}

class _Body extends ConsumerWidget {
  final CoachPlan plan;
  const _Body({required this.plan});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (plan.basedOnAnswers == 0) {
      return EmptyState(
        icon: Icons.school_outlined,
        title: 'Nothing to coach yet',
        message: plan.summary,
        actionLabel: 'Start an interview',
        onAction: () => context.go('/app/interview/new'),
      );
    }

    List<LearningRecommendation> of(RecommendationKind k) =>
        plan.recommendations.where((r) => r.kind == k).toList();

    final dims = [
      for (final e in plan.dimensionAverages.entries)
        TopicStat(topic: e.key, averageScore: e.value, answerCount: plan.basedOnAnswers),
    ]..sort((a, b) => a.averageScore.compareTo(b.averageScore));

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      AppCard(
        gradient: true,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(Icons.auto_awesome, color: context.colors.primary),
            const SizedBox(width: Gaps.sm),
            Text('Your coach says', style: context.text.titleMedium),
          ]),
          const SizedBox(height: Gaps.sm),
          Text(plan.summary, style: context.text.bodyLarge),
        ]),
      ),
      const SizedBox(height: Gaps.md),
      LayoutBuilder(builder: (context, box) {
        final two = box.maxWidth >= 760;
        final weak = _TopicCard(
            title: 'Needs improvement',
            empty: 'Every topic averages 75 or more. Try harder interviews.',
            topics: plan.weakTopics);
        final strong = _TopicCard(
            title: 'Going well',
            empty: 'No topic averages 75 or more yet.',
            topics: plan.strongTopics);
        return two
            ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: weak),
                const SizedBox(width: Gaps.md),
                Expanded(child: strong),
              ])
            : Column(children: [weak, const SizedBox(height: Gaps.md), strong]);
      }),
      if (dims.isNotEmpty) ...[
        const SizedBox(height: Gaps.md),
        AppCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SectionHeader(
                title: 'How your answers score on each part of the rubric',
                subtitle: 'Average across all your scored answers'),
            const SizedBox(height: Gaps.md),
            TopicBars(topics: dims),
          ]),
        ),
      ],
      const SizedBox(height: Gaps.md),
      _AiPlanCard(plan: plan),
      for (final kind in const [
        RecommendationKind.topic,
        RecommendationKind.skill,
        RecommendationKind.resource,
        RecommendationKind.dailyGoal,
        RecommendationKind.weeklyPlan,
      ])
        if (of(kind).isNotEmpty) ...[
          const SizedBox(height: Gaps.md),
          _Group(kind: kind, rows: of(kind)),
        ],
      if (plan.practiceQuestions.isNotEmpty) ...[
        const SizedBox(height: Gaps.md),
        _PracticeQuestions(items: plan.practiceQuestions),
      ],
    ]);
  }
}

class _TopicCard extends StatelessWidget {
  final String title;
  final String empty;
  final List<TopicStat> topics;
  const _TopicCard({required this.title, required this.empty, required this.topics});

  @override
  Widget build(BuildContext context) => AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: context.text.titleMedium),
          const SizedBox(height: Gaps.md),
          if (topics.isEmpty)
            Text(empty,
                style: context.text.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant))
          else
            TopicBars(topics: topics),
        ]),
      );
}

class _Group extends ConsumerWidget {
  final RecommendationKind kind;
  final List<LearningRecommendation> rows;
  const _Group({required this.kind, required this.rows});

  @override
  Widget build(BuildContext context, WidgetRef ref) => AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SectionHeader(title: recommendationHeading(kind)),
          const SizedBox(height: Gaps.sm),
          for (final r in rows)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: Gaps.xs),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(recommendationIcon(kind), size: 20, color: context.colors.primary),
                ),
                const SizedBox(width: Gaps.md),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Wrap(spacing: Gaps.sm, crossAxisAlignment: WrapCrossAlignment.center, children: [
                      Text(r.title,
                          style: context.text.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                      StatusChip(
                          label: r.source == ContentSource.ai ? 'AI plan' : 'From your scores',
                          tone: r.source == ContentSource.ai ? StatusTone.info : StatusTone.neutral),
                    ]),
                    const SizedBox(height: 2),
                    Text(r.body,
                        style: context.text.bodyMedium
                            ?.copyWith(color: context.colors.onSurfaceVariant)),
                  ]),
                ),
                IconButton(
                  tooltip: 'Dismiss "${r.title}"',
                  icon: const Icon(Icons.close, size: 18),
                  onPressed: () async {
                    try {
                      await ref.read(coachRepositoryProvider).dismiss(r.id!);
                      ref.invalidate(coachProvider);
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(SnackBar(
                              content: Text('Could not dismiss it. ${friendlyError(e)}')));
                      }
                    }
                  },
                ),
              ]),
            ),
        ]),
      );
}

class _PracticeQuestions extends StatelessWidget {
  final List<QuestionBankItem> items;
  const _PracticeQuestions({required this.items});

  @override
  Widget build(BuildContext context) => AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SectionHeader(
              title: 'Questions to practise',
              subtitle: 'From your weakest subjects, not asked in your interviews yet'),
          const SizedBox(height: Gaps.sm),
          for (final i in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: Gaps.xs),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Wrap(spacing: Gaps.sm, children: [
                      StatusChip(label: i.question.subject, tone: StatusTone.info),
                      StatusChip(label: i.question.category.label),
                      StatusChip(
                          label: i.question.difficulty.label,
                          tone: difficultyTone(i.question.difficulty)),
                    ]),
                    const SizedBox(height: 4),
                    Text(i.question.text, style: context.text.bodyMedium),
                  ]),
                ),
                const SizedBox(width: Gaps.sm),
                AppButton(
                  label: 'Practice',
                  variant: AppButtonVariant.secondary,
                  onPressed: () => showDialog<void>(
                      context: context,
                      builder: (_) =>
                          PracticeDialog(questionId: i.question.id!, text: i.question.text)),
                ),
              ]),
            ),
        ]),
      );
}

class _AiPlanCard extends ConsumerStatefulWidget {
  final CoachPlan plan;
  const _AiPlanCard({required this.plan});

  @override
  ConsumerState<_AiPlanCard> createState() => _AiPlanCardState();
}

class _AiPlanCardState extends ConsumerState<_AiPlanCard> {
  bool _busy = false;
  String? _error;

  Future<void> _generate(AiStatus status) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Write a plan with AI?',
      message: 'Your topic names and average scores (not your answers, name or email) '
          'will be sent to ${status.providerHost ?? 'the configured AI provider'}. '
          'The result replaces your daily goal and weekly plan and is labelled "AI plan".',
      confirmLabel: 'Send and write plan',
    );
    if (!ok || !mounted) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(coachRepositoryProvider).generateAiPlan();
      ref.invalidate(coachProvider);
    } catch (e) {
      if (mounted) setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = ref.watch(aiStatusProvider).asData?.value;
    final available = widget.plan.aiAvailable && status != null && status.configured;
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionHeader(
            title: 'AI-written plan',
            subtitle: 'Optional. Without it, the plan below is built by built-in rules from your scores.'),
        const SizedBox(height: Gaps.sm),
        if (!available)
          Text(
              status != null && !status.configured
                  ? 'AI is not set up on this server, so only the rule-based plan is available.'
                  : 'AI planning is not available right now (it may be switched off in your settings).',
              style: context.text.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant))
        else
          Align(
            alignment: Alignment.centerLeft,
            child: AppButton(
              label: 'Write my plan with AI',
              icon: Icons.auto_awesome,
              loading: _busy,
              onPressed: _busy ? null : () => _generate(status),
            ),
          ),
        if (_error != null) ...[
          const SizedBox(height: Gaps.sm),
          Text(_error!, style: context.text.bodyMedium?.copyWith(color: context.colors.error)),
        ],
      ]),
    );
  }
}
