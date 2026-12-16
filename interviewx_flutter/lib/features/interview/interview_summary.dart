import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/constants/interview_options.dart';
import '../../core/constants/labels.dart';
import '../../core/format.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_button.dart';
import '../../design_system/widgets/app_card.dart';
import '../../design_system/widgets/page_scaffold.dart';
import '../../design_system/widgets/section_header.dart';
import '../../design_system/widgets/stat_card.dart';
import '../../design_system/widgets/status_chip.dart';

/// Shown for a finished (completed or ended early) interview: what was
/// answered and what was not, with a way into the scored report.
class FinishedInterview extends StatelessWidget {
  final InterviewView view;
  const FinishedInterview({super.key, required this.view});

  @override
  Widget build(BuildContext context) {
    final s = view.session;
    final byQuestion = {for (final a in view.answers) a.questionId: a};
    final answered = view.answers.where((a) => !a.skipped).length;
    final skipped = view.answers.where((a) => a.skipped).length;
    final notReached = view.questions.length - view.answers.length;
    final completed = s.status == SessionStatus.completed;

    return PageBody(maxWidth: 860, children: [
      Wrap(spacing: Gaps.sm, runSpacing: Gaps.sm, crossAxisAlignment: WrapCrossAlignment.center, children: [
        Text(s.title, style: context.text.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
        StatusChip(
          label: s.status.label,
          tone: completed ? StatusTone.success : StatusTone.neutral,
        ),
      ]),
      const SizedBox(height: Gaps.xs),
      Text(
        completed
            ? 'Well done. You went through every question.'
            : 'This interview was ended early. Your answers are kept.',
        style: context.text.bodyLarge?.copyWith(color: context.colors.onSurfaceVariant),
      ),
      const SizedBox(height: Gaps.lg),
      LayoutBuilder(builder: (context, c) {
        final cols = c.maxWidth < 560 ? 2 : 4;
        const gap = Gaps.md;
        final w = (c.maxWidth - gap * (cols - 1)) / cols;
        final cards = [
          StatCard(icon: Icons.check_circle_outline, label: 'Answered', value: '$answered'),
          StatCard(icon: Icons.skip_next, label: 'Skipped', value: '$skipped'),
          StatCard(
              icon: Icons.hourglass_empty,
              label: 'Not reached',
              value: '$notReached'),
          StatCard(
              icon: Icons.timer_outlined,
              label: 'Time used',
              value: formatDuration(s.elapsedSeconds)),
        ];
        return Wrap(spacing: gap, runSpacing: gap, children: [
          for (final card in cards) SizedBox(width: w, child: card),
        ]);
      }),
      const SizedBox(height: Gaps.lg),
      AppCard(
        gradient: true,
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(Icons.assessment_outlined, color: context.palette.info),
          const SizedBox(width: Gaps.md),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                answered == 0
                    ? 'No answers to score: skipped questions are never scored.'
                    : 'Get detailed scores and feedback on your answers.',
                style: context.text.bodyMedium,
              ),
              if (answered > 0) ...[
                const SizedBox(height: Gaps.sm),
                AppButton(
                  label: 'View report',
                  icon: Icons.assessment_outlined,
                  onPressed: () => context.go('/app/interview/${s.id}/report'),
                ),
              ],
            ]),
          ),
        ]),
      ),
      const SizedBox(height: Gaps.lg),
      AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SectionHeader(title: 'Your answers'),
          const SizedBox(height: Gaps.sm),
          for (var i = 0; i < view.questions.length; i++)
            _QuestionTile(
              number: i + 1,
              question: view.questions[i],
              answer: byQuestion[view.questions[i].id],
            ),
        ]),
      ),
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

class _QuestionTile extends StatelessWidget {
  final int number;
  final InterviewQuestion question;
  final InterviewAnswer? answer;
  const _QuestionTile(
      {required this.number, required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    final status = answer == null
        ? const StatusChip(label: 'Not reached')
        : answer!.skipped
            ? const StatusChip(label: 'Skipped', tone: StatusTone.warning)
            : const StatusChip(label: 'Answered', tone: StatusTone.success);
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      childrenPadding: const EdgeInsets.only(bottom: Gaps.md),
      shape: const Border(),
      collapsedShape: const Border(),
      title: Text('$number. ${question.text}'),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: Gaps.xs),
        child: Wrap(spacing: Gaps.sm, children: [
          status,
          if (question.isFollowUp) const StatusChip(label: 'Follow-up', tone: StatusTone.warning),
          StatusChip(label: question.source.label, tone: StatusTone.info),
        ]),
      ),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: SelectableText(
            answer == null
                ? 'You did not get to this question.'
                : answer!.skipped
                    ? 'You skipped this question.'
                    : answer!.text,
          ),
        ),
      ],
    );
  }
}
