import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/constants/labels.dart';
import '../../core/errors/error_text.dart';
import '../../core/export/file_download.dart';
import '../../core/export/report_csv.dart';
import '../../core/export/report_pdf.dart';
import '../../core/format.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_button.dart';
import '../../design_system/widgets/app_card.dart';
import '../../design_system/widgets/app_dropdown.dart';
import '../../design_system/widgets/confirm_dialog.dart';
import '../../design_system/widgets/page_scaffold.dart';
import '../../design_system/widgets/state_views.dart';
import '../../design_system/widgets/status_chip.dart';
import '../../state/dashboard_state.dart';
import '../../state/history_state.dart';
import '../../state/profile_state.dart';

String sortLabel(HistorySort s) => switch (s) {
      HistorySort.newest => 'Newest first',
      HistorySort.oldest => 'Oldest first',
      HistorySort.highestScore => 'Highest score',
      HistorySort.lowestScore => 'Lowest score',
    };

StatusTone statusTone(SessionStatus s) => switch (s) {
      SessionStatus.completed => StatusTone.success,
      SessionStatus.inProgress || SessionStatus.paused => StatusTone.info,
      SessionStatus.abandoned => StatusTone.neutral,
    };

bool isUnfinished(SessionStatus s) =>
    s == SessionStatus.inProgress || s == SessionStatus.paused;

/// Every interview the user has started, with search, filters, sorting,
/// resume, report, export and delete.
class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    _search.text = ref.read(historyQueryProvider).search;
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _update(HistoryQuery Function(HistoryQuery q) change) {
    final notifier = ref.read(historyQueryProvider.notifier);
    notifier.set(change(ref.read(historyQueryProvider)));
  }

  @override
  Widget build(BuildContext context) {
    final query = ref.watch(historyQueryProvider);
    final page = ref.watch(historyProvider);
    return PageBody(children: [
      Text('Interview history',
          style: context.text.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: Gaps.xs),
      Text('Every interview you have started. Open a report, pick up where you left off, or export.',
          style: context.text.bodyLarge?.copyWith(color: context.colors.onSurfaceVariant)),
      const SizedBox(height: Gaps.lg),
      Wrap(spacing: Gaps.md, runSpacing: Gaps.md, crossAxisAlignment: WrapCrossAlignment.center, children: [
        SizedBox(
          width: 280,
          child: TextField(
            controller: _search,
            textInputAction: TextInputAction.search,
            onSubmitted: (v) => _update((q) => q.copyWith(search: v.trim())),
            decoration: InputDecoration(
              labelText: 'Search title, role or #id',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _search.text.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _search.clear();
                        _update((q) => q.copyWith(search: ''));
                      }),
            ),
            onChanged: (_) => setState(() {}),
          ),
        ),
        SizedBox(
          width: 170,
          child: AppDropdown<InterviewType?>(
            key: ValueKey('type-${query.type}'),
            label: 'Type',
            value: query.type,
            items: [null, ...InterviewType.values],
            labelOf: (t) => t?.label ?? 'All types',
            onChanged: (t) => _update((q) => q.copyWith(type: () => t)),
          ),
        ),
        SizedBox(
          width: 170,
          child: AppDropdown<SessionStatus?>(
            key: ValueKey('status-${query.status}'),
            label: 'Status',
            value: query.status,
            items: [null, ...SessionStatus.values],
            labelOf: (t) => t?.label ?? 'All statuses',
            onChanged: (t) => _update((q) => q.copyWith(status: () => t)),
          ),
        ),
        SizedBox(
          width: 170,
          child: AppDropdown<Difficulty?>(
            key: ValueKey('difficulty-${query.difficulty}'),
            label: 'Difficulty',
            value: query.difficulty,
            items: [null, ...Difficulty.values],
            labelOf: (t) => t?.label ?? 'All levels',
            onChanged: (t) => _update((q) => q.copyWith(difficulty: () => t)),
          ),
        ),
        SizedBox(
          width: 170,
          child: AppDropdown<HistorySort>(
            key: ValueKey('sort-${query.sort}'),
            label: 'Sort by',
            value: query.sort,
            items: HistorySort.values,
            labelOf: sortLabel,
            onChanged: (s) => _update((q) => q.copyWith(sort: s)),
          ),
        ),
        if (query.hasFilters)
          AppButton(
            label: 'Clear filters',
            icon: Icons.filter_alt_off_outlined,
            variant: AppButtonVariant.ghost,
            onPressed: () {
              _search.clear();
              ref.read(historyQueryProvider.notifier).set(HistoryQuery(sort: query.sort));
            },
          ),
      ]),
      const SizedBox(height: Gaps.lg),
      page.when(
        loading: () => const Padding(
            padding: EdgeInsets.all(Gaps.xl), child: LoadingState(message: 'Loading history')),
        error: (e, _) => ErrorState(
            message: friendlyError(e), onRetry: () => ref.invalidate(historyProvider)),
        data: (p) {
          if (p == null) return const SizedBox.shrink();
          if (p.total == 0) {
            return query.hasFilters
                ? const EmptyState(
                    icon: Icons.filter_alt_off_outlined,
                    title: 'Nothing matches',
                    message: 'No interview fits this search or these filters.')
                : EmptyState(
                    icon: Icons.history,
                    title: 'No interviews yet',
                    message: 'Interviews you start will be listed here.',
                    actionLabel: 'Start an interview',
                    onAction: () => context.go('/app/interview/new'));
          }
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('Showing ${p.items.length} of ${p.total}',
                style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant)),
            const SizedBox(height: Gaps.sm),
            for (final item in p.items)
              Padding(padding: const EdgeInsets.only(bottom: Gaps.sm), child: _Row(key: ValueKey(item.id), item: item)),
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

class _Row extends ConsumerStatefulWidget {
  final HistoryItem item;
  const _Row({super.key, required this.item});

  @override
  ConsumerState<_Row> createState() => _RowState();
}

class _RowState extends ConsumerState<_Row> {
  bool _busy = false;

  HistoryItem get item => widget.item;

  void _toast(String m) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(m)));
  }

  Future<void> _delete() async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete this interview?',
      message: '"${item.title}" will be deleted with its questions, answers, scores and report. '
          'This cannot be undone.',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref.read(historyRepositoryProvider).delete(item.id);
      ref.invalidate(historyProvider);
      ref.invalidate(dashboardProvider);
      _toast('Interview deleted.');
    } catch (e) {
      _toast('Could not delete it. ${friendlyError(e)}');
      if (mounted) setState(() => _busy = false);
    }
  }

  String get _baseName {
    final d = item.startedAt.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return 'interviewx-report-${item.id}-${d.year}-${two(d.month)}-${two(d.day)}';
  }

  Future<void> _export(String kind) async {
    setState(() => _busy = true);
    try {
      final view = await ref.read(historyRepositoryProvider).report(item.id);
      final bool ok;
      if (kind == 'csv') {
        // A byte-order mark makes Excel read the file as UTF-8.
        final bytes = Uint8List.fromList([0xEF, 0xBB, 0xBF, ...utf8.encode(buildReportCsv(view))]);
        ok = downloadBytes('$_baseName.csv', bytes, 'text/csv;charset=utf-8');
      } else {
        final profile = ref.read(profileProvider).value?.profile;
        final fonts = ReportFonts(
          regular: await rootBundle.load('assets/fonts/Roboto-Regular.ttf'),
          bold: await rootBundle.load('assets/fonts/Roboto-Bold.ttf'),
          italic: await rootBundle.load('assets/fonts/Roboto-Italic.ttf'),
        );
        final bytes = await buildReportPdf(
          view,
          ReportOwner(
              name: profile?.fullName ?? 'InterviewX user',
              email: profile?.email ?? '',
              targetRole: profile?.targetRole),
          fonts,
        );
        ok = downloadBytes('$_baseName.pdf', bytes, 'application/pdf');
      }
      if (!ok) _toast('Downloads are only available in the web app.');
    } catch (e) {
      _toast('Could not export the report. ${friendlyError(e)}');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final unfinished = isUnfinished(item.status);
    final details = [
      item.jobRole,
      item.interviewType.label,
      item.difficulty.label,
      formatDate(item.startedAt),
      formatDuration(item.durationSeconds),
      '${item.answeredCount}/${item.questionCount} answered',
    ].join('  ·  ');

    final actions = <Widget>[
      if (unfinished)
        AppButton(
            label: 'Resume',
            icon: Icons.play_arrow,
            onPressed: _busy ? null : () => context.go('/app/interview/${item.id}'))
      else if (item.hasReport)
        AppButton(
            label: 'View report',
            icon: Icons.assessment_outlined,
            onPressed: _busy ? null : () => context.go('/app/interview/${item.id}/report'))
      else
        AppButton(
            label: 'Open',
            icon: Icons.open_in_new,
            variant: AppButtonVariant.secondary,
            onPressed: _busy ? null : () => context.go('/app/interview/${item.id}')),
      if (item.hasReport)
        PopupMenuButton<String>(
          tooltip: 'Export report',
          enabled: !_busy,
          icon: const Icon(Icons.download_outlined),
          onSelected: _export,
          itemBuilder: (_) => const [
            PopupMenuItem(value: 'pdf', child: Text('Download PDF')),
            PopupMenuItem(value: 'csv', child: Text('Export CSV')),
          ],
        ),
      IconButton(
        tooltip: 'Delete interview',
        icon: const Icon(Icons.delete_outline),
        onPressed: _busy ? null : _delete,
      ),
    ];

    return AppCard(
      padding: const EdgeInsets.all(Gaps.md),
      child: LayoutBuilder(builder: (context, box) {
        final narrow = box.maxWidth < 640;
        final info = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Wrap(spacing: Gaps.sm, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: [
            Text(item.title,
                style: context.text.titleMedium, maxLines: 2, overflow: TextOverflow.ellipsis),
            StatusChip(label: item.status.label, tone: statusTone(item.status)),
          ]),
          const SizedBox(height: 4),
          Text('#${item.id}  ·  $details',
              style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant)),
        ]);
        final score = Column(mainAxisSize: MainAxisSize.min, children: [
          Text(formatScore(item.score),
              style: context.text.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
          Text('score', style: context.text.labelSmall?.copyWith(color: context.colors.onSurfaceVariant)),
        ]);
        final bar = Row(mainAxisSize: MainAxisSize.min, children: [
          if (_busy)
            const Padding(
                padding: EdgeInsets.all(12),
                child: SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))),
          ...actions,
        ]);
        if (narrow) {
          return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(child: info),
              const SizedBox(width: Gaps.md),
              score,
            ]),
            const SizedBox(height: Gaps.sm),
            Wrap(children: [bar]),
          ]);
        }
        return Row(children: [
          Expanded(child: info),
          const SizedBox(width: Gaps.md),
          score,
          const SizedBox(width: Gaps.md),
          bar,
        ]);
      }),
    );
  }
}
