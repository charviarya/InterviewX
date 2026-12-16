import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/constants/interview_options.dart';
import '../../core/constants/labels.dart';
import '../../core/constants/rubric.dart';
import '../../core/errors/error_text.dart';
import '../../core/format.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_button.dart';
import '../../design_system/widgets/app_card.dart';
import '../../design_system/widgets/page_scaffold.dart';
import '../../design_system/widgets/section_header.dart';
import '../../design_system/widgets/state_views.dart';
import '../../design_system/widgets/status_chip.dart';
import '../../state/report_state.dart';
import 'export_bar.dart';
import 'score_widgets.dart';

/// Scores and feedback for one finished interview. Nothing on this page is
/// estimated: every number comes from stored evaluations, and each piece of
/// text says whether an AI or the app itself produced it.
class ReportScreen extends ConsumerWidget {
  final int interviewId;
  const ReportScreen({super.key, required this.interviewId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final report = ref.watch(reportProvider(interviewId));
    return report.when(
      loading: () => const LoadingState(message: 'Loading your report...'),
      error: (e, _) => ErrorState(
        message: friendlyError(e),
        onRetry: () => ref.invalidate(reportProvider(interviewId)),
      ),
      data: (view) => ReportBody(interviewId: interviewId, view: view),
    );
  }
}

class ReportBody extends StatelessWidget {
  final int interviewId;
  final ReportView view;
  const ReportBody({super.key, required this.interviewId, required this.view});

  @override
  Widget build(BuildContext context) {
    final s = view.session;
    return PageBody(maxWidth: 900, children: [
      Align(
        alignment: Alignment.centerLeft,
        child: TextButton.icon(
          onPressed: () => context.go('/app/interview/$interviewId'),
          icon: const Icon(Icons.arrow_back, size: 18),
          label: const Text('Back to summary'),
        ),
      ),
      Text('Report: ${s.title}',
          style: context.text.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: Gaps.sm),
      Wrap(spacing: Gaps.sm, runSpacing: Gaps.sm, children: [
        StatusChip(label: s.interviewType.label, tone: StatusTone.info),
        StatusChip(label: s.difficulty.label),
        StatusChip(label: s.experienceLevel.label),
        StatusChip(
            label: s.status.label,
            tone: s.status == SessionStatus.completed ? StatusTone.success : StatusTone.neutral),
        StatusChip(label: formatDate(s.completedAt ?? s.startedAt)),
        StatusChip(label: formatDuration(s.elapsedSeconds)),
      ]),
      const SizedBox(height: Gaps.lg),
      if (view.report == null)
        _ScoringPanel(interviewId: interviewId, view: view)
      else ...[
        ExportBar(view: view),
        const SizedBox(height: Gaps.lg),
        ReportContent(view: view),
      ],
      const SizedBox(height: Gaps.lg),
      Wrap(spacing: Gaps.md, runSpacing: Gaps.sm, children: [
        AppButton(
            label: 'Start another interview',
            icon: Icons.play_arrow,
            onPressed: () => context.go('/app/interview/new')),
        AppButton(
            label: 'Back to dashboard',
            variant: AppButtonVariant.secondary,
            onPressed: () => context.go('/app')),
      ]),
    ]);
  }
}

// --------------------------------------------------------------- scoring

class _ScoringPanel extends ConsumerWidget {
  final int interviewId;
  final ReportView view;
  const _ScoringPanel({required this.interviewId, required this.view});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scoring = ref.watch(scoringProvider(interviewId));
    final controller = ref.read(scoringProvider(interviewId).notifier);
    final scored = view.items.where((i) => i.evaluation != null).length;
    final pending = view.pendingAnswerIds;
    final answered = view.items.where((i) => i.answer != null && !i.answer!.skipped).length;

    if (answered == 0) {
      return const AppCard(
        child: EmptyState(
          icon: Icons.assignment_late_outlined,
          title: 'Nothing to score',
          message: 'No question was answered in this interview, so there is nothing '
              'to evaluate. Skipped questions are never scored.',
        ),
      );
    }

    if (scoring.running) {
      return AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Scoring your answers', style: context.text.titleMedium),
          const SizedBox(height: Gaps.sm),
          LinearProgressIndicator(
            value: scoring.total == 0 ? null : scoring.done / scoring.total,
            minHeight: 8,
            borderRadius: BorderRadius.circular(6),
          ),
          const SizedBox(height: Gaps.sm),
          Text(
            scoring.total <= 1 && pending.isEmpty
                ? 'Building your report...'
                : 'Scored ${scoring.done} of ${scoring.total}. Each answer is checked '
                    'against the rubric; this takes a few seconds per answer.',
            style: context.text.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant),
          ),
        ]),
      );
    }

    final children = <Widget>[];

    if (pending.isEmpty) {
      // Every answer already has an evaluation; only the report is missing.
      children.addAll([
        Text('All answers are scored', style: context.text.titleMedium),
        const SizedBox(height: Gaps.sm),
        Text('Build your report to see the overall score, strengths and next steps.',
            style: context.text.bodyMedium),
        const SizedBox(height: Gaps.md),
        AppButton(
          label: 'Build my report',
          icon: Icons.assessment_outlined,
          onPressed: controller.buildReport,
        ),
        if (scoring.hasFailures) ...[
          const SizedBox(height: Gaps.md),
          _Problem(message: scoring.error ?? 'The report could not be built.'),
        ],
      ]);
    } else if (!view.aiAvailable) {
      children.addAll([
        Row(children: [
          Icon(Icons.info_outline, color: context.palette.warning),
          const SizedBox(width: Gaps.sm),
          Expanded(child: Text('AI scoring is not set up', style: context.text.titleMedium)),
        ]),
        const SizedBox(height: Gaps.sm),
        Text(
          'Your answers are saved, but they cannot be scored because no AI provider is '
          'configured on this server. Nothing is estimated or made up. '
          'An administrator can enable scoring by adding an API key (see the README), '
          'then come back to this page.',
          style: context.text.bodyMedium,
        ),
        if (scored > 0) ...[
          const SizedBox(height: Gaps.md),
          Text('$scored of $answered answers were scored earlier.',
              style: context.text.bodyMedium),
          const SizedBox(height: Gaps.sm),
          AppButton(
            label: 'Build report from the $scored scored',
            variant: AppButtonVariant.secondary,
            onPressed: controller.buildReport,
          ),
        ],
      ]);
    } else {
      children.addAll([
        Text('Score your answers', style: context.text.titleMedium),
        const SizedBox(height: Gaps.sm),
        Text(
          '${pending.length} ${pending.length == 1 ? 'answer' : 'answers'} will be sent to the '
          'AI provider set up on this server and scored on relevance, technical accuracy, '
          'completeness, clarity, communication and problem solving. Scores judge what you '
          'wrote, not you as a person.',
          style: context.text.bodyMedium,
        ),
        const SizedBox(height: Gaps.md),
        AppButton(
          label: scoring.hasFailures ? 'Try again' : 'Score my answers',
          icon: Icons.auto_awesome,
          onPressed: () => controller.run(pending),
        ),
        if (scoring.hasFailures) ...[
          const SizedBox(height: Gaps.md),
          _Problem(
            message: scoring.error ?? 'Some answers could not be scored.',
            detail: scoring.failed > 0 && scoring.total > 1
                ? '${scoring.failed} of ${scoring.total} could not be scored. '
                    'Answers already scored are kept.'
                : null,
          ),
          if (scored > 0) ...[
            const SizedBox(height: Gaps.sm),
            AppButton(
              label: 'Build report from the $scored scored',
              variant: AppButtonVariant.secondary,
              onPressed: controller.buildReport,
            ),
          ],
        ],
      ]);
    }

    return AppCard(
      gradient: true,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
    );
  }
}

class _Problem extends StatelessWidget {
  final String message;
  final String? detail;
  const _Problem({required this.message, this.detail});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(Gaps.md),
        decoration: BoxDecoration(
          color: context.colors.error.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(Radii.md),
        ),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(Icons.error_outline, color: context.colors.error, size: 20),
          const SizedBox(width: Gaps.sm),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(message, style: context.text.bodyMedium),
              if (detail != null)
                Text(detail!,
                    style: context.text.bodySmall
                        ?.copyWith(color: context.colors.onSurfaceVariant)),
            ]),
          ),
        ]),
      );
}

// ---------------------------------------------------------------- report

/// The finished report. Public so it can be tested on its own.
class ReportContent extends StatelessWidget {
  final ReportView view;
  const ReportContent({super.key, required this.view});

  @override
  Widget build(BuildContext context) {
    final r = view.report!;
    final scoredCount = view.items.where((i) => i.evaluation != null).length;
    final answered = view.items.where((i) => i.answer != null && !i.answer!.skipped).length;
    final topics = r.topicScores.entries.toList()..sort((a, b) => b.value.compareTo(a.value));

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      AppCard(
        gradient: true,
        child: LayoutBuilder(builder: (context, c) {
          final narrow = c.maxWidth < 560;
          final ring = ScoreRing(score: r.overallScore);
          final details = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Overall score', style: context.text.titleMedium),
            const SizedBox(height: 2),
            Text('$scoredCount of $answered answered questions scored',
                style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant)),
            const SizedBox(height: Gaps.md),
            Wrap(spacing: Gaps.lg, runSpacing: Gaps.sm, children: [
              if (r.technicalScore != null) _MiniStat('Technical', r.technicalScore!),
              if (r.hrScore != null) _MiniStat('HR and behavioral', r.hrScore!),
              if (r.communicationScore != null) _MiniStat('Communication', r.communicationScore!),
            ]),
          ]);
          return narrow
              ? Column(children: [ring, const SizedBox(height: Gaps.md), details])
              : Row(children: [ring, const SizedBox(width: Gaps.xl), Expanded(child: details)]);
        }),
      ),
      const SizedBox(height: Gaps.lg),
      AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Wrap(
            spacing: Gaps.sm,
            runSpacing: Gaps.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text('Summary', style: context.text.titleMedium),
              _SourceChip(source: r.source, model: r.model),
            ],
          ),
          const SizedBox(height: Gaps.sm),
          SelectableText(r.summary, style: context.text.bodyMedium),
        ]),
      ),
      const SizedBox(height: Gaps.lg),
      LayoutBuilder(builder: (context, c) {
        final two = c.maxWidth >= 620;
        final strengths = _BulletCard(
            title: 'Strengths',
            icon: Icons.trending_up,
            items: r.strengths,
            empty: 'No area stood out as a strength yet.');
        final weaknesses = _BulletCard(
            title: 'To improve',
            icon: Icons.flag_outlined,
            items: r.weaknesses,
            empty: 'No clear weakness was found.');
        return two
            ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: strengths),
                const SizedBox(width: Gaps.md),
                Expanded(child: weaknesses),
              ])
            : Column(children: [strengths, const SizedBox(height: Gaps.md), weaknesses]);
      }),
      const SizedBox(height: Gaps.lg),
      _BulletCard(
          title: 'Recommended next steps',
          icon: Icons.checklist,
          items: r.recommendations,
          empty: 'Practise another interview to get recommendations.'),
      const SizedBox(height: Gaps.lg),
      AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SectionHeader(
              title: 'Rubric averages',
              subtitle: 'Average of each dimension over the answers it applies to'),
          const SizedBox(height: Gaps.sm),
          for (final k in rubricDimensions.keys)
            if (view.dimensionAverages[k] != null)
              ScoreBar(
                label: rubricDimensions[k]!.label,
                score: view.dimensionAverages[k]!,
                caption: rubricDimensions[k]!.meaning,
              ),
          const SizedBox(height: Gaps.sm),
          const _HowScoring(),
        ]),
      ),
      if (topics.length > 1) ...[
        const SizedBox(height: Gaps.lg),
        AppCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SectionHeader(title: 'Topic scores'),
            const SizedBox(height: Gaps.sm),
            for (final t in topics) ScoreBar(label: t.key, score: t.value),
          ]),
        ),
      ],
      const SizedBox(height: Gaps.lg),
      AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SectionHeader(
              title: 'Question by question',
              subtitle: 'Open a question to see your answer and the feedback'),
          const SizedBox(height: Gaps.sm),
          for (var i = 0; i < view.items.length; i++)
            _QuestionResult(number: i + 1, item: view.items[i]),
        ]),
      ),
    ]);
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final double value;
  const _MiniStat(this.label, this.value);

  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant)),
        Text(value.round().toString(),
            style: context.text.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700, color: scoreColor(context, value))),
      ]);
}

class _SourceChip extends StatelessWidget {
  final ContentSource source;
  final String? model;
  const _SourceChip({required this.source, this.model});

  @override
  Widget build(BuildContext context) => switch (source) {
        ContentSource.ai => StatusChip(
            label: model == null ? 'Written by AI' : 'Written by AI ($model)',
            tone: StatusTone.info,
            icon: Icons.auto_awesome),
        ContentSource.computed => const StatusChip(
            label: 'Calculated from your scores, not written by an AI',
            icon: Icons.calculate_outlined),
        _ => StatusChip(label: source.label),
      };
}

class _BulletCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<String> items;
  final String empty;
  const _BulletCard(
      {required this.title, required this.icon, required this.items, required this.empty});

  @override
  Widget build(BuildContext context) => AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(icon, size: 20, color: context.colors.primary),
            const SizedBox(width: Gaps.sm),
            Text(title, style: context.text.titleMedium),
          ]),
          const SizedBox(height: Gaps.sm),
          if (items.isEmpty)
            Text(empty,
                style: context.text.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant))
          else
            for (final i in items)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Padding(padding: EdgeInsets.only(top: 7), child: Icon(Icons.circle, size: 6)),
                  const SizedBox(width: Gaps.sm),
                  Expanded(child: SelectableText(i, style: context.text.bodyMedium)),
                ]),
              ),
        ]),
      );
}

class _HowScoring extends StatelessWidget {
  const _HowScoring();

  @override
  Widget build(BuildContext context) {
    final weights = [
      for (final e in rubricWeights.entries) '${rubricDimensions[e.key]!.label} ${e.value}%'
    ].join(', ');
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      shape: const Border(),
      collapsedShape: const Border(),
      title: Text('How scores are worked out', style: context.text.titleSmall),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      childrenPadding: const EdgeInsets.only(bottom: Gaps.sm),
      children: [
        Text(
          'Each answer gets 0-100 on six dimensions using fixed bands (80+ strong, 60-79 solid, '
          '40-59 partial, below 40 needs work). The overall score for an answer is a weighted '
          'average calculated by the app, not chosen by the AI: $weights. Dimensions that do '
          'not apply, such as technical accuracy for an HR question, are left out and the rest '
          'share the weight. Very short answers are capped.',
          style: context.text.bodySmall,
        ),
        const SizedBox(height: Gaps.sm),
        Text(
          'Communication feedback is based only on what you wrote: wording, structure, detail '
          'and examples. It is not a measure of confidence, personality, honesty or intelligence.',
          style: context.text.bodySmall,
        ),
      ],
    );
  }
}

// ------------------------------------------------------- per-question view

class _QuestionResult extends StatelessWidget {
  final int number;
  final ReportItem item;
  const _QuestionResult({required this.number, required this.item});

  @override
  Widget build(BuildContext context) {
    final q = item.question;
    final a = item.answer;
    final e = item.evaluation;

    final Widget trailing = e != null
        ? ScoreBadge(score: e.overallScore)
        : a == null
            ? const StatusChip(label: 'Not reached')
            : a.skipped
                ? const StatusChip(label: 'Skipped', tone: StatusTone.warning)
                : const StatusChip(label: 'Not scored');

    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      childrenPadding: const EdgeInsets.only(bottom: Gaps.md),
      shape: const Border(),
      collapsedShape: const Border(),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      title: Text('$number. ${q.text}'),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: Gaps.xs),
        child: Wrap(spacing: Gaps.sm, runSpacing: 4, children: [
          StatusChip(label: q.category.label, tone: StatusTone.info),
          if (q.isFollowUp) const StatusChip(label: 'Follow-up', tone: StatusTone.warning),
          if (q.topic != null && q.topic!.isNotEmpty) StatusChip(label: q.topic!),
        ]),
      ),
      trailing: trailing,
      children: [
        if (a != null && !a.skipped) ...[
          const _Label('Your answer'),
          SelectableText(a.text),
        ] else
          Text(a == null ? 'You did not get to this question.' : 'You skipped this question.',
              style: context.text.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant)),
        if (e != null) ..._evaluation(context, e),
        if (item.referenceAnswer != null) ...[
          const SizedBox(height: Gaps.md),
          const _Label('Reference answer (question bank)'),
          SelectableText(item.referenceAnswer!),
        ],
        if (item.explanation != null && item.explanation!.isNotEmpty) ...[
          const SizedBox(height: Gaps.sm),
          const _Label('Explanation (question bank)'),
          SelectableText(item.explanation!),
        ],
      ],
    );
  }

  List<Widget> _evaluation(BuildContext context, AnswerEvaluation e) {
    final dims = <String, int?>{
      'relevance': e.relevance,
      'technicalAccuracy': e.technicalAccuracy,
      'completeness': e.completeness,
      'clarity': e.clarity,
      'communication': e.communication,
      'problemSolving': e.problemSolving,
    };
    final hasStar = e.starSituation != null &&
        e.starTask != null &&
        e.starAction != null &&
        e.starResult != null;
    return [
      const SizedBox(height: Gaps.md),
      const _Label('Scores'),
      for (final k in rubricDimensions.keys)
        if (dims[k] != null) ScoreBar(label: rubricDimensions[k]!.label, score: dims[k]!.toDouble()),
      const SizedBox(height: Gaps.sm),
      const _Label('How this was scored'),
      SelectableText(e.scoreRationale),
      const SizedBox(height: Gaps.md),
      const _Label('Feedback'),
      SelectableText(e.feedback),
      ..._list(context, 'What went well', e.positives, Icons.check_circle_outline, context.palette.success),
      ..._chips('Missing concepts', e.missingConcepts),
      ..._list(context, 'Mistakes', e.mistakes, Icons.error_outline, context.colors.error),
      ..._list(context, 'How to improve', e.suggestions, Icons.lightbulb_outline, context.palette.warning),
      if (hasStar) ..._star(context, e),
      const SizedBox(height: Gaps.md),
      const _Label('Example of an improved answer'),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(Gaps.md),
        decoration: BoxDecoration(
          color: context.colors.primary.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(Radii.md),
        ),
        child: SelectableText(e.improvedAnswer),
      ),
      ..._chips('Topics to study', e.studyTopics),
      const SizedBox(height: Gaps.sm),
      Text(
        e.model == null ? 'Scored by AI.' : 'Scored by AI (${e.model}).',
        style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant),
      ),
    ];
  }

  List<Widget> _list(BuildContext context, String title, List<String> items, IconData icon, Color color) {
    if (items.isEmpty) return const [];
    return [
      const SizedBox(height: Gaps.md),
      _Label(title),
      for (final i in items)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: Gaps.sm),
            Expanded(child: SelectableText(i)),
          ]),
        ),
    ];
  }

  List<Widget> _chips(String title, List<String> items) {
    if (items.isEmpty) return const [];
    return [
      const SizedBox(height: Gaps.md),
      _Label(title),
      Wrap(spacing: Gaps.sm, runSpacing: Gaps.sm, children: [
        for (final i in items) Chip(label: Text(i), visualDensity: VisualDensity.compact),
      ]),
    ];
  }

  List<Widget> _star(BuildContext context, AnswerEvaluation e) {
    final parts = [e.starSituation!, e.starTask!, e.starAction!, e.starResult!];
    Color colorOf(int v) => switch (v) {
          2 => context.palette.success,
          1 => context.palette.warning,
          _ => context.colors.error,
        };
    return [
      const SizedBox(height: Gaps.md),
      const _Label('STAR structure'),
      for (var i = 0; i < 4; i++)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(children: [
            Icon(starIcon(parts[i]), size: 18, color: colorOf(parts[i])),
            const SizedBox(width: Gaps.sm),
            SizedBox(width: 88, child: Text(starParts[i])),
            Text(starLabel(parts[i]),
                style: TextStyle(color: colorOf(parts[i]), fontWeight: FontWeight.w600)),
          ]),
        ),
      if (e.starFeedback != null) ...[
        const SizedBox(height: Gaps.xs),
        SelectableText(e.starFeedback!),
      ],
    ];
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Text(text,
            style: context.text.labelLarge?.copyWith(color: context.colors.onSurfaceVariant)),
      );
}
