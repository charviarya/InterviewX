import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/api/client.dart';
import '../../core/constants/interview_options.dart';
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
import '../../design_system/widgets/state_views.dart';
import '../../design_system/widgets/status_chip.dart';
import '../../state/ai_state.dart';
import '../../state/interview_state.dart';
import '../../state/profile_state.dart';
import '../../state/resume_state.dart';
import '../../state/voice_state.dart';
import 'interview_form.dart';

class StartInterviewScreen extends ConsumerWidget {
  const StartInterviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    return profile.when(
      loading: () => const LoadingState(),
      error: (e, _) => ErrorState(
          message: friendlyError(e),
          onRetry: () => ref.read(profileProvider.notifier).refresh()),
      data: (me) => me == null
          ? const SizedBox.shrink()
          : _StartForm(initial: InterviewForm.fromProfile(me)),
    );
  }
}

class _StartForm extends ConsumerStatefulWidget {
  final InterviewForm initial;
  const _StartForm({required this.initial});

  @override
  ConsumerState<_StartForm> createState() => _StartFormState();
}

class _StartFormState extends ConsumerState<_StartForm> {
  bool get _ai => aiAvailable(ref.watch(aiStatusProvider));
  bool get _canListen => ref.watch(speechRecognizerProvider).supported;
  bool get _canSpeak => ref.watch(speechSynthesizerProvider).supported;

  late InterviewForm _form = widget.initial;
  late final _customRole = TextEditingController(text: widget.initial.customRole);
  final _customCount = TextEditingController();
  final _jobDescription = TextEditingController();
  bool _starting = false;
  String? _serverError;

  @override
  void initState() {
    super.initState();
    // Values handed over by the resume or job-description page.
    final p = ref.read(startPrefillProvider);
    if (p != null) {
      var f = _form;
      if (p.jobRole != null) f = f.copyWith(roleChoice: p.jobRole, customRole: '');
      if (p.experience != null) f = f.copyWith(experience: p.experience);
      if (p.jobDescription != null) {
        f = f.copyWith(jobDescription: p.jobDescription);
        _jobDescription.text = p.jobDescription!;
      }
      if (p.resumeId != null) f = f.copyWith(resumeId: p.resumeId);
      _form = f;
      Future.microtask(() {
        if (mounted) ref.read(startPrefillProvider.notifier).clear();
      });
    }
  }

  @override
  void dispose() {
    _customRole.dispose();
    _customCount.dispose();
    _jobDescription.dispose();
    super.dispose();
  }

  void _update(InterviewForm Function(InterviewForm) change) =>
      setState(() {
        _form = change(_form);
        _serverError = null;
      });

  Future<void> _start() async {
    final problem = _form.validate();
    if (problem != null) {
      setState(() => _serverError = problem);
      return;
    }
    setState(() {
      _starting = true;
      _serverError = null;
    });
    try {
      final view = await client.interview.createInterview(
          _form.toConfig(aiAvailable: aiAvailable(ref.read(aiStatusProvider))));
      ref.invalidate(activeInterviewProvider);
      if (!mounted) return;
      context.go('/app/interview/${view.session.id}', extra: view.notice);
    } catch (e) {
      if (mounted) setState(() => _serverError = friendlyError(e));
    } finally {
      if (mounted) setState(() => _starting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final problem = _form.validate();
    final wide = context.screenWidth >= 1000;

    final options = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _roleCard(),
        const SizedBox(height: Gaps.lg),
        _interviewCard(),
        const SizedBox(height: Gaps.lg),
        _answerCard(),
        const SizedBox(height: Gaps.lg),
        _contextCard(),
      ],
    );
    final summary = _SummaryCard(
      form: _form,
      problem: problem ?? _serverError,
      starting: _starting,
      onStart: problem == null ? _start : null,
    );

    return PageBody(maxWidth: 1100, children: [
      Text('Start an interview',
          style: context.text.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: Gaps.xs),
      Text('Choose how you want to practise. You can pause or end at any time.',
          style: context.text.bodyLarge
              ?.copyWith(color: context.colors.onSurfaceVariant)),
      const SizedBox(height: Gaps.lg),
      const _ResumeBanner(),
      _SourceNote(status: ref.watch(aiStatusProvider)),
      const SizedBox(height: Gaps.lg),
      if (wide)
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(flex: 3, child: options),
          const SizedBox(width: Gaps.lg),
          Expanded(flex: 2, child: summary),
        ])
      else ...[options, const SizedBox(height: Gaps.lg), summary],
    ]);
  }

  // ---------------------------------------------------------------- cards

  Widget _roleCard() => AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SectionHeader(title: 'Role and experience'),
          const SizedBox(height: Gaps.md),
          AppDropdown<String>(
            label: 'Job role',
            value: _form.roleChoice,
            items: [...jobRoles, customRoleLabel],
            labelOf: (r) => r,
            onChanged: (v) =>
                v == null ? null : _update((f) => f.copyWith(roleChoice: v)),
          ),
          if (_form.roleChoice == customRoleLabel) ...[
            const SizedBox(height: Gaps.md),
            AppTextField(
              controller: _customRole,
              label: 'Custom role',
              hint: 'For example: Site Reliability Engineer',
              maxLength: 80,
              onChanged: (v) => _update((f) => f.copyWith(customRole: v)),
            ),
          ],
          const SizedBox(height: Gaps.md),
          _ChipGroup<ExperienceLevel>(
            label: 'Experience level',
            values: ExperienceLevel.values,
            selected: _form.experience,
            labelOf: (e) => e.label,
            onSelected: (v) => _update((f) => f.copyWith(experience: v)),
          ),
        ]),
      );

  Widget _interviewCard() {
    final limit = maxQuestionsForDuration(_form.duration);
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionHeader(title: 'Interview'),
        const SizedBox(height: Gaps.md),
        _ChipGroup<InterviewType>(
          label: 'Interview type',
          values: InterviewType.values,
          selected: _form.type,
          labelOf: (t) => '${t.label} interview',
          onSelected: (v) => _update((f) => f.copyWith(type: v)),
        ),
        if (interviewTypeUsesSubjects(_form.type)) ...[
          const SizedBox(height: Gaps.md),
          Text('Subjects (optional)', style: context.text.labelLarge),
          const SizedBox(height: 2),
          Text('Leave empty to include every subject.',
              style: context.text.bodySmall
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
          const SizedBox(height: Gaps.sm),
          Wrap(spacing: Gaps.sm, runSpacing: Gaps.sm, children: [
            for (final s in technicalSubjects)
              FilterChip(
                label: Text(s),
                selected: _form.subjects.contains(s),
                onSelected: (on) => _update((f) => f.copyWith(
                    subjects: on
                        ? {...f.subjects, s}
                        : ({...f.subjects}..remove(s)))),
              ),
          ]),
        ],
        const SizedBox(height: Gaps.md),
        _ChipGroup<Difficulty>(
          label: 'Difficulty',
          values: Difficulty.values,
          selected: _form.difficulty,
          labelOf: (d) => d.label,
          onSelected: (v) => _update((f) => f.copyWith(difficulty: v)),
        ),
        const SizedBox(height: Gaps.md),
        _ChipGroup<int>(
          label: 'Interview duration',
          values: interviewDurations,
          selected: _form.duration,
          labelOf: (m) => '$m minutes',
          onSelected: (v) => _update((f) => f.copyWith(duration: v)),
        ),
        const SizedBox(height: Gaps.md),
        Text('Number of questions', style: context.text.labelLarge),
        const SizedBox(height: Gaps.sm),
        Wrap(spacing: Gaps.sm, runSpacing: Gaps.sm, children: [
          for (final n in questionPresets)
            ChoiceChip(
              label: Text('$n'),
              selected: _form.questionPreset == n,
              onSelected: (_) => _update((f) => f.copyWith(questionPreset: n)),
            ),
          ChoiceChip(
            label: const Text('Custom'),
            selected: _form.questionPreset == null,
            onSelected: (_) => _update((f) => f.copyWith(questionPreset: null)),
          ),
        ]),
        if (_form.questionPreset == null) ...[
          const SizedBox(height: Gaps.md),
          SizedBox(
            width: 220,
            child: AppTextField(
              controller: _customCount,
              label: 'Questions (1–$limit)',
              keyboardType: TextInputType.number,
              maxLength: 2,
              onChanged: (v) => _update((f) => f.copyWith(customCount: v)),
            ),
          ),
        ],
        const SizedBox(height: Gaps.xs),
        Text('At most $limit questions fit in ${_form.duration} minutes.',
            style: context.text.bodySmall
                ?.copyWith(color: context.colors.onSurfaceVariant)),
      ]),
    );
  }

  Widget _answerCard() => AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SectionHeader(title: 'How you answer'),
          const SizedBox(height: Gaps.md),
          Text('Answer mode', style: context.text.labelLarge),
          const SizedBox(height: Gaps.sm),
          Wrap(spacing: Gaps.sm, runSpacing: Gaps.sm, children: [
            for (final m in AnswerMode.values)
              Tooltip(
                message: m == AnswerMode.text || _canListen
                    ? ''
                    : "This browser can't turn speech into text",
                child: ChoiceChip(
                  label: Text(m.label),
                  selected: _form.answerMode == m,
                  onSelected: m == AnswerMode.text || _canListen
                      ? (_) => _update((f) => f.copyWith(answerMode: m))
                      : null,
                ),
              ),
          ]),
          const SizedBox(height: Gaps.xs),
          Text(
              !_canListen
                  ? 'Voice answers need speech recognition, which this browser does not have. '
                      'Use Chrome or Edge to answer by voice; you can still type here.'
                  : _form.answerMode == AnswerMode.text
                      ? 'You type your answers.'
                      : 'Your browser asks for microphone access the first time you record. '
                          'You can edit what was heard before submitting, and you can type '
                          'instead at any time. InterviewX never records or stores audio, only '
                          'the text you submit. Chrome and Edge may send the audio to their own '
                          'speech service to turn it into text.',
              key: const ValueKey('answer-mode-note'),
              style: context.text.bodySmall
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
          const SizedBox(height: Gaps.md),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Let AI write the questions'),
            subtitle: Text(_ai
                ? 'Written for your role, level and job description. If the AI is '
                    'unavailable, the built-in question bank is used and you are told.'
                : 'AI is not set up on this server, so questions come from the built-in bank.'),
            value: _ai && _form.useAi,
            onChanged: _ai ? (v) => _update((f) => f.copyWith(useAi: v)) : null,
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Enable hints'),
            subtitle: const Text('Show a hint button on each question.'),
            value: _form.hints,
            onChanged: (v) => _update((f) => f.copyWith(hints: v)),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Enable timer'),
            subtitle: const Text('Show the time used against your chosen duration.'),
            value: _form.timer,
            onChanged: (v) => _update((f) => f.copyWith(timer: v)),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Enable follow-up questions'),
            subtitle: Text(_ai
                ? 'The interviewer may ask one question based on what you just said.'
                : 'Needs an AI provider, which is not set up on this server.'),
            value: _ai && _form.followUps,
            onChanged: _ai ? (v) => _update((f) => f.copyWith(followUps: v)) : null,
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Enable question reading'),
            subtitle: Text(_canSpeak
                ? 'Each question is read aloud by your browser. You can replay, pause or stop it.'
                : "This browser can't read text aloud."),
            value: _canSpeak && _form.readAloud,
            onChanged: _canSpeak ? (v) => _update((f) => f.copyWith(readAloud: v)) : null,
          ),
        ]),
      );

  Widget _contextCard() {
    final resumes = ref.watch(resumesProvider).asData?.value ?? const <ResumeView>[];
    final knownResume = resumes.any((v) => v.resume.id == _form.resumeId);
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionHeader(
            title: 'Resume and job description (optional)',
            subtitle: 'Questions are tailored to them. With AI, the model writes them; '
                'without AI, the app builds some from fixed templates and labels them "Calculated".'),
        const SizedBox(height: Gaps.md),
        if (resumes.isEmpty)
          Row(children: [
            Expanded(
              child: Text('No resume uploaded yet.', style: context.text.bodyMedium),
            ),
            AppButton(
              label: 'Upload a resume',
              icon: Icons.upload_file_outlined,
              variant: AppButtonVariant.secondary,
              onPressed: () => context.go('/app/resume'),
            ),
          ])
        else
          AppDropdown<int?>(
            label: 'Use my resume',
            value: knownResume ? _form.resumeId : null,
            items: [null, for (final v in resumes) v.resume.id],
            labelOf: (id) => id == null
                ? 'Do not use a resume'
                : resumes.firstWhere((v) => v.resume.id == id).resume.fileName,
            onChanged: (id) => _update((f) => f.copyWith(resumeId: id)),
          ),
        const SizedBox(height: Gaps.md),
        AppTextField(
          controller: _jobDescription,
          label: 'Paste the job description',
          maxLines: 6,
          maxLength: maxJobDescriptionLength,
          onChanged: (v) => _update((f) => f.copyWith(jobDescription: v)),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => context.go('/app/resume?tab=job'),
            icon: const Icon(Icons.search, size: 18),
            label: const Text('Analyze a job description first'),
          ),
        ),
      ]),
    );
  }
}

/// A labelled group of single-choice chips.
class _ChipGroup<T> extends StatelessWidget {
  final String label;
  final List<T> values;
  final T selected;
  final String Function(T) labelOf;
  final ValueChanged<T> onSelected;

  const _ChipGroup({
    required this.label,
    required this.values,
    required this.selected,
    required this.labelOf,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: context.text.labelLarge),
        const SizedBox(height: Gaps.sm),
        Wrap(spacing: Gaps.sm, runSpacing: Gaps.sm, children: [
          for (final v in values)
            ChoiceChip(
              label: Text(labelOf(v)),
              selected: v == selected,
              onSelected: (_) => onSelected(v),
            ),
        ]),
      ]);
}

class _SummaryCard extends StatelessWidget {
  final InterviewForm form;
  final String? problem;
  final bool starting;
  final VoidCallback? onStart;

  const _SummaryCard({
    required this.form,
    required this.problem,
    required this.starting,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) => AppCard(
        gradient: true,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SectionHeader(title: 'Your interview'),
          const SizedBox(height: Gaps.md),
          Text(form.jobRole.isEmpty ? 'Choose a role' : form.jobRole,
              style: context.text.titleLarge),
          const SizedBox(height: Gaps.xs),
          Text(form.experience.label,
              style: context.text.bodyMedium
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
          const SizedBox(height: Gaps.md),
          Text(form.summary, style: context.text.bodyMedium),
          if (interviewTypeUsesSubjects(form.type) && form.subjects.isNotEmpty) ...[
            const SizedBox(height: Gaps.sm),
            Text('Subjects: ${form.subjects.join(', ')}',
                style: context.text.bodySmall),
          ],
          if (problem != null) ...[
            const SizedBox(height: Gaps.md),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.error_outline, size: 18, color: context.colors.error),
              const SizedBox(width: Gaps.sm),
              Expanded(
                  child: Text(problem!,
                      style: TextStyle(color: context.colors.error))),
            ]),
          ],
          const SizedBox(height: Gaps.lg),
          AppButton(
            label: 'Start interview',
            icon: Icons.play_arrow,
            expand: true,
            loading: starting,
            onPressed: onStart,
          ),
        ]),
      );
}

/// Offers to continue an interview that was left unfinished.
class _ResumeBanner extends ConsumerWidget {
  const _ResumeBanner();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = ref.watch(activeInterviewProvider).asData?.value;
    if (active == null) return const SizedBox.shrink();
    final answered = active.answers.length;
    final total = active.questions.length;
    return Padding(
      padding: const EdgeInsets.only(bottom: Gaps.md),
      child: AppCard(
        gradient: true,
        child: Row(children: [
          Icon(Icons.history, color: context.colors.primary),
          const SizedBox(width: Gaps.md),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('You have an unfinished interview', style: context.text.titleSmall),
              const SizedBox(height: 2),
              Text('${active.session.title} · $answered of $total answered',
                  style: context.text.bodySmall
                      ?.copyWith(color: context.colors.onSurfaceVariant)),
            ]),
          ),
          const SizedBox(width: Gaps.sm),
          AppButton(
            label: 'Resume',
            variant: AppButtonVariant.secondary,
            onPressed: () => context.go('/app/interview/${active.session.id}'),
          ),
        ]),
      ),
    );
  }
}

/// Plain statement of where the questions come from, based on what the server
/// reports. It never claims AI until the server has confirmed it.
class _SourceNote extends StatelessWidget {
  final AsyncValue<AiStatus> status;
  const _SourceNote({required this.status});

  @override
  Widget build(BuildContext context) {
    final (chip, tone, icon, text) = status.when(
      loading: () => (
        'Checking AI',
        StatusTone.neutral,
        Icons.hourglass_empty,
        'Checking whether AI is available…',
      ),
      error: (_, _) => (
        'Question bank',
        StatusTone.warning,
        Icons.menu_book_outlined,
        'Could not check whether AI is available, so the built-in question bank will be used.',
      ),
      data: (d) => d.configured
          ? (
              'AI available',
              StatusTone.success,
              Icons.auto_awesome,
              'Questions and follow-ups can be written by AI (${d.model ?? 'model'} via '
                  '${d.providerHost ?? 'your provider'}). Anything not written by AI is labelled.',
            )
          : (
              'Question bank',
              StatusTone.info,
              Icons.menu_book_outlined,
              'AI is not set up on this server. Questions come from the built-in question '
                  'bank. An administrator can enable AI with an API key.',
            ),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: Gaps.sm),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        StatusChip(label: chip, tone: tone, icon: icon),
        const SizedBox(width: Gaps.sm),
        Expanded(
          child: Text(text,
              style: context.text.bodySmall
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
        ),
      ]),
    );
  }
}
