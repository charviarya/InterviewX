import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/constants/interview_options.dart';
import '../../core/errors/error_text.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_button.dart';
import '../../design_system/widgets/app_card.dart';
import '../../design_system/widgets/confirm_dialog.dart';
import '../../design_system/widgets/page_scaffold.dart';
import '../../design_system/widgets/state_views.dart';
import '../../design_system/widgets/status_chip.dart';
import '../../state/interview_state.dart';
import '../../state/theme_state.dart';
import '../../state/voice_state.dart';
import 'interview_clock.dart';
import 'interview_summary.dart';
import 'voice_controllers.dart';
import 'voice_widgets.dart';

/// The live interview: one question at a time, with a timer, hints, pause,
/// skip and end. All progress is stored on the server after every action, so
/// a refresh or lost connection never loses submitted answers; what the user
/// is still typing is kept as a local draft.
class InterviewRoomScreen extends ConsumerStatefulWidget {
  final int interviewId;
  final String? notice;
  const InterviewRoomScreen({super.key, required this.interviewId, this.notice});

  @override
  ConsumerState<InterviewRoomScreen> createState() => _InterviewRoomScreenState();
}

class _InterviewRoomScreenState extends ConsumerState<InterviewRoomScreen> {
  final _answer = TextEditingController();
  final _clock = InterviewClock();
  Timer? _ticker;
  Timer? _draftDebounce;
  int _ticks = 0;
  bool _synced = false;
  bool _busy = false;
  bool _submitting = false;
  bool _showHint = false;
  bool _timeUpShown = false;
  bool _noticeVisible = true;
  int? _questionId;
  int _questionStartElapsed = 0;
  int? _autoReadQuestionId;
  late final VoiceAnswerController _voice;
  late final QuestionReader _reader;

  @override
  void initState() {
    super.initState();
    _reader = QuestionReader(synthesizer: ref.read(speechSynthesizerProvider))
      ..addListener(_refresh);
    _voice = VoiceAnswerController(
      recognizer: ref.read(speechRecognizerProvider),
      text: _answer,
      locale: ref.read(speechLocaleProvider),
      // The microphone must not hear the question being read out.
      beforeStart: _reader.stop,
    )..addListener(_refresh);
    _answer.addListener(_scheduleDraftSave);
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _onTick());
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _voice.dispose();
    _reader.dispose();
    _ticker?.cancel();
    _draftDebounce?.cancel();
    _answer.removeListener(_scheduleDraftSave);
    _answer.dispose();
    super.dispose();
  }

  // ------------------------------------------------------------- helpers

  InterviewNotifier get _notifier =>
      ref.read(interviewProvider(widget.interviewId).notifier);

  String _draftKey(int questionId) => 'draft_${widget.interviewId}_$questionId';

  void _scheduleDraftSave() {
    final id = _questionId;
    if (id == null) return;
    _draftDebounce?.cancel();
    _draftDebounce = Timer(const Duration(milliseconds: 400), () {
      final prefs = ref.read(sharedPreferencesProvider);
      final text = _answer.text;
      if (text.isEmpty) {
        prefs.remove(_draftKey(id));
      } else {
        prefs.setString(_draftKey(id), text);
      }
    });
  }

  void _clearDraft(int questionId) =>
      ref.read(sharedPreferencesProvider).remove(_draftKey(questionId));

  /// Takes over the server's view of the interview. Resets per-question state
  /// when the current question changed.
  void _sync(InterviewView view) {
    _clock.sync(view.session.elapsedSeconds,
        running: view.session.status == SessionStatus.inProgress);
    if (view.session.status != SessionStatus.inProgress) {
      _voice.abort();
      _reader.stop();
    }
    final qid = view.currentQuestionId;
    if (qid != _questionId) {
      _questionId = qid;
      _showHint = false;
      _voice.reset();
      _reader.stop();
      _autoReadQuestionId = null;
      final current = view.questions.where((q) => q.id == qid).firstOrNull;
      if (current != null &&
          view.session.readAloudEnabled &&
          _reader.supported &&
          view.session.status == SessionStatus.inProgress) {
        _autoReadQuestionId = qid;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _questionId == qid) _reader.speak(current.text);
        });
      }
      _questionStartElapsed = _clock.elapsed;
      final draft = qid == null
          ? null
          : ref.read(sharedPreferencesProvider).getString(_draftKey(qid));
      // Setting text triggers the draft listener; harmless, it re-saves it.
      _answer.text = draft ?? '';
    }
    _synced = true;
  }

  void _onTick() {
    if (!mounted || !_synced) return;
    final view = ref.read(interviewProvider(widget.interviewId)).asData?.value;
    if (view == null || view.session.status != SessionStatus.inProgress) return;
    setState(() {});
    _ticks++;
    if (_ticks % 30 == 0) {
      _notifier.heartbeat(_clock.elapsed).catchError((_) {});
    }
    final s = view.session;
    if (s.timerEnabled &&
        !_timeUpShown &&
        _clock.elapsed >= s.durationMinutes * 60) {
      _timeUpShown = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _showTimeUp());
    }
  }

  void _toast(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _guard(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } catch (e) {
      _toast(friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  // ------------------------------------------------------------- actions

  Future<void> _submit(InterviewQuestion q) async {
    // Stop listening first so the box holds exactly what the user sees.
    _voice.abort();
    _reader.stop();
    final text = _answer.text.trim();
    if (text.isEmpty) {
      _toast('Write an answer before submitting, or skip the question.');
      return;
    }
    final elapsed = _clock.elapsed;
    final spent = elapsed - _questionStartElapsed;
    await _guard(() async {
      setState(() => _submitting = true);
      try {
        final view = await _notifier.submit(
            questionId: q.id!,
            text: text,
            timeSpentSeconds: spent,
            elapsedSeconds: elapsed,
            inputMode: _voice.usedVoice ? AnswerInputMode.voice : AnswerInputMode.text);
        _clearDraft(q.id!);
        // For example: a follow-up could not be generated, so we moved on.
        if (view.notice != null) _toast(view.notice!);
      } finally {
        if (mounted) setState(() => _submitting = false);
      }
    });
  }

  Future<void> _skip(InterviewQuestion q) async {
    _voice.abort();
    _reader.stop();
    final elapsed = _clock.elapsed;
    final spent = elapsed - _questionStartElapsed;
    await _guard(() async {
      await _notifier.skip(
          questionId: q.id!, timeSpentSeconds: spent, elapsedSeconds: elapsed);
      _clearDraft(q.id!);
    });
  }

  Future<void> _pause() {
    _voice.abort();
    _reader.stop();
    return _guard(() => _notifier.pause(_clock.elapsed));
  }

  Future<void> _resume() => _guard(() => _notifier.resume());

  Future<void> _end(InterviewView view) async {
    _voice.abort();
    _reader.stop();
    final answered = view.answers.where((a) => !a.skipped).length;
    final ok = await showConfirmDialog(
      context,
      title: 'End this interview?',
      message: 'You have answered $answered of ${view.questions.length} questions. '
          'Your answers are kept, but the interview will be marked as ended early '
          'and cannot be continued.',
      confirmLabel: 'End interview',
      destructive: true,
    );
    if (!ok || !mounted) return;
    await _guard(() => _notifier.end(_clock.elapsed));
  }

  Future<void> _showTimeUp() async {
    if (!mounted) return;
    final finish = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text("Time's up"),
        content: const Text(
            'You have used the time you set for this interview. You can finish now, '
            'or keep going; extra time is shown in red.'),
        actions: [
          AppButton(
              label: 'Keep going',
              variant: AppButtonVariant.ghost,
              onPressed: () => Navigator.pop(ctx, false)),
          AppButton(label: 'Finish interview', onPressed: () => Navigator.pop(ctx, true)),
        ],
      ),
    );
    if (finish == true && mounted) {
      await _guard(() => _notifier.end(_clock.elapsed));
    }
  }

  // --------------------------------------------------------------- build

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(interviewProvider(widget.interviewId));
    _voice.locale = ref.watch(speechLocaleProvider);

    ref.listen(interviewProvider(widget.interviewId), (prev, next) {
      final v = next.asData?.value;
      if (v != null) setState(() => _sync(v));
    });
    final view = state.asData?.value;
    if (view != null && !_synced) {
      // Data was already cached when this screen opened.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_synced) setState(() => _sync(view));
      });
    }

    return state.when(
      loading: () => const LoadingState(message: 'Loading your interview…'),
      error: (e, _) => ErrorState(
        message: friendlyError(e),
        onRetry: () => ref.invalidate(interviewProvider(widget.interviewId)),
      ),
      data: (v) {
        final status = v.session.status;
        if (status == SessionStatus.completed || status == SessionStatus.abandoned) {
          return FinishedInterview(view: v);
        }
        return PageBody(maxWidth: 860, children: [
          if (widget.notice != null && _noticeVisible) _noticeBanner(widget.notice!),
          _header(v),
          const SizedBox(height: Gaps.md),
          if (status == SessionStatus.paused)
            _pausedCard()
          else
            ..._room(v),
        ]);
      },
    );
  }

  Widget _noticeBanner(String text) => Padding(
        padding: const EdgeInsets.only(bottom: Gaps.md),
        child: AppCard(
          padding: const EdgeInsets.symmetric(horizontal: Gaps.md, vertical: Gaps.sm),
          child: Row(children: [
            Icon(Icons.info_outline, color: context.palette.info),
            const SizedBox(width: Gaps.sm),
            Expanded(child: Text(text)),
            IconButton(
              tooltip: 'Dismiss',
              icon: const Icon(Icons.close),
              onPressed: () => setState(() => _noticeVisible = false),
            ),
          ]),
        ),
      );

  Widget _header(InterviewView v) {
    final s = v.session;
    final answered = v.answers.length;
    final total = v.questions.length;
    final elapsed = _clock.elapsed;
    final limit = s.durationMinutes * 60;
    final overtime = s.timerEnabled && elapsed > limit;
    final paused = s.status == SessionStatus.paused;
    final number = (answered + 1).clamp(1, total);

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Wrap(
        spacing: Gaps.sm,
        runSpacing: Gaps.sm,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(s.title, style: context.text.titleLarge),
          StatusChip(label: s.difficulty.name[0].toUpperCase() + s.difficulty.name.substring(1)),
          if (paused) const StatusChip(label: 'Paused', tone: StatusTone.warning),
        ],
      ),
      const SizedBox(height: Gaps.md),
      Row(children: [
        Expanded(
          child: Text('Question $number of $total',
              overflow: TextOverflow.ellipsis, style: context.text.titleSmall),
        ),
        const SizedBox(width: Gaps.sm),
        if (s.timerEnabled)
          Tooltip(
            message: 'Time used / time chosen',
            child: StatusChip(
              icon: Icons.timer_outlined,
              label: '${formatClock(elapsed)} / ${formatClock(limit)}',
              tone: overtime ? StatusTone.danger : StatusTone.neutral,
            ),
          ),
      ]),
      const SizedBox(height: Gaps.sm),
      ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: LinearProgressIndicator(
            minHeight: 8, value: total == 0 ? 0 : answered / total),
      ),
    ]);
  }

  Widget _pausedCard() => AppCard(
        child: Column(children: [
          const SizedBox(height: Gaps.md),
          Icon(Icons.pause_circle_outline, size: 40, color: context.colors.primary),
          const SizedBox(height: Gaps.sm),
          Text('Interview paused', style: context.text.titleMedium),
          const SizedBox(height: Gaps.xs),
          Text('The timer is stopped. The question is hidden until you resume.',
              textAlign: TextAlign.center,
              style: context.text.bodyMedium
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
          const SizedBox(height: Gaps.lg),
          AppButton(
              label: 'Resume',
              icon: Icons.play_arrow,
              loading: _busy,
              onPressed: _resume),
          const SizedBox(height: Gaps.md),
        ]),
      );

  List<Widget> _room(InterviewView v) {
    final q = v.questions.where((q) => q.id == v.currentQuestionId).firstOrNull;
    if (q == null) return [const LoadingState()];
    final hasHint = v.session.hintsEnabled && (q.hint?.isNotEmpty ?? false);

    return [
      AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: context.palette.gradientStart,
              child: const Icon(Icons.record_voice_over_outlined,
                  color: Colors.white, size: 18),
            ),
            const SizedBox(width: Gaps.sm),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Interviewer', style: context.text.labelLarge),
                Text(
                    switch (q.source) {
                      ContentSource.ai => 'Written by AI',
                      ContentSource.computed =>
                        'Built from your resume or job description by the app (no AI)',
                      _ => 'Built-in question bank (no AI)',
                    },
                    style: context.text.bodySmall
                        ?.copyWith(color: context.colors.onSurfaceVariant)),
              ]),
            ),
            if (q.isFollowUp) ...[
              const StatusChip(label: 'Follow-up', tone: StatusTone.warning),
              const SizedBox(width: Gaps.xs),
            ],
            StatusChip(label: q.category.label, tone: StatusTone.info),
          ]),
          const SizedBox(height: Gaps.lg),
          SelectableText(q.text,
              style: context.text.titleLarge?.copyWith(fontWeight: FontWeight.w600, height: 1.35)),
          if (q.topic != null) ...[
            const SizedBox(height: Gaps.sm),
            Text(q.topic!,
                style: context.text.bodySmall
                    ?.copyWith(color: context.colors.onSurfaceVariant)),
          ],
          if (v.session.readAloudEnabled) ...[
            const SizedBox(height: Gaps.sm),
            ReadAloudBar(
              reader: _reader,
              blockedNotice: _autoReadQuestionId == q.id,
              onListen: () {
                _autoReadQuestionId = null;
                _voice.abort();
                _reader.speak(q.text);
              },
            ),
          ],
          if (hasHint) ...[
            const SizedBox(height: Gaps.md),
            if (_showHint)
              Container(
                padding: const EdgeInsets.all(Gaps.md),
                decoration: BoxDecoration(
                  color: context.palette.warning.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(Radii.md),
                ),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.lightbulb_outline, size: 18, color: context.palette.warning),
                  const SizedBox(width: Gaps.sm),
                  Expanded(child: Text(q.hint!)),
                ]),
              )
            else
              AppButton(
                label: 'Show hint',
                icon: Icons.lightbulb_outline,
                variant: AppButtonVariant.ghost,
                onPressed: () => setState(() => _showHint = true),
              ),
          ],
        ]),
      ),
      const SizedBox(height: Gaps.md),
      AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (v.session.answerMode != AnswerMode.text) ...[
            VoiceAnswerPanel(voice: _voice, enabled: !_busy),
            const SizedBox(height: Gaps.md),
          ],
          TextField(
            controller: _answer,
            enabled: !_busy,
            readOnly: _voice.active,
            minLines: 6,
            maxLines: 14,
            maxLength: 10000,
            decoration: InputDecoration(
              labelText: _voice.active ? 'Your answer (recording)' : 'Your answer',
              alignLabelWithHint: true,
              hintText: v.session.answerMode == AnswerMode.text
                  ? 'Type your answer here. Your draft is saved on this device.'
                  : 'Speak, or type. You can edit the transcription before you submit.',
            ),
          ),
          const SizedBox(height: Gaps.md),
          Wrap(
            spacing: Gaps.sm,
            runSpacing: Gaps.sm,
            alignment: WrapAlignment.end,
            children: [
              AppButton(
                  label: 'End Interview',
                  icon: Icons.stop_circle_outlined,
                  variant: AppButtonVariant.ghost,
                  onPressed: _busy ? null : () => _end(v)),
              AppButton(
                  label: 'Pause',
                  icon: Icons.pause,
                  variant: AppButtonVariant.secondary,
                  onPressed: _busy ? null : _pause),
              AppButton(
                  label: 'Skip Question',
                  icon: Icons.skip_next,
                  variant: AppButtonVariant.secondary,
                  onPressed: _busy ? null : () => _skip(q)),
              AppButton(
                  label: 'Submit Answer',
                  icon: Icons.send,
                  loading: _busy,
                  onPressed: () => _submit(q)),
            ],
          ),
          if (_submitting && v.session.followUpsEnabled) ...[
            const SizedBox(height: Gaps.sm),
            Text('The interviewer is thinking about your answer…',
                textAlign: TextAlign.end,
                style: context.text.bodySmall
                    ?.copyWith(color: context.colors.onSurfaceVariant)),
          ],
        ]),
      ),
    ];
  }
}
