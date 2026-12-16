import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/constants/labels.dart';
import '../../core/errors/error_text.dart';
import '../../core/format.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_button.dart';
import '../../design_system/widgets/app_card.dart';
import '../../design_system/widgets/app_dropdown.dart';
import '../../design_system/widgets/confirm_dialog.dart';
import '../../design_system/widgets/page_scaffold.dart';
import '../../design_system/widgets/section_header.dart';
import '../../design_system/widgets/state_views.dart';
import '../../design_system/widgets/status_chip.dart';
import '../../state/ai_state.dart';
import '../../state/resume_state.dart';
import 'resume_widgets.dart';

/// Upload a resume, read its analysis and start an interview from it.
class ResumeTab extends ConsumerStatefulWidget {
  const ResumeTab({super.key});

  @override
  ConsumerState<ResumeTab> createState() => _ResumeTabState();
}

class _ResumeTabState extends ConsumerState<ResumeTab> {
  int? _selectedId;
  bool _uploading = false;
  bool _busy = false;
  String? _error;
  String? _targetRole; // role chosen for the next analysis; null = from analysis
  bool _roleTouched = false;

  void _toast(String message, {bool error = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: error ? context.colors.error : null,
    ));
  }

  Future<void> _upload() async {
    setState(() => _error = null);
    final PickedResume? picked;
    try {
      picked = await ref.read(resumePickerProvider)();
    } on StateError {
      setState(() => _error = 'That file is larger than 2 MB. Choose a smaller PDF or DOCX.');
      return;
    } catch (_) {
      setState(() => _error = 'The file could not be opened. Try another file.');
      return;
    }
    if (picked == null) return;
    setState(() => _uploading = true);
    try {
      final view = await ref.read(resumeRepositoryProvider).upload(picked.name, picked.bytes);
      ref.invalidate(resumesProvider);
      if (!mounted) return;
      setState(() {
        _selectedId = view.resume.id;
        _roleTouched = false;
      });
      _toast('Resume read and analysed.');
    } catch (e) {
      if (mounted) setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _reanalyze(ResumeView v, {required bool useAi}) async {
    if (useAi) {
      // Nothing on this page watches the AI status, so wait for it to load.
      String? host;
      try {
        host = (await ref.read(aiStatusProvider.future)).providerHost;
      } catch (_) {}
      if (!mounted) return;
      final ok = await showConfirmDialog(context,
          title: 'Analyze with AI?',
          message: 'The text of this resume, including any contact details in it, will be '
              'sent to the AI provider${host == null ? '' : ' ($host)'} to write the review. '
              'The file itself is not sent. Nothing is sent unless you confirm.',
          confirmLabel: 'Send and analyze');
      if (!ok) return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(resumeRepositoryProvider).analyze(
          resumeId: v.resume.id!,
          targetRole: _roleTouched ? _targetRole : v.analysis?.targetRole,
          useAi: useAi);
      ref.invalidate(resumesProvider);
      _toast(useAi ? 'AI analysis saved.' : 'Analysis updated.');
    } catch (e) {
      if (mounted) setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _delete(ResumeView v) async {
    final ok = await showConfirmDialog(context,
        title: 'Delete this resume?',
        message: 'The extracted text and the analysis of "${v.resume.fileName}" are deleted. '
            'Interviews you already took from it are kept. This cannot be undone.',
        confirmLabel: 'Delete',
        destructive: true);
    if (!ok) return;
    try {
      await ref.read(resumeRepositoryProvider).delete(v.resume.id!);
      ref.invalidate(resumesProvider);
      if (mounted) setState(() => _selectedId = null);
      _toast('Resume deleted.');
    } catch (e) {
      _toast(friendlyError(e), error: true);
    }
  }

  void _startInterview(ResumeView v) {
    final role = v.analysis?.targetRole;
    ref.read(startPrefillProvider.notifier).set(StartPrefill(
        resumeId: v.resume.id, jobRole: role != null && jobRoles.contains(role) ? role : null));
    context.go('/app/interview/new');
  }

  @override
  Widget build(BuildContext context) {
    final resumes = ref.watch(resumesProvider);
    return resumes.when(
      loading: () => const LoadingState(message: 'Loading your resumes'),
      error: (e, _) => ErrorState(
          message: friendlyError(e), onRetry: () => ref.invalidate(resumesProvider)),
      data: (list) {
        ResumeView? selected;
        for (final v in list) {
          if (v.resume.id == _selectedId) selected = v;
        }
        selected ??= list.isEmpty ? null : list.first;
        return PageBody(children: [
          Text('Resume analyzer',
              style: context.text.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: Gaps.xs),
          Text('Upload a PDF or DOCX to see your skills, strengths and gaps, and to practise '
              'questions drawn from your own resume.',
              style: context.text.bodyLarge?.copyWith(color: context.colors.onSurfaceVariant)),
          const SizedBox(height: Gaps.lg),
          _uploadCard(list.length),
          if (_error != null) ...[
            const SizedBox(height: Gaps.md),
            _ErrorBanner(message: _error!),
          ],
          const SizedBox(height: Gaps.lg),
          if (list.isEmpty)
            const AppCard(
              child: EmptyState(
                icon: Icons.description_outlined,
                title: 'No resume yet',
                message: 'Upload your resume above. It is analysed straight away, and no AI '
                    'is used unless you ask for it.',
              ),
            )
          else ...[
            if (list.length > 1) _picker(list, selected!),
            _report(selected!),
          ],
        ]);
      },
    );
  }

  Widget _uploadCard(int count) => AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SectionHeader(title: 'Upload your resume'),
          const SizedBox(height: Gaps.sm),
          Text(
              'PDF or DOCX, up to 2 MB, with selectable text (scanned images are not supported). '
              'Only the extracted text and its analysis are stored, and only for you. The file '
              'itself is not kept. You can delete a resume at any time.',
              style: context.text.bodyMedium
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
          const SizedBox(height: Gaps.md),
          Align(
            alignment: Alignment.centerLeft,
            child: AppButton(
              label: _uploading ? 'Reading your resume' : 'Choose PDF or DOCX',
              icon: Icons.upload_file_outlined,
              loading: _uploading,
              onPressed: count >= 10 ? null : _upload,
            ),
          ),
          if (count >= 10)
            Padding(
              padding: const EdgeInsets.only(top: Gaps.sm),
              child: Text('You have 10 resumes, the most you can keep. Delete one to add another.',
                  style: context.text.bodySmall),
            ),
        ]),
      );

  Widget _picker(List<ResumeView> list, ResumeView selected) => Padding(
        padding: const EdgeInsets.only(bottom: Gaps.md),
        child: Wrap(spacing: Gaps.sm, runSpacing: Gaps.sm, children: [
          for (final v in list)
            ChoiceChip(
              label: Text(v.resume.fileName),
              selected: v.resume.id == selected.resume.id,
              onSelected: (_) => setState(() {
                _selectedId = v.resume.id;
                _roleTouched = false;
              }),
            ),
        ]),
      );

  Widget _report(ResumeView v) {
    final a = v.analysis;
    final roles = [null, ...jobRoles.where((r) => r != customRoleLabel)];
    final current = _roleTouched ? _targetRole : a?.targetRole;
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.description_outlined, color: context.colors.primary),
          const SizedBox(width: Gaps.sm),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(v.resume.fileName,
                  style: context.text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              Text('${(v.resume.sizeBytes / 1024).ceil()} KB · uploaded ${formatDate(v.resume.createdAt)}',
                  style: context.text.bodySmall
                      ?.copyWith(color: context.colors.onSurfaceVariant)),
            ]),
          ),
          IconButton(
              tooltip: 'Delete resume',
              icon: const Icon(Icons.delete_outline),
              onPressed: _busy ? null : () => _delete(v)),
        ]),
        const SizedBox(height: Gaps.md),
        if (a == null)
          const Text('This resume has no analysis yet. Choose a role and analyze it below.')
        else ...[
          SourceChip(source: a.source, model: a.model),
          const SizedBox(height: Gaps.md),
          SelectableText(a.summary, style: context.text.bodyLarge),
          if (a.roleRelevanceScore != null)
            ReportBlock(
                title: 'Role relevance',
                child: SizedBox(
                    width: 360,
                    child: ScoreBar(
                        score: a.roleRelevanceScore!,
                        label: 'How well your skills cover what a ${a.targetRole ?? 'this role'} '
                            'usually needs'))),
        ],
        ReportBlock(
          title: 'Target role',
          child: Wrap(spacing: Gaps.md, runSpacing: Gaps.md, crossAxisAlignment: WrapCrossAlignment.center, children: [
            SizedBox(
              width: 280,
              child: AppDropdown<String?>(
                label: 'Role to compare against',
                value: current,
                items: roles,
                labelOf: (r) => r ?? 'Not specified',
                onChanged: _busy
                    ? null
                    : (r) => setState(() {
                          _targetRole = r;
                          _roleTouched = true;
                        }),
              ),
            ),
            AppButton(
              label: 'Re-analyze',
              icon: Icons.refresh,
              variant: AppButtonVariant.secondary,
              loading: _busy,
              onPressed: _busy ? null : () => _reanalyze(v, useAi: false),
            ),
            Tooltip(
              message: v.aiAvailable ? 'Sends the resume text to the AI provider' : (v.aiUnavailableReason ?? 'AI is not available'),
              child: AppButton(
                label: 'Analyze with AI',
                icon: Icons.auto_awesome,
                variant: AppButtonVariant.secondary,
                onPressed: (_busy || !v.aiAvailable) ? null : () => _reanalyze(v, useAi: true),
              ),
            ),
          ]),
        ),
        if (!v.aiAvailable)
          Padding(
            padding: const EdgeInsets.only(top: Gaps.sm),
            child: Text('${v.aiUnavailableReason ?? 'AI is not available.'} The analysis above is calculated by rules.',
                style: context.text.bodySmall
                    ?.copyWith(color: context.colors.onSurfaceVariant)),
          ),
        if (a != null) ...[
          ReportBlock(
              title: 'Detected skills (${a.skills.length})',
              child: a.skills.isEmpty
                  ? const Text('No skills from the app\'s skill list were found.')
                  : ChipWrap(items: a.skills)),
          if (a.strengths.isNotEmpty)
            ReportBlock(title: 'Strengths', child: Bullets(items: a.strengths)),
          if (a.improvements.isNotEmpty)
            ReportBlock(title: 'Areas for improvement', child: Bullets(items: a.improvements)),
          if (a.missingSkills.isNotEmpty)
            ReportBlock(
                title: 'Skills to add for ${a.targetRole ?? 'the role'}',
                child: ChipWrap(items: a.missingSkills, tone: StatusTone.warning)),
          if (a.experience.isNotEmpty)
            ReportBlock(title: 'Work experience', child: Bullets(items: a.experience)),
          if (a.projects.isNotEmpty)
            ReportBlock(title: 'Projects', child: Bullets(items: a.projects)),
          if (a.education.isNotEmpty)
            ReportBlock(title: 'Education', child: Bullets(items: a.education)),
          if (a.certifications.isNotEmpty)
            ReportBlock(title: 'Certifications', child: Bullets(items: a.certifications)),
          if (a.recommendedQuestions.isNotEmpty)
            ReportBlock(title: 'Recommended questions', child: Bullets(items: a.recommendedQuestions)),
          const SizedBox(height: Gaps.lg),
          Text(
              'Reading a resume by rules is best-effort: unusual layouts can hide or merge '
              'entries. Check the lists above against your resume.',
              style: context.text.bodySmall
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
        ],
        const SizedBox(height: Gaps.lg),
        AppButton(
          label: 'Start an interview from this resume',
          icon: Icons.play_circle_outline,
          onPressed: _busy ? null : () => _startInterview(v),
        ),
      ]),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  final String message;
  const _ErrorBanner({required this.message});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(Gaps.md),
        decoration: BoxDecoration(
          color: context.colors.error.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(Radii.md),
          border: Border.all(color: context.colors.error.withValues(alpha: 0.4)),
        ),
        child: Row(children: [
          Icon(Icons.error_outline, color: context.colors.error),
          const SizedBox(width: Gaps.sm),
          Expanded(child: SelectableText(message)),
        ]),
      );
}
