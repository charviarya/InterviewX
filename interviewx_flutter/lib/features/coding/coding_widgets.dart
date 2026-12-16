import 'package:flutter/material.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/format.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_card.dart';
import '../../design_system/widgets/status_chip.dart';
import 'code_editor.dart';

/// Display names for the languages the editor offers.
const languageLabels = <String, String>{
  'python': 'Python 3',
  'javascript': 'JavaScript (Node.js)',
  'java': 'Java',
  'cpp': 'C++',
  'c': 'C',
};

String languageLabel(String key) => languageLabels[key] ?? key;

StatusTone difficultyTone(Difficulty d) => switch (d) {
      Difficulty.beginner => StatusTone.success,
      Difficulty.intermediate => StatusTone.warning,
      Difficulty.advanced => StatusTone.danger,
    };

({String label, StatusTone tone, IconData icon}) submissionLook(SubmissionStatus s) =>
    switch (s) {
      SubmissionStatus.accepted =>
        (label: 'Accepted', tone: StatusTone.success, icon: Icons.check_circle_outline),
      SubmissionStatus.wrongAnswer =>
        (label: 'Wrong answer', tone: StatusTone.danger, icon: Icons.highlight_off),
      SubmissionStatus.runtimeError =>
        (label: 'Error', tone: StatusTone.danger, icon: Icons.bug_report_outlined),
      SubmissionStatus.timeLimitExceeded =>
        (label: 'Time limit exceeded', tone: StatusTone.warning, icon: Icons.timer_off_outlined),
      SubmissionStatus.practiceOnly =>
        (label: 'Practice only (not run)', tone: StatusTone.neutral, icon: Icons.edit_note),
      SubmissionStatus.pending =>
        (label: 'Pending', tone: StatusTone.info, icon: Icons.hourglass_empty),
    };

/// Says plainly whether code is really executed, and where it is sent.
class ExecutionBanner extends StatelessWidget {
  final CodingStatus status;
  const ExecutionBanner({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final real = status.executionAvailable;
    final color = real ? context.palette.info : context.palette.warning;
    return Container(
      padding: const EdgeInsets.all(Gaps.md),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(Radii.md),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(real ? Icons.shield_outlined : Icons.edit_note, color: color, size: 20),
        const SizedBox(width: Gaps.sm),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(real ? 'Code runs in a sandbox' : 'Practice-only editor',
                style: context.text.titleSmall),
            const SizedBox(height: 2),
            Text(status.message,
                style: context.text.bodySmall
                    ?.copyWith(color: context.colors.onSurfaceVariant)),
          ]),
        ),
      ]),
    );
  }
}

/// A labelled block of program text (input, output, errors).
class MonoBlock extends StatelessWidget {
  final String label;
  final String text;
  final Color? color;
  const MonoBlock({super.key, required this.label, required this.text, this.color});

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: context.text.labelSmall
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
          const SizedBox(height: 2),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(Gaps.sm),
            decoration: BoxDecoration(
              color: context.colors.surfaceContainerHighest.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(Radii.sm),
            ),
            child: SelectableText(text.isEmpty ? '(empty)' : text,
                style: codeStyle(context, color: color)),
          ),
          const SizedBox(height: Gaps.sm),
        ],
      );
}

/// The outcome of a run or a submission.
class CodingResultView extends StatelessWidget {
  final CodingRunResult result;
  const CodingResultView({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final look = submissionLook(result.status);
    final real = result.mode == ExecutionMode.sandbox;
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Wrap(spacing: Gaps.sm, runSpacing: Gaps.sm, crossAxisAlignment: WrapCrossAlignment.center, children: [
          StatusChip(label: look.label, tone: look.tone, icon: look.icon),
          if (real)
            Text('${result.passed} of ${result.total} tests passed',
                style: context.text.titleSmall),
          if (result.runtimeMs != null)
            Text('${result.runtimeMs} ms',
                style: context.text.bodySmall
                    ?.copyWith(color: context.colors.onSurfaceVariant)),
        ]),
        const SizedBox(height: Gaps.sm),
        Text(result.message),
        if (result.providerHost != null) ...[
          const SizedBox(height: 2),
          Text('Run by ${result.providerHost}',
              style: context.text.bodySmall
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
        ],
        if (result.compileOutput != null && result.compileOutput!.isNotEmpty) ...[
          const SizedBox(height: Gaps.md),
          MonoBlock(
              label: 'Compiler output',
              text: result.compileOutput!,
              color: context.colors.error),
        ],
        if (result.cases.isNotEmpty && result.compileOutput == null) ...[
          const SizedBox(height: Gaps.md),
          for (final c in result.cases) _CaseTile(c: c),
        ],
      ]),
    );
  }
}

class _CaseTile extends StatelessWidget {
  final CodingCaseResult c;
  const _CaseTile({required this.c});

  String get _verdict => switch (c.verdict) {
        'passed' => 'Passed',
        'wrongAnswer' => 'Wrong answer',
        'runtimeError' => 'Crashed',
        'timeLimit' => 'Too slow',
        'memoryLimit' => 'Too much memory',
        'compileError' => 'Did not compile',
        _ => c.verdict,
      };

  @override
  Widget build(BuildContext context) {
    final title = c.isHidden ? 'Hidden test ${c.index + 1}' : 'Sample test ${c.index + 1}';
    final head = Row(children: [
      Icon(c.passed ? Icons.check_circle : Icons.cancel,
          size: 18,
          color: c.passed ? context.palette.success : context.colors.error),
      const SizedBox(width: Gaps.sm),
      Expanded(child: Text(title, style: context.text.titleSmall)),
      Text(_verdict,
          style: context.text.bodySmall?.copyWith(
              color: c.passed ? context.palette.success : context.colors.error)),
      if (c.timeMs != null) ...[
        const SizedBox(width: Gaps.sm),
        Text('${c.timeMs} ms',
            style: context.text.bodySmall
                ?.copyWith(color: context.colors.onSurfaceVariant)),
      ],
    ]);
    // Hidden tests show only the verdict. Passed samples stay collapsed.
    if (c.isHidden) {
      return Padding(padding: const EdgeInsets.symmetric(vertical: 6), child: head);
    }
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        key: PageStorageKey('case-${c.index}-${c.verdict}'),
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(bottom: Gaps.sm),
        initiallyExpanded: !c.passed,
        title: head,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (c.input != null) MonoBlock(label: 'Input', text: c.input!),
              if (c.expectedOutput != null)
                MonoBlock(label: 'Expected output', text: c.expectedOutput!),
              if (c.actualOutput != null)
                MonoBlock(label: 'Your output', text: c.actualOutput!),
              if (c.error != null)
                MonoBlock(label: 'Error output', text: c.error!, color: context.colors.error),
            ]),
          ),
        ],
      ),
    );
  }
}

/// The user's own earlier attempts, with a way to load the code back.
class SubmissionHistory extends StatelessWidget {
  final List<CodingSubmission> items;
  final void Function(CodingSubmission) onLoad;
  const SubmissionHistory({super.key, required this.items, required this.onLoad});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Text('No attempts yet. Your submissions will appear here.',
          style: context.text.bodyMedium
              ?.copyWith(color: context.colors.onSurfaceVariant));
    }
    return Column(children: [
      for (final s in items)
        Builder(builder: (context) {
          final look = submissionLook(s.status);
          final real = s.executionMode == ExecutionMode.sandbox;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(children: [
              Expanded(
                child: Wrap(
                    spacing: Gaps.sm,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      StatusChip(label: look.label, tone: look.tone),
                      if (real)
                        Text('${s.passedCount}/${s.totalCount}',
                            style: context.text.bodySmall),
                      Text(languageLabel(s.language), style: context.text.bodySmall),
                      if (s.runtimeMs != null)
                        Text('${s.runtimeMs} ms', style: context.text.bodySmall),
                      Text(formatRelative(s.createdAt),
                          style: context.text.bodySmall?.copyWith(
                              color: context.colors.onSurfaceVariant)),
                    ]),
              ),
              TextButton(onPressed: () => onLoad(s), child: const Text('Load code')),
            ]),
          );
        }),
    ]);
  }
}
