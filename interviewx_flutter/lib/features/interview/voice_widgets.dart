import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/voice/speech.dart';
import '../../design_system/app_theme.dart';
import '../../design_system/tokens.dart';
import '../../design_system/widgets/app_button.dart';
import '../../design_system/widgets/status_chip.dart';
import 'voice_controllers.dart';

/// Record button, status and messages for voice answers. Shown only for
/// interviews that allow voice; says plainly when the browser cannot do it.
class VoiceAnswerPanel extends StatelessWidget {
  final VoiceAnswerController voice;
  final bool enabled;
  const VoiceAnswerPanel({super.key, required this.voice, this.enabled = true});

  @override
  Widget build(BuildContext context) {
    if (!voice.supported) {
      return _Note(
        key: const ValueKey('voice-unsupported'),
        icon: Icons.mic_off_outlined,
        text: speechProblemMessage(SpeechProblem.unsupported),
      );
    }
    final c = context.colors;
    final active = voice.active;
    final language = speechLocaleName(voice.locale);

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Wrap(
        spacing: Gaps.md,
        runSpacing: Gaps.sm,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          AppButton(
            label: active ? 'Stop recording' : 'Start recording',
            icon: active ? Icons.stop_rounded : Icons.mic,
            variant: active ? AppButtonVariant.secondary : AppButtonVariant.primary,
            onPressed: enabled ? voice.toggle : null,
          ),
          if (voice.listening)
            Row(mainAxisSize: MainAxisSize.min, children: [
              _RecordingDot(color: c.error),
              const SizedBox(width: Gaps.xs),
              Text('Recording', style: context.text.labelLarge),
              const SizedBox(width: Gaps.sm),
              Waveform(active: voice.hearing, color: c.primary),
            ])
          else if (voice.active)
            Text('Opening the microphone…',
                style: context.text.bodySmall?.copyWith(color: c.onSurfaceVariant))
          else
            StatusChip(label: 'Listening for $language', tone: StatusTone.neutral),
        ],
      ),
      if (voice.listening) ...[
        const SizedBox(height: Gaps.xs),
        Text(
            voice.hearing
                ? 'Speech detected. Press stop when you are done.'
                : 'Waiting for you to speak. If nothing appears, check your microphone.',
            style: context.text.bodySmall?.copyWith(color: c.onSurfaceVariant)),
      ],
      if (voice.problem != null) ...[
        const SizedBox(height: Gaps.sm),
        _Note(
          key: const ValueKey('voice-problem'),
          icon: Icons.error_outline,
          text: speechProblemMessage(voice.problem!),
          danger: true,
        ),
      ] else if (voice.emptyResult) ...[
        const SizedBox(height: Gaps.sm),
        const _Note(
          key: ValueKey('voice-empty'),
          icon: Icons.hearing_disabled_outlined,
          text: 'Nothing was transcribed. Try again and speak clearly, or type your answer.',
        ),
      ],
    ]);
  }
}

/// Listen, pause and stop for a spoken question.
class ReadAloudBar extends StatelessWidget {
  final QuestionReader reader;
  final VoidCallback onListen;
  final bool blockedNotice;
  const ReadAloudBar({
    super.key,
    required this.reader,
    required this.onListen,
    this.blockedNotice = false,
  });

  @override
  Widget build(BuildContext context) {
    if (!reader.supported) {
      return const _Note(
        key: ValueKey('read-unsupported'),
        icon: Icons.volume_off_outlined,
        text: "This browser can't read questions aloud, so the question is shown as text only.",
      );
    }
    final active = reader.speaking || reader.paused;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Wrap(spacing: Gaps.sm, runSpacing: Gaps.sm, children: [
        AppButton(
          label: active ? 'Replay' : 'Listen',
          icon: active ? Icons.replay : Icons.volume_up_outlined,
          variant: AppButtonVariant.ghost,
          onPressed: onListen,
        ),
        if (reader.speaking)
          AppButton(
              label: 'Pause audio',
              icon: Icons.pause,
              variant: AppButtonVariant.ghost,
              onPressed: reader.pause),
        if (reader.paused)
          AppButton(
              label: 'Resume audio',
              icon: Icons.play_arrow,
              variant: AppButtonVariant.ghost,
              onPressed: reader.resume),
        if (active)
          AppButton(
              label: 'Stop audio',
              icon: Icons.stop_rounded,
              variant: AppButtonVariant.ghost,
              onPressed: reader.stop),
      ]),
      if (reader.failed) ...[
        const SizedBox(height: Gaps.xs),
        Text(
            blockedNotice
                ? 'Your browser did not allow the question to be read automatically. Press Listen to hear it.'
                : 'The question could not be read aloud. Press Listen to try again, or read it above.',
            key: const ValueKey('read-failed'),
            style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant)),
      ],
    ]);
  }
}

class _Note extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool danger;
  const _Note({super.key, required this.icon, required this.text, this.danger = false});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final tone = danger ? c.error : context.palette.info;
    return Container(
      padding: const EdgeInsets.all(Gaps.md),
      decoration: BoxDecoration(
        color: tone.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(Radii.md),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, size: 18, color: tone),
        const SizedBox(width: Gaps.sm),
        Expanded(child: Text(text, style: context.text.bodySmall)),
      ]),
    );
  }
}

class _RecordingDot extends StatefulWidget {
  final Color color;
  const _RecordingDot({required this.color});

  @override
  State<_RecordingDot> createState() => _RecordingDotState();
}

class _RecordingDotState extends State<_RecordingDot> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
        ..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
        opacity: Tween<double>(begin: 0.35, end: 1).animate(_c),
        child: Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: widget.color, shape: BoxShape.circle),
        ),
      );
}

/// A small animated waveform. It shows that the microphone is open and
/// whether the browser has detected speech; it does not measure loudness.
class Waveform extends StatefulWidget {
  final bool active;
  final Color color;
  const Waveform({super.key, required this.active, required this.color});

  @override
  State<Waveform> createState() => _WaveformState();
}

class _WaveformState extends State<Waveform> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
        label: widget.active ? 'Speech detected' : 'Microphone open',
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => SizedBox(
            width: 56,
            height: 24,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                for (var i = 0; i < 9; i++)
                  Container(
                    width: 3,
                    height: widget.active
                        ? 5 + 17 * (0.5 + 0.5 * math.sin(_c.value * 2 * math.pi + i * 0.9)).abs()
                        : 4,
                    decoration: BoxDecoration(
                      color: widget.color.withValues(alpha: widget.active ? 1 : 0.4),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
}
