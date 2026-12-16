import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/constants/labels.dart';
import '../../core/errors/error_text.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_card.dart';
import '../../design_system/widgets/app_dropdown.dart';
import '../../design_system/widgets/page_scaffold.dart';
import '../../design_system/widgets/state_views.dart';
import '../../design_system/widgets/status_chip.dart';
import '../../state/coding_state.dart';
import 'coding_widgets.dart';

/// The list of coding challenges with search and filters.
class CodingListScreen extends ConsumerStatefulWidget {
  const CodingListScreen({super.key});

  @override
  ConsumerState<CodingListScreen> createState() => _CodingListScreenState();
}

class _CodingListScreenState extends ConsumerState<CodingListScreen> {
  final _search = TextEditingController();
  Difficulty? _difficulty;
  String? _tag;
  bool _unsolvedOnly = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<CodingChallengeView> _filter(List<CodingChallengeView> all) {
    final q = _search.text.trim().toLowerCase();
    return [
      for (final v in all)
        if ((_difficulty == null || v.challenge.difficulty == _difficulty) &&
            (_tag == null || v.challenge.tags.contains(_tag)) &&
            (!_unsolvedOnly || !v.solved) &&
            (q.isEmpty ||
                v.challenge.title.toLowerCase().contains(q) ||
                v.challenge.tags.any((t) => t.toLowerCase().contains(q))))
          v,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final challenges = ref.watch(codingChallengesProvider);
    final status = ref.watch(codingStatusProvider);
    return PageBody(children: [
      Text('Coding practice',
          style: context.text.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: Gaps.xs),
      Text('Solve problems in your own language. Read the input, print the answer.',
          style: context.text.bodyLarge
              ?.copyWith(color: context.colors.onSurfaceVariant)),
      const SizedBox(height: Gaps.lg),
      status.when(
        data: (s) => ExecutionBanner(status: s),
        loading: () => const SizedBox.shrink(),
        error: (_, _) => const SizedBox.shrink(),
      ),
      const SizedBox(height: Gaps.lg),
      challenges.when(
        loading: () => const Padding(
            padding: EdgeInsets.all(Gaps.xl), child: LoadingState(message: 'Loading challenges')),
        error: (e, _) => ErrorState(
            message: friendlyError(e),
            onRetry: () => ref.invalidate(codingChallengesProvider)),
        data: (all) {
          if (all.isEmpty) {
            return const EmptyState(
                icon: Icons.code,
                title: 'No challenges yet',
                message: 'Coding challenges will appear here.');
          }
          final shown = _filter(all);
          final solved = all.where((v) => v.solved).length;
          final tags = ({for (final v in all) ...v.challenge.tags}.toList()..sort());
          return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Wrap(spacing: Gaps.md, runSpacing: Gaps.md, crossAxisAlignment: WrapCrossAlignment.center, children: [
              SizedBox(
                width: 260,
                child: TextField(
                  controller: _search,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(
                      labelText: 'Search challenges', prefixIcon: Icon(Icons.search)),
                ),
              ),
              SizedBox(
                width: 200,
                child: AppDropdown<String?>(
                  key: ValueKey('tag-$_tag'),
                  label: 'Topic',
                  value: _tag,
                  items: [null, ...tags],
                  labelOf: (t) => t ?? 'All topics',
                  onChanged: (t) => setState(() => _tag = t),
                ),
              ),
              Text('$solved of ${all.length} solved',
                  style: context.text.bodyMedium
                      ?.copyWith(color: context.colors.onSurfaceVariant)),
            ]),
            const SizedBox(height: Gaps.md),
            Wrap(spacing: Gaps.sm, runSpacing: Gaps.sm, children: [
              ChoiceChip(
                  label: const Text('All levels'),
                  selected: _difficulty == null,
                  onSelected: (_) => setState(() => _difficulty = null)),
              for (final d in Difficulty.values)
                ChoiceChip(
                    label: Text(d.label),
                    selected: _difficulty == d,
                    onSelected: (_) => setState(() => _difficulty = d)),
              FilterChip(
                  label: const Text('Not solved yet'),
                  selected: _unsolvedOnly,
                  onSelected: (v) => setState(() => _unsolvedOnly = v)),
            ]),
            const SizedBox(height: Gaps.lg),
            if (shown.isEmpty)
              const EmptyState(
                  icon: Icons.filter_alt_off_outlined,
                  title: 'Nothing matches',
                  message: 'Try a different search or clear a filter.')
            else
              LayoutBuilder(builder: (context, box) {
                final cols = box.maxWidth >= 900 ? 3 : (box.maxWidth >= 560 ? 2 : 1);
                final w = (box.maxWidth - (cols - 1) * Gaps.md) / cols;
                return Wrap(spacing: Gaps.md, runSpacing: Gaps.md, children: [
                  for (final v in shown) SizedBox(width: w, child: _ChallengeCard(view: v)),
                ]);
              }),
          ]);
        },
      ),
    ]);
  }
}

class _ChallengeCard extends StatelessWidget {
  final CodingChallengeView view;
  const _ChallengeCard({required this.view});

  @override
  Widget build(BuildContext context) {
    final c = view.challenge;
    return AppCard(
      onTap: () => context.go('/app/coding/${c.id}'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(
              child: Text(c.title,
                  style: context.text.titleMedium, maxLines: 2, overflow: TextOverflow.ellipsis)),
          if (view.solved)
            Icon(Icons.check_circle, color: context.palette.success, semanticLabel: 'Solved'),
        ]),
        const SizedBox(height: Gaps.sm),
        Wrap(spacing: 6, runSpacing: 6, children: [
          StatusChip(label: c.difficulty.label, tone: difficultyTone(c.difficulty)),
          for (final t in c.tags) StatusChip(label: t),
        ]),
        const SizedBox(height: Gaps.sm),
        Text(
          view.attempts == 0
              ? '${view.testCount} tests · not tried yet'
              : '${view.testCount} tests · ${view.attempts} attempt${view.attempts == 1 ? '' : 's'}',
          style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant),
        ),
      ]),
    );
  }
}
