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
import '../../design_system/widgets/app_text_field.dart';
import '../../design_system/widgets/page_scaffold.dart';
import '../../design_system/widgets/section_header.dart';
import '../../design_system/widgets/status_chip.dart';
import '../../state/resume_state.dart';
import 'resume_widgets.dart';

const _minLength = 60;
const _maxLength = 8000;

/// Paste a job description to see what it asks for, how your resume matches,
/// and start an interview tailored to it.
class JobDescriptionTab extends ConsumerStatefulWidget {
  const JobDescriptionTab({super.key});

  @override
  ConsumerState<JobDescriptionTab> createState() => _JobDescriptionTabState();
}

class _JobDescriptionTabState extends ConsumerState<JobDescriptionTab> {
  final _text = TextEditingController();
  String? _role;
  int? _resumeId;
  bool _busy = false;
  String? _error;
  JobDescriptionAnalysis? _result;
  String _analysedText = '';

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _analyze() async {
    final text = _text.text.trim();
    if (text.length < _minLength) {
      setState(() => _error = 'Paste at least $_minLength characters of the job description.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final r = await ref.read(resumeRepositoryProvider).analyzeJobDescription(
          text: text, targetRole: _role, resumeId: _resumeId);
      if (mounted) {
        setState(() {
          _result = r;
          _analysedText = text;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _startInterview() {
    final guess = _result?.roleGuess ?? _role;
    ref.read(startPrefillProvider.notifier).set(StartPrefill(
          jobDescription: _analysedText,
          resumeId: _resumeId,
          jobRole: guess != null && jobRoles.contains(guess) ? guess : null,
          experience: _result?.experienceLevelGuess,
        ));
    context.go('/app/interview/new');
  }

  @override
  Widget build(BuildContext context) {
    final resumes = ref.watch(resumesProvider).asData?.value ?? const <ResumeView>[];
    final roles = [null, ...jobRoles.where((r) => r != customRoleLabel)];
    final r = _result;
    return PageBody(children: [
      Text('Job description analysis',
          style: context.text.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: Gaps.xs),
      Text('Paste a job posting to see the skills it asks for, how your resume compares, '
          'and practise an interview built around it.',
          style: context.text.bodyLarge?.copyWith(color: context.colors.onSurfaceVariant)),
      const SizedBox(height: Gaps.lg),
      AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SectionHeader(title: 'Paste the job description'),
          const SizedBox(height: Gaps.md),
          AppTextField(
            controller: _text,
            label: 'Job description',
            hint: 'Responsibilities, requirements, nice-to-haves…',
            maxLines: 10,
            maxLength: _maxLength,
            onChanged: (_) => setState(() => _error = null),
          ),
          const SizedBox(height: Gaps.md),
          Wrap(spacing: Gaps.md, runSpacing: Gaps.md, children: [
            SizedBox(
              width: 280,
              child: AppDropdown<String?>(
                label: 'Target role (optional)',
                value: _role,
                items: roles,
                labelOf: (x) => x ?? 'Not specified',
                onChanged: (x) => setState(() => _role = x),
              ),
            ),
            if (resumes.isNotEmpty)
              SizedBox(
                width: 280,
                child: AppDropdown<int?>(
                  label: 'Compare with my resume',
                  value: _resumeId,
                  items: [null, for (final v in resumes) v.resume.id],
                  labelOf: (id) => id == null
                      ? 'Do not compare'
                      : resumes.firstWhere((v) => v.resume.id == id).resume.fileName,
                  onChanged: (id) => setState(() => _resumeId = id),
                ),
              ),
          ]),
          const SizedBox(height: Gaps.md),
          Text('Analysed on the server by fixed rules. Nothing is sent to an AI provider.',
              style: context.text.bodySmall
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
          if (_error != null) ...[
            const SizedBox(height: Gaps.sm),
            Text(_error!, style: TextStyle(color: context.colors.error)),
          ],
          const SizedBox(height: Gaps.md),
          Align(
            alignment: Alignment.centerLeft,
            child: AppButton(
              label: 'Analyze job description',
              icon: Icons.search,
              loading: _busy,
              onPressed: _busy ? null : _analyze,
            ),
          ),
        ]),
      ),
      if (r != null) ...[
        const SizedBox(height: Gaps.lg),
        _result_(r),
      ],
    ]);
  }

  Widget _result_(JobDescriptionAnalysis r) {
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Wrap(spacing: Gaps.sm, runSpacing: Gaps.sm, children: [
          const SourceChip(source: ContentSource.computed),
          if (r.roleGuess != null)
            StatusChip(label: r.roleGuess!, tone: StatusTone.info, icon: Icons.badge_outlined),
          if (r.experienceLevelGuess != null)
            StatusChip(label: r.experienceLevelGuess!.label, tone: StatusTone.neutral),
          if (r.yearsRequired != null)
            StatusChip(
                label: '${r.yearsRequired}+ years asked',
                tone: StatusTone.neutral,
                icon: Icons.schedule),
        ]),
        if (r.matchScore != null) ...[
          ReportBlock(
              title: 'Match with ${r.resumeName ?? 'your resume'}',
              child: SizedBox(
                  width: 360,
                  child: ScoreBar(
                      score: r.matchScore!,
                      label: '${r.matchedSkills.length} of ${r.matchedSkills.length + r.missingSkills.length} '
                          'required skills found on your resume'))),
          if (r.missingSkills.isNotEmpty)
            ReportBlock(
                title: 'Required, but not on your resume',
                child: ChipWrap(items: r.missingSkills, tone: StatusTone.warning)),
          if (r.matchedSkills.isNotEmpty)
            ReportBlock(
                title: 'Required and on your resume',
                child: ChipWrap(items: r.matchedSkills, tone: StatusTone.success)),
        ] else if (r.requiredSkills.isNotEmpty)
          ReportBlock(title: 'Required skills', child: ChipWrap(items: r.requiredSkills)),
        if (r.preferredSkills.isNotEmpty)
          ReportBlock(
              title: 'Nice to have',
              child: ChipWrap(items: r.preferredSkills, tone: StatusTone.neutral)),
        if (r.responsibilities.isNotEmpty)
          ReportBlock(title: 'What the job involves', child: Bullets(items: r.responsibilities)),
        if (r.suggestedSubjects.isNotEmpty)
          ReportBlock(
              title: 'Subjects to practise', child: ChipWrap(items: r.suggestedSubjects)),
        if (r.suggestedQuestions.isNotEmpty)
          ReportBlock(title: 'Questions you may be asked', child: Bullets(items: r.suggestedQuestions)),
        if (r.notes.isNotEmpty)
          ReportBlock(title: 'Notes', child: Bullets(items: r.notes)),
        const SizedBox(height: Gaps.lg),
        AppButton(
          label: 'Start an interview for this job',
          icon: Icons.play_circle_outline,
          onPressed: _startInterview,
        ),
      ]),
    );
  }
}
