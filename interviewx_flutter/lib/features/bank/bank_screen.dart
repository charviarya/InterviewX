import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/constants/interview_options.dart';
import '../../core/constants/labels.dart';
import '../../core/errors/error_text.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_button.dart';
import '../../design_system/widgets/app_card.dart';
import '../../design_system/widgets/app_dropdown.dart';
import '../../design_system/widgets/page_scaffold.dart';
import '../../design_system/widgets/state_views.dart';
import '../../design_system/widgets/status_chip.dart';
import '../../state/bank_state.dart';

StatusTone difficultyTone(Difficulty d) => switch (d) {
      Difficulty.beginner => StatusTone.success,
      Difficulty.intermediate => StatusTone.warning,
      Difficulty.advanced => StatusTone.danger,
    };

/// The question bank: search, filter, bookmark, read explanations and try a
/// question as a self-check. Model answers are fetched one question at a time.
class BankScreen extends ConsumerStatefulWidget {
  const BankScreen({super.key});

  @override
  ConsumerState<BankScreen> createState() => _BankScreenState();
}

class _BankScreenState extends ConsumerState<BankScreen> {
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    _search.text = ref.read(bankQueryProvider).text;
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _update(BankQuery Function(BankQuery q) change) =>
      ref.read(bankQueryProvider.notifier).set(change(ref.read(bankQueryProvider)));

  @override
  Widget build(BuildContext context) {
    final query = ref.watch(bankQueryProvider);
    final page = ref.watch(bankProvider);
    final subjects = page.asData?.value?.subjects ?? const <String>[];
    return PageBody(children: [
      Text('Question bank',
          style: context.text.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: Gaps.xs),
      Text('Browse questions by category, difficulty and subject. Bookmark the ones you want to revisit.',
          style: context.text.bodyLarge?.copyWith(color: context.colors.onSurfaceVariant)),
      const SizedBox(height: Gaps.lg),
      Wrap(spacing: Gaps.md, runSpacing: Gaps.md, crossAxisAlignment: WrapCrossAlignment.center, children: [
        SizedBox(
          width: 280,
          child: TextField(
            controller: _search,
            textInputAction: TextInputAction.search,
            onSubmitted: (v) => _update((q) => q.copyWith(text: v.trim())),
            decoration: InputDecoration(
              labelText: 'Search questions',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _search.text.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _search.clear();
                        _update((q) => q.copyWith(text: ''));
                      }),
            ),
            onChanged: (_) => setState(() {}),
          ),
        ),
        SizedBox(
          width: 180,
          child: AppDropdown<QuestionCategory?>(
            key: ValueKey('cat-${query.category}'),
            label: 'Category',
            value: query.category,
            items: [null, ...QuestionCategory.values],
            labelOf: (c) => c?.label ?? 'All categories',
            onChanged: (c) => _update((q) => q.copyWith(category: () => c)),
          ),
        ),
        SizedBox(
          width: 180,
          child: AppDropdown<Difficulty?>(
            key: ValueKey('diff-${query.difficulty}'),
            label: 'Difficulty',
            value: query.difficulty,
            items: [null, ...Difficulty.values],
            labelOf: (d) => d?.label ?? 'All levels',
            onChanged: (d) => _update((q) => q.copyWith(difficulty: () => d)),
          ),
        ),
        SizedBox(
          width: 200,
          child: AppDropdown<String?>(
            key: ValueKey('subj-${query.subject}-${subjects.length}'),
            label: 'Technology / subject',
            value: subjects.contains(query.subject) ? query.subject : null,
            items: [null, ...subjects],
            labelOf: (s) => s ?? 'All subjects',
            onChanged: (s) => _update((q) => q.copyWith(subject: () => s)),
          ),
        ),
        FilterChip(
          avatar: Icon(query.bookmarkedOnly ? Icons.bookmark : Icons.bookmark_border, size: 18),
          label: const Text('Bookmarked'),
          selected: query.bookmarkedOnly,
          onSelected: (v) => _update((q) => q.copyWith(bookmarkedOnly: v)),
        ),
        if (query.hasFilters)
          AppButton(
            label: 'Clear filters',
            icon: Icons.filter_alt_off_outlined,
            variant: AppButtonVariant.ghost,
            onPressed: () {
              _search.clear();
              ref.read(bankQueryProvider.notifier).set(const BankQuery());
            },
          ),
      ]),
      const SizedBox(height: Gaps.lg),
      page.when(
        loading: () => const Padding(
            padding: EdgeInsets.all(Gaps.xl), child: LoadingState(message: 'Loading questions')),
        error: (e, _) => ErrorState(
            message: friendlyError(e), onRetry: () => ref.invalidate(bankProvider)),
        data: (p) {
          if (p == null) return const SizedBox.shrink();
          if (p.total == 0) {
            return EmptyState(
              icon: query.bookmarkedOnly ? Icons.bookmark_border : Icons.filter_alt_off_outlined,
              title: query.bookmarkedOnly && !query.hasFilters
                  ? 'No bookmarks yet'
                  : (query.hasFilters ? 'Nothing matches' : 'No questions yet'),
              message: query.bookmarkedOnly && query.text.isEmpty
                  ? 'Bookmark a question with the bookmark icon and it will be listed here.'
                  : (query.hasFilters
                      ? 'No question fits this search or these filters.'
                      : 'Questions will appear here.'),
            );
          }
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('Showing ${p.items.length} of ${p.total}',
                style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant)),
            const SizedBox(height: Gaps.sm),
            for (final item in p.items)
              Padding(
                padding: const EdgeInsets.only(bottom: Gaps.sm),
                child: _QuestionCard(key: ValueKey(item.question.id), item: item),
              ),
            if (p.items.length < p.total)
              Center(
                child: AppButton(
                  label: 'Show more',
                  variant: AppButtonVariant.secondary,
                  onPressed: () => _update((q) => q.copyWith(limit: q.limit + 20)),
                ),
              ),
          ]);
        },
      ),
    ]);
  }
}

class _QuestionCard extends ConsumerStatefulWidget {
  final QuestionBankItem item;
  const _QuestionCard({super.key, required this.item});

  @override
  ConsumerState<_QuestionCard> createState() => _QuestionCardState();
}

class _QuestionCardState extends ConsumerState<_QuestionCard> {
  late bool _bookmarked = widget.item.bookmarked;
  bool _showAnswer = false;
  bool _saving = false;

  QuestionBank get q => widget.item.question;

  Future<void> _toggle() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      final now = await ref.read(bankRepositoryProvider).toggleBookmark(q.id!);
      if (!mounted) return;
      setState(() => _bookmarked = now);
      if (!now && ref.read(bankQueryProvider).bookmarkedOnly) ref.invalidate(bankProvider);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text('Could not update the bookmark. ${friendlyError(e)}')));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(Gaps.md),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Wrap(spacing: Gaps.sm, runSpacing: 4, children: [
              StatusChip(label: q.category.label),
              StatusChip(label: q.difficulty.label, tone: difficultyTone(q.difficulty)),
              StatusChip(label: q.subject, tone: StatusTone.info),
              if (q.topic != null && q.topic!.isNotEmpty) StatusChip(label: q.topic!),
            ]),
          ),
          IconButton(
            tooltip: _bookmarked ? 'Remove bookmark' : 'Bookmark this question',
            icon: Icon(_bookmarked ? Icons.bookmark : Icons.bookmark_border,
                color: _bookmarked ? context.colors.primary : null),
            onPressed: _saving ? null : _toggle,
          ),
        ]),
        const SizedBox(height: Gaps.sm),
        Text(q.text, style: context.text.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
        if (q.hint != null && q.hint!.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text('Hint: ${q.hint}',
              style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant)),
        ],
        const SizedBox(height: Gaps.sm),
        Wrap(spacing: Gaps.sm, runSpacing: Gaps.xs, children: [
          AppButton(
            label: 'Practice this question',
            icon: Icons.edit_note,
            onPressed: () => showDialog<void>(
                context: context, builder: (_) => PracticeDialog(questionId: q.id!, text: q.text)),
          ),
          AppButton(
            label: _showAnswer ? 'Hide explanation' : 'View explanation',
            icon: _showAnswer ? Icons.expand_less : Icons.expand_more,
            variant: AppButtonVariant.secondary,
            onPressed: () => setState(() => _showAnswer = !_showAnswer),
          ),
        ]),
        if (_showAnswer) _Answer(questionId: q.id!),
      ]),
    );
  }
}

/// The explanation and model answer, fetched when first opened.
class _Answer extends ConsumerWidget {
  final int questionId;
  const _Answer({required this.questionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(bankQuestionProvider(questionId));
    return Padding(
      padding: const EdgeInsets.only(top: Gaps.md),
      child: detail.when(
        loading: () => const Padding(
            padding: EdgeInsets.all(Gaps.md), child: LoadingState(message: 'Loading')),
        error: (e, _) => ErrorState(
            message: friendlyError(e),
            onRetry: () => ref.invalidate(bankQuestionProvider(questionId))),
        data: (item) => AnswerBlock(question: item.question),
      ),
    );
  }
}

/// Explanation and model answer for one question.
class AnswerBlock extends StatelessWidget {
  final QuestionBank question;
  const AnswerBlock({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    final explanation = question.explanation;
    final model = question.sampleAnswer;
    if ((explanation == null || explanation.isEmpty) && (model == null || model.isEmpty)) {
      return Text('There is no explanation for this question yet.',
          style: context.text.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant));
    }
    Widget section(String title, String body) => Padding(
          padding: const EdgeInsets.only(bottom: Gaps.sm),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: context.text.labelLarge?.copyWith(color: context.colors.primary)),
            const SizedBox(height: 2),
            SelectableText(body, style: context.text.bodyMedium),
          ]),
        );
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(Gaps.md),
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(Radii.md),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (explanation != null && explanation.isNotEmpty) section('Explanation', explanation),
        if (model != null && model.isNotEmpty) section('Model answer', model),
      ]),
    );
  }
}

/// Self-check for one question: write an answer, then reveal the model
/// answer. Nothing is sent or scored; it is practice only.
class PracticeDialog extends ConsumerStatefulWidget {
  final int questionId;
  final String text;
  const PracticeDialog({super.key, required this.questionId, required this.text});

  @override
  ConsumerState<PracticeDialog> createState() => PracticeDialogState();
}

class PracticeDialogState extends ConsumerState<PracticeDialog> {
  final _controller = TextEditingController();
  bool _revealed = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Practice this question'),
      content: SizedBox(
        width: 560,
        child: SingleChildScrollView(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            Text(widget.text, style: context.text.titleMedium),
            const SizedBox(height: Gaps.md),
            TextField(
              controller: _controller,
              minLines: 4,
              maxLines: 8,
              decoration: const InputDecoration(
                  labelText: 'Your answer',
                  alignLabelWithHint: true,
                  helperText: 'A self-check: your answer stays on this screen and is not scored or saved.'),
            ),
            if (_revealed) ...[
              const SizedBox(height: Gaps.md),
              _Answer(questionId: widget.questionId),
              const SizedBox(height: Gaps.sm),
              Text('Compare your answer with the model answer and note what you missed.',
                  style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant)),
            ],
          ]),
        ),
      ),
      actions: [
        AppButton(
            label: 'Close', variant: AppButtonVariant.ghost, onPressed: () => Navigator.pop(context)),
        if (!_revealed)
          AppButton(
              label: 'Reveal model answer',
              icon: Icons.visibility_outlined,
              onPressed: () => setState(() => _revealed = true)),
      ],
    );
  }
}
