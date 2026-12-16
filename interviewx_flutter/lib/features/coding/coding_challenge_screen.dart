import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/constants/labels.dart';
import '../../core/errors/error_text.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_button.dart';
import '../../design_system/widgets/app_card.dart';
import '../../design_system/widgets/app_dropdown.dart';
import '../../design_system/widgets/page_scaffold.dart';
import '../../design_system/widgets/section_header.dart';
import '../../design_system/widgets/state_views.dart';
import '../../design_system/widgets/status_chip.dart';
import '../../state/coding_state.dart';
import 'code_editor.dart';
import 'coding_widgets.dart';

/// One challenge: the problem, a code editor, run/submit and the history.
class CodingChallengeScreen extends ConsumerWidget {
  final int challengeId;
  const CodingChallengeScreen({super.key, required this.challengeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final challenge = ref.watch(codingChallengeProvider(challengeId));
    final status = ref.watch(codingStatusProvider);
    return challenge.when(
      loading: () => const LoadingState(message: 'Loading challenge'),
      error: (e, _) => ErrorState(
          message: friendlyError(e),
          onRetry: () => ref.invalidate(codingChallengeProvider(challengeId))),
      data: (view) => status.when(
        loading: () => const LoadingState(message: 'Loading challenge'),
        error: (e, _) => ErrorState(
            message: friendlyError(e), onRetry: () => ref.invalidate(codingStatusProvider)),
        data: (s) => _Workspace(key: ValueKey(challengeId), view: view, status: s),
      ),
    );
  }
}

class _Workspace extends ConsumerStatefulWidget {
  final CodingChallengeView view;
  final CodingStatus status;
  const _Workspace({super.key, required this.view, required this.status});

  @override
  ConsumerState<_Workspace> createState() => _WorkspaceState();
}

enum _Busy { run, submit }

class _WorkspaceState extends ConsumerState<_Workspace> {
  final _code = TextEditingController();
  final _drafts = <String, String>{};
  late String _language;
  CodingRunResult? _result;
  _Busy? _busy;
  String? _error;

  CodingChallenge get _c => widget.view.challenge;
  bool get _real => widget.status.executionAvailable;

  List<String> get _languages {
    final offered = [
      for (final k in languageLabels.keys)
        if (_c.starterCode.containsKey(k)) k
    ];
    return _real ? offered.where(widget.status.languages.contains).toList() : offered;
  }

  String _starter(String lang) => _c.starterCode[lang] ?? '';

  @override
  void initState() {
    super.initState();
    final langs = _languages;
    _language = langs.contains('python') ? 'python' : (langs.isEmpty ? 'python' : langs.first);
    _code.text = _starter(_language);
  }

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  void _switchLanguage(String lang) {
    if (lang == _language) return;
    _drafts[_language] = _code.text;
    setState(() {
      _language = lang;
      _code.text = _drafts[lang] ?? _starter(lang);
      _result = null;
      _error = null;
    });
  }

  void _reset() => setState(() {
        _drafts.remove(_language);
        _code.text = _starter(_language);
      });

  void _load(CodingSubmission s) {
    if (_languages.contains(s.language) && s.language != _language) {
      _drafts[_language] = _code.text;
      _language = s.language;
    }
    setState(() {
      _code.text = s.code;
      _result = null;
      _error = null;
    });
  }

  Future<void> _go(_Busy kind) async {
    if (_code.text.trim().isEmpty) {
      setState(() => _error = 'Write some code first.');
      return;
    }
    setState(() {
      _busy = kind;
      _error = null;
    });
    final repo = ref.read(codingRepositoryProvider);
    final id = _c.id!;
    try {
      final r = kind == _Busy.run
          ? await repo.run(challengeId: id, language: _language, code: _code.text)
          : await repo.submit(challengeId: id, language: _language, code: _code.text);
      if (!mounted) return;
      setState(() => _result = r);
      if (kind == _Busy.submit) {
        ref.invalidate(codingSubmissionsProvider(id));
        ref.invalidate(codingChallengeProvider(id));
        ref.invalidate(codingChallengesProvider);
      }
    } catch (e) {
      if (mounted) setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final problem = _Problem(view: widget.view, executes: _real);
    final workspace = _buildWorkspace(context);
    return PageBody(maxWidth: 1400, children: [
      Align(
        alignment: Alignment.centerLeft,
        child: TextButton.icon(
          onPressed: () => context.go('/app/coding'),
          icon: const Icon(Icons.arrow_back, size: 18),
          label: const Text('All challenges'),
        ),
      ),
      const SizedBox(height: Gaps.sm),
      LayoutBuilder(builder: (context, box) {
        if (box.maxWidth >= 1000) {
          return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: 4, child: problem),
            const SizedBox(width: Gaps.lg),
            Expanded(flex: 5, child: workspace),
          ]);
        }
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          problem,
          const SizedBox(height: Gaps.lg),
          workspace,
        ]);
      }),
    ]);
  }

  Widget _buildWorkspace(BuildContext context) {
    final langs = _languages;
    final busy = _busy != null;
    if (langs.isEmpty) {
      return AppCard(
        child: Text(
            'None of the languages this challenge offers are available on the code '
            'execution service, so it cannot be run here.',
            style: context.text.bodyMedium),
      );
    }
    final submissions = ref.watch(codingSubmissionsProvider(_c.id!));
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      ExecutionBanner(status: widget.status),
      const SizedBox(height: Gaps.md),
      AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            SizedBox(
              width: 220,
              child: AppDropdown<String>(
                key: ValueKey('lang-$_language'),
                label: 'Language',
                value: _language,
                items: langs,
                labelOf: languageLabel,
                onChanged: busy ? null : (l) => l == null ? null : _switchLanguage(l),
              ),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: busy ? null : _reset,
              icon: const Icon(Icons.restart_alt, size: 18),
              label: const Text('Reset to starter'),
            ),
          ]),
          const SizedBox(height: Gaps.md),
          CodeEditor(controller: _code, enabled: !busy),
          const SizedBox(height: Gaps.xs),
          Text(
              'Read from standard input and print to standard output. Tab inserts spaces; '
              'press Esc then Tab to leave the editor. No syntax highlighting.',
              style: context.text.bodySmall
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
          if (_error != null) ...[
            const SizedBox(height: Gaps.sm),
            Text(_error!, style: TextStyle(color: context.colors.error)),
          ],
          const SizedBox(height: Gaps.md),
          Wrap(spacing: Gaps.sm, runSpacing: Gaps.sm, children: [
            if (_real) ...[
              AppButton(
                label: 'Run samples',
                icon: Icons.play_arrow,
                variant: AppButtonVariant.secondary,
                loading: _busy == _Busy.run,
                onPressed: busy ? null : () => _go(_Busy.run),
              ),
              AppButton(
                label: 'Submit',
                icon: Icons.send_outlined,
                loading: _busy == _Busy.submit,
                onPressed: busy ? null : () => _go(_Busy.submit),
              ),
            ] else
              AppButton(
                label: 'Save as practice (not run)',
                icon: Icons.save_outlined,
                loading: _busy == _Busy.submit,
                onPressed: busy ? null : () => _go(_Busy.submit),
              ),
          ]),
          if (_real)
            Padding(
              padding: const EdgeInsets.only(top: Gaps.sm),
              child: Text(
                  'Run checks the ${_c.sampleTests.length} sample test${_c.sampleTests.length == 1 ? '' : 's'} '
                  'and saves nothing. Submit checks all ${widget.view.testCount} tests, including hidden ones, '
                  'and saves the attempt.',
                  style: context.text.bodySmall
                      ?.copyWith(color: context.colors.onSurfaceVariant)),
            ),
        ]),
      ),
      if (_result != null) ...[
        const SizedBox(height: Gaps.md),
        CodingResultView(result: _result!),
      ],
      const SizedBox(height: Gaps.md),
      AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SectionHeader(title: 'Your attempts'),
          const SizedBox(height: Gaps.sm),
          submissions.when(
            loading: () => const Padding(
                padding: EdgeInsets.all(Gaps.md), child: LoadingState()),
            error: (e, _) => ErrorState(
                message: friendlyError(e),
                onRetry: () => ref.invalidate(codingSubmissionsProvider(_c.id!))),
            data: (items) => SubmissionHistory(items: items, onLoad: _load),
          ),
        ]),
      ),
    ]);
  }
}

class _Problem extends StatelessWidget {
  final CodingChallengeView view;
  final bool executes;
  const _Problem({required this.view, required this.executes});

  /// Plain-text statements with "Input", "Output" and "Example" headings.
  List<Widget> _statement(BuildContext context, String text) {
    const heads = {'Input', 'Output', 'Example'};
    final out = <Widget>[];
    for (final block in text.split('\n\n')) {
      final lines = block.split('\n');
      final isHead = heads.contains(lines.first.trim());
      out.add(Padding(
        padding: const EdgeInsets.only(bottom: Gaps.md),
        child: isHead
            ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(lines.first, style: context.text.titleSmall),
                if (lines.length > 1)
                  SelectableText(lines.skip(1).join('\n'), style: context.text.bodyMedium),
              ])
            : SelectableText(block, style: context.text.bodyMedium),
      ));
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final c = view.challenge;
    final hidden = view.testCount - c.sampleTests.length;
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(
              child: Text(c.title,
                  style: context.text.headlineSmall?.copyWith(fontWeight: FontWeight.w700))),
          if (view.solved)
            const StatusChip(label: 'Solved', tone: StatusTone.success, icon: Icons.check),
        ]),
        const SizedBox(height: Gaps.sm),
        Wrap(spacing: 6, runSpacing: 6, children: [
          StatusChip(label: c.difficulty.label, tone: difficultyTone(c.difficulty)),
          for (final t in c.tags) StatusChip(label: t),
        ]),
        const SizedBox(height: Gaps.lg),
        ..._statement(context, c.statement),
        const SectionHeader(title: 'Sample tests'),
        const SizedBox(height: Gaps.sm),
        for (var i = 0; i < c.sampleTests.length; i++) ...[
          Text('Sample ${i + 1}', style: context.text.titleSmall),
          const SizedBox(height: 4),
          MonoBlock(label: 'Input', text: c.sampleTests[i].input.trimRight()),
          MonoBlock(label: 'Expected output', text: c.sampleTests[i].expectedOutput),
        ],
        Text(
            !executes
                ? 'This challenge has ${view.testCount} tests ($hidden hidden). They are only used when code execution is set up; '
                    'saving a practice attempt does not run them.'
                : hidden > 0
                    ? 'Submitting also runs $hidden hidden test${hidden == 1 ? '' : 's'}. Their contents are never shown.'
                    : 'Submitting runs these tests.',
            style: context.text.bodySmall
                ?.copyWith(color: context.colors.onSurfaceVariant)),
      ]),
    );
  }
}
