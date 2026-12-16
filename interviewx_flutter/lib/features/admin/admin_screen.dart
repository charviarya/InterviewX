import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/constants/interview_options.dart';
import '../../core/constants/labels.dart';
import '../../core/errors/error_text.dart';
import '../../core/format.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_button.dart';
import '../../design_system/widgets/app_card.dart';
import '../../design_system/widgets/confirm_dialog.dart';
import '../../design_system/widgets/page_scaffold.dart';
import '../../design_system/widgets/section_header.dart';
import '../../design_system/widgets/stat_card.dart';
import '../../design_system/widgets/state_views.dart';
import '../../design_system/widgets/status_chip.dart';
import '../../state/admin_state.dart';
import '../../state/profile_state.dart';
import 'question_editor.dart';

enum AdminSection { overview, users, questions, reports }

String adminSectionLabel(AdminSection s) => switch (s) {
      AdminSection.overview => 'Overview',
      AdminSection.users => 'Users',
      AdminSection.questions => 'Question bank',
      AdminSection.reports => 'Reports',
    };

/// Administrator panel. The server re-checks the admin role on every call;
/// hiding this screen from other people is only a convenience.
class AdminScreen extends ConsumerStatefulWidget {
  const AdminScreen({super.key});

  @override
  ConsumerState<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends ConsumerState<AdminScreen> {
  AdminSection _section = AdminSection.overview;

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(profileProvider).asData?.value?.profile;
    // Make no admin call until the role is known. The server checks it again
    // on every call anyway.
    if (profile == null) {
      return const LoadingState(message: 'Loading');
    }
    if (profile.role != UserRole.admin) {
      return const EmptyState(
        icon: Icons.lock_outline,
        title: 'Administrators only',
        message: 'This page is for platform administrators.',
      );
    }
    return PageBody(children: [
      Text('Admin panel',
          style: context.text.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: Gaps.xs),
      Text(
          'Platform figures and management. Private answers and resume text are never shown here.',
          style: context.text.bodyLarge?.copyWith(color: context.colors.onSurfaceVariant)),
      const SizedBox(height: Gaps.lg),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SegmentedButton<AdminSection>(
          showSelectedIcon: false,
          segments: [
            for (final s in AdminSection.values)
              ButtonSegment(value: s, label: Text(adminSectionLabel(s))),
          ],
          selected: {_section},
          onSelectionChanged: (s) => setState(() => _section = s.first),
        ),
      ),
      const SizedBox(height: Gaps.lg),
      switch (_section) {
        AdminSection.overview => const _Overview(),
        AdminSection.users => _Users(selfId: profile.authUserId),
        AdminSection.questions => const _Questions(),
        AdminSection.reports => const _Reports(),
      },
    ]);
  }
}

// ---------------------------------------------------------------- overview

class _Overview extends ConsumerWidget {
  const _Overview();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(adminOverviewProvider);
    return data.when(
      loading: () => const Padding(
          padding: EdgeInsets.all(Gaps.xl), child: LoadingState(message: 'Loading')),
      error: (e, _) => ErrorState(
          message: friendlyError(e),
          onRetry: () => ref.invalidate(adminOverviewProvider)),
      data: (o) => o == null ? const SizedBox.shrink() : _OverviewBody(o: o),
    );
  }
}

class _OverviewBody extends StatelessWidget {
  final AdminOverview o;
  const _OverviewBody({required this.o});

  @override
  Widget build(BuildContext context) {
    final cards = [
      StatCard(
          icon: Icons.people_outline,
          label: 'Registered users',
          value: '${o.totalUsers}',
          hint:
              '${o.newUsers7d} new in 7 days · ${o.adminCount} admin${o.adminCount == 1 ? '' : 's'}'),
      StatCard(
          icon: Icons.bolt_outlined,
          label: 'Active users',
          value: '${o.activeUsers7d}',
          hint: 'Started an interview in 7 days'),
      StatCard(
          icon: Icons.play_circle_outline,
          label: 'Interviews',
          value: '${o.totalInterviews}',
          hint: '${o.inProgressInterviews} in progress'),
      StatCard(
          icon: Icons.task_alt,
          label: 'Completed interviews',
          value: '${o.completedInterviews}'),
      StatCard(
          icon: Icons.assessment_outlined,
          label: 'Reports',
          value: '${o.reportsCount}',
          hint: '${o.answersEvaluated} answers scored'),
      StatCard(
          icon: Icons.code,
          label: 'Coding submissions',
          value: '${o.codingSubmissions}'),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      LayoutBuilder(builder: (context, box) {
        final cols = box.maxWidth >= 560 ? 3 : 2;
        final w = (box.maxWidth - (cols - 1) * Gaps.md) / cols;
        return Wrap(spacing: Gaps.md, runSpacing: Gaps.md, children: [
          for (final c in cards) SizedBox(width: w, child: c),
        ]);
      }),
      const SizedBox(height: Gaps.md),
      _Health(o: o),
      const SizedBox(height: Gaps.md),
      AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SectionHeader(title: 'AI API usage', subtitle: 'Last 30 days'),
          const SizedBox(height: Gaps.sm),
          if (o.aiRequests30d == 0)
            Text('No AI requests were made.',
                style: context.text.bodyMedium
                    ?.copyWith(color: context.colors.onSurfaceVariant))
          else ...[
            _Line('Requests', '${o.aiRequests30d}'),
            _Line('Failed requests', '${o.aiFailures30d}'),
            _Line('Prompt tokens', '${o.aiPromptTokens30d}'),
            _Line('Completion tokens', '${o.aiCompletionTokens30d}'),
            if (o.aiAverageLatencyMs != null)
              _Line('Average latency', '${o.aiAverageLatencyMs} ms'),
            const Divider(height: Gaps.lg),
            for (final e in (o.aiRequestsByTask.entries.toList()
              ..sort((a, b) => b.value.compareTo(a.value))))
              _Line(e.key, '${e.value}'),
          ],
        ]),
      ),
      const SizedBox(height: Gaps.md),
      AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SectionHeader(
              title: 'Platform activity', subtitle: 'Audit-log events in the last 7 days'),
          const SizedBox(height: Gaps.sm),
          if (o.activityByAction7d.isEmpty)
            Text('No activity yet.',
                style: context.text.bodyMedium
                    ?.copyWith(color: context.colors.onSurfaceVariant))
          else
            for (final e in (o.activityByAction7d.entries.toList()
              ..sort((a, b) => b.value.compareTo(a.value))))
              _Line(e.key.replaceAll('_', ' '), '${e.value}'),
        ]),
      ),
    ]);
  }
}

class _Health extends StatelessWidget {
  final AdminOverview o;
  const _Health({required this.o});

  @override
  Widget build(BuildContext context) {
    Widget row(String label, bool ok, String detail,
            {String okLabel = 'OK', String badLabel = 'Not set up'}) =>
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(children: [
            Expanded(child: Text(label, style: context.text.bodyMedium)),
            Flexible(
              child: Text(detail,
                  textAlign: TextAlign.right,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.bodySmall
                      ?.copyWith(color: context.colors.onSurfaceVariant)),
            ),
            const SizedBox(width: Gaps.sm),
            StatusChip(
                label: ok ? okLabel : badLabel,
                tone: ok ? StatusTone.success : StatusTone.warning),
          ]),
        );
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionHeader(title: 'System health and integrations'),
        const SizedBox(height: Gaps.sm),
        row('Database', o.databaseOk, '${o.databaseLatencyMs} ms', badLabel: 'Down'),
        row(
            'AI provider',
            o.aiConfigured,
            o.aiConfigured
                ? '${o.aiProviderHost ?? ''} · ${o.aiModel ?? ''}'
                : 'Interviews use the question bank'),
        row('Code execution', o.codeExecutionConfigured,
            o.codeExecutionConfigured ? (o.codeExecutionHost ?? '') : 'Coding is practice-only'),
        row('Question bank', o.questionBankActive > 0,
            '${o.questionBankActive} active of ${o.questionBankTotal}',
            badLabel: 'Empty'),
        Padding(
          padding: const EdgeInsets.only(top: Gaps.xs),
          child: Text('Server time ${o.serverTime.toUtc().toIso8601String()}',
              style: context.text.bodySmall
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
        ),
      ]),
    );
  }
}

class _Line extends StatelessWidget {
  final String label;
  final String value;
  const _Line(this.label, this.value);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(children: [
          Expanded(child: Text(label, style: context.text.bodyMedium)),
          Text(value,
              style: context.text.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
        ]),
      );
}

void _toast(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}

// ------------------------------------------------------------------- users

class _Users extends ConsumerStatefulWidget {
  final UuidValue? selfId;
  const _Users({required this.selfId});

  @override
  ConsumerState<_Users> createState() => _UsersState();
}

class _UsersState extends ConsumerState<_Users> {
  final _search = TextEditingController();
  late Future<AdminUserPage> _future = _load();
  int _limit = 20;

  Future<AdminUserPage> _load() => ref.read(adminRepositoryProvider).users(
      search: _search.text.trim().isEmpty ? null : _search.text.trim(),
      limit: _limit);

  void _reload() => setState(() {
        _future = _load();
      });

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _changeRole(AdminUserRow r) async {
    final to = r.role == UserRole.admin ? UserRole.user : UserRole.admin;
    final ok = await showConfirmDialog(
      context,
      title: to == UserRole.admin
          ? 'Make ${r.fullName} an administrator?'
          : 'Remove admin rights?',
      message: to == UserRole.admin
          ? 'They will be able to manage users, reports and the question bank.'
          : '${r.fullName} will no longer be able to open the admin panel.',
      confirmLabel: to == UserRole.admin ? 'Make admin' : 'Make regular user',
      destructive: to == UserRole.user,
    );
    if (!ok || !mounted) return;
    try {
      await ref.read(adminRepositoryProvider).setRole(r.userId, to);
      _reload();
    } catch (e) {
      if (mounted) _toast(context, 'Could not change the role. ${friendlyError(e)}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Align(
        alignment: Alignment.centerLeft,
        child: SizedBox(
          width: 320,
          child: TextField(
            controller: _search,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _reload(),
            decoration: const InputDecoration(
                labelText: 'Search name or email', prefixIcon: Icon(Icons.search)),
          ),
        ),
      ),
      const SizedBox(height: Gaps.md),
      FutureBuilder<AdminUserPage>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Padding(
                padding: EdgeInsets.all(Gaps.xl),
                child: LoadingState(message: 'Loading users'));
          }
          if (snap.hasError) {
            return ErrorState(message: friendlyError(snap.error!), onRetry: _reload);
          }
          final page = snap.data!;
          if (page.items.isEmpty) {
            return const EmptyState(
                icon: Icons.person_search,
                title: 'No users match',
                message: 'Try another search.');
          }
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('Showing ${page.items.length} of ${page.total}',
                style: context.text.bodySmall
                    ?.copyWith(color: context.colors.onSurfaceVariant)),
            const SizedBox(height: Gaps.sm),
            for (final r in page.items)
              Padding(
                padding: const EdgeInsets.only(bottom: Gaps.sm),
                child: AppCard(
                  child: Row(children: [
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Wrap(
                            spacing: Gaps.sm,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(r.fullName, style: context.text.titleSmall),
                              StatusChip(
                                  label: r.role == UserRole.admin ? 'Admin' : 'User',
                                  tone: r.role == UserRole.admin
                                      ? StatusTone.info
                                      : StatusTone.neutral),
                            ]),
                        const SizedBox(height: 2),
                        Text(
                            '${r.email}  ·  joined ${formatDate(r.createdAt)}  ·  '
                            '${r.interviewCount} interview${r.interviewCount == 1 ? '' : 's'}'
                            '${r.lastInterviewAt == null ? '' : '  ·  last ${formatRelative(r.lastInterviewAt!)}'}',
                            style: context.text.bodySmall
                                ?.copyWith(color: context.colors.onSurfaceVariant)),
                      ]),
                    ),
                    const SizedBox(width: Gaps.sm),
                    if (r.userId == widget.selfId)
                      const StatusChip(label: 'You')
                    else
                      AppButton(
                        label: r.role == UserRole.admin ? 'Remove admin' : 'Make admin',
                        variant: AppButtonVariant.secondary,
                        onPressed: () => _changeRole(r),
                      ),
                  ]),
                ),
              ),
            if (page.items.length < page.total)
              Center(
                child: AppButton(
                  label: 'Show more',
                  variant: AppButtonVariant.secondary,
                  onPressed: () {
                    _limit += 20;
                    _reload();
                  },
                ),
              ),
          ]);
        },
      ),
    ]);
  }
}

// --------------------------------------------------------------- questions

class _Questions extends ConsumerStatefulWidget {
  const _Questions();

  @override
  ConsumerState<_Questions> createState() => _QuestionsState();
}

class _QuestionsState extends ConsumerState<_Questions> {
  final _search = TextEditingController();
  late Future<List<QuestionBank>> _future = _load();

  Future<List<QuestionBank>> _load() => ref.read(adminRepositoryProvider).questions(
      text: _search.text.trim().isEmpty ? null : _search.text.trim());

  void _reload() => setState(() {
        _future = _load();
      });

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _edit(QuestionBank? q) async {
    final saved = await showDialog<bool>(
        context: context, builder: (_) => QuestionEditor(question: q));
    if (saved == true) _reload();
  }

  Future<void> _delete(QuestionBank q) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete this question?',
      message:
          'It is removed from the bank and from everyone\'s bookmarks. Past interviews keep their own copy of the text.',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!ok || !mounted) return;
    try {
      await ref.read(adminRepositoryProvider).deleteQuestion(q.id!);
      _reload();
    } catch (e) {
      if (mounted) _toast(context, 'Could not delete it. ${friendlyError(e)}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Wrap(
          spacing: Gaps.md,
          runSpacing: Gaps.md,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 320,
              child: TextField(
                controller: _search,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _reload(),
                decoration: const InputDecoration(
                    labelText: 'Search questions', prefixIcon: Icon(Icons.search)),
              ),
            ),
            AppButton(label: 'Add question', icon: Icons.add, onPressed: () => _edit(null)),
          ]),
      const SizedBox(height: Gaps.md),
      FutureBuilder<List<QuestionBank>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Padding(
                padding: EdgeInsets.all(Gaps.xl),
                child: LoadingState(message: 'Loading questions'));
          }
          if (snap.hasError) {
            return ErrorState(message: friendlyError(snap.error!), onRetry: _reload);
          }
          final items = snap.data!;
          if (items.isEmpty) {
            return const EmptyState(
                icon: Icons.quiz_outlined,
                title: 'No questions',
                message: 'Add a question to the bank.');
          }
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('Showing the latest ${items.length}',
                style: context.text.bodySmall
                    ?.copyWith(color: context.colors.onSurfaceVariant)),
            const SizedBox(height: Gaps.sm),
            for (final q in items)
              Padding(
                padding: const EdgeInsets.only(bottom: Gaps.sm),
                child: AppCard(
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Wrap(spacing: Gaps.sm, runSpacing: 4, children: [
                          StatusChip(label: q.category.label),
                          StatusChip(label: q.difficulty.label),
                          StatusChip(label: q.subject, tone: StatusTone.info),
                          if (!q.isActive)
                            const StatusChip(label: 'Hidden', tone: StatusTone.warning),
                        ]),
                        const SizedBox(height: 4),
                        Text(q.text, style: context.text.bodyMedium),
                      ]),
                    ),
                    IconButton(
                        tooltip: 'Edit question',
                        icon: const Icon(Icons.edit_outlined),
                        onPressed: () => _edit(q)),
                    IconButton(
                        tooltip: 'Delete question',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _delete(q)),
                  ]),
                ),
              ),
          ]);
        },
      ),
    ]);
  }
}

// ----------------------------------------------------------------- reports

class _Reports extends ConsumerStatefulWidget {
  const _Reports();

  @override
  ConsumerState<_Reports> createState() => _ReportsState();
}

class _ReportsState extends ConsumerState<_Reports> {
  int _limit = 20;
  late Future<AdminReportPage> _future = _load();

  Future<AdminReportPage> _load() =>
      ref.read(adminRepositoryProvider).reports(limit: _limit);
  void _reload() => setState(() {
        _future = _load();
      });

  Future<void> _delete(AdminReportRow r) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete this report?',
      message:
          'The report for "${r.interviewTitle}" (${r.ownerName}) is removed. The interview and answers '
          'stay, and the owner can build the report again.',
      confirmLabel: 'Delete report',
      destructive: true,
    );
    if (!ok || !mounted) return;
    try {
      await ref.read(adminRepositoryProvider).deleteReport(r.interviewId);
      _reload();
    } catch (e) {
      if (mounted) _toast(context, 'Could not delete it. ${friendlyError(e)}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<AdminReportPage>(
      future: _future,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Padding(
              padding: EdgeInsets.all(Gaps.xl),
              child: LoadingState(message: 'Loading reports'));
        }
        if (snap.hasError) {
          return ErrorState(message: friendlyError(snap.error!), onRetry: _reload);
        }
        final page = snap.data!;
        if (page.items.isEmpty) {
          return const EmptyState(
              icon: Icons.assessment_outlined,
              title: 'No reports yet',
              message: 'Reports appear once users score an interview.');
        }
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(
              'Showing ${page.items.length} of ${page.total}. Report text is private to its owner and is not shown here.',
              style: context.text.bodySmall
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
          const SizedBox(height: Gaps.sm),
          for (final r in page.items)
            Padding(
              padding: const EdgeInsets.only(bottom: Gaps.sm),
              child: AppCard(
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Wrap(spacing: Gaps.sm, children: [
                        Text(r.interviewTitle, style: context.text.titleSmall),
                        StatusChip(
                            label: switch (r.source) {
                              ContentSource.ai => 'AI scored',
                              ContentSource.demo => 'Demo sample',
                              _ => 'Rule scored',
                            },
                            tone: r.source == ContentSource.ai
                                ? StatusTone.info
                                : StatusTone.neutral),
                      ]),
                      const SizedBox(height: 2),
                      Text(
                          '${r.ownerName} · ${r.ownerEmail} · ${formatDate(r.createdAt)} · score ${formatScore(r.overallScore)}',
                          style: context.text.bodySmall
                              ?.copyWith(color: context.colors.onSurfaceVariant)),
                    ]),
                  ),
                  IconButton(
                      tooltip: 'Delete report',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => _delete(r)),
                ]),
              ),
            ),
          if (page.items.length < page.total)
            Center(
              child: AppButton(
                label: 'Show more',
                variant: AppButtonVariant.secondary,
                onPressed: () {
                  _limit += 20;
                  _reload();
                },
              ),
            ),
        ]);
      },
    );
  }
}
