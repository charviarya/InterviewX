import 'package:flutter/widgets.dart';

import '../../core/voice/speech.dart';

/// Turns the browser's speech recognition into text in the answer box.
///
/// The text field stays the single source of truth: what is heard is written
/// into it as it arrives, and once recording stops the user can edit it before
/// submitting. Nothing but that text is ever kept.
class VoiceAnswerController extends ChangeNotifier {
  VoiceAnswerController({
    required this.recognizer,
    required this.text,
    required this.locale,
    this.beforeStart,
  });

  final SpeechRecognizerService recognizer;
  final TextEditingController text;

  /// What the browser should listen for (for example `en-US`).
  String locale;

  /// Called just before the microphone opens, so spoken questions can be
  /// silenced and not picked up as the answer.
  final VoidCallback? beforeStart;

  bool _starting = false;
  bool _listening = false;
  bool _hearing = false;
  bool _disposed = false;
  bool usedVoice = false;
  SpeechProblem? problem;
  bool emptyResult = false;

  String _base = '';
  String _final = '';
  String _interim = '';

  bool get supported => recognizer.supported;

  /// True from pressing the button until the browser reports the end.
  bool get active => _starting || _listening;

  /// True once the microphone is open.
  bool get listening => _listening;

  /// True once the browser has detected speech (not just silence).
  bool get hearing => _hearing;

  void toggle() => active ? stop() : start();

  void start() {
    if (active || _disposed) return;
    problem = null;
    emptyResult = false;
    _final = '';
    _interim = '';
    _hearing = false;
    final existing = text.text.trimRight();
    _base = existing.isEmpty ? '' : '$existing ';
    _starting = true;
    beforeStart?.call();
    notifyListeners();
    recognizer.start(locale: locale, onEvent: _onEvent);
  }

  /// Ends recording the normal way: the browser delivers what it has heard
  /// and then reports the end.
  void stop() {
    if (!active) return;
    recognizer.stop();
  }

  /// Ends recording at once, keeping the text as it currently shows. Used
  /// before submitting, skipping or leaving the question.
  void abort() {
    if (!active) return;
    recognizer.abort();
    _finish();
  }

  /// Forgets everything about the previous question.
  void reset() {
    if (active) recognizer.abort();
    _starting = false;
    _listening = false;
    _hearing = false;
    _final = '';
    _interim = '';
    problem = null;
    emptyResult = false;
    usedVoice = false;
    if (!_disposed) notifyListeners();
  }

  void _finish() {
    _starting = false;
    _listening = false;
    _hearing = false;
    _interim = '';
    if (!_disposed) notifyListeners();
  }

  void _onEvent(RecognizerEvent e) {
    if (_disposed) return;
    switch (e) {
      case RecognizerStarted():
        _starting = false;
        _listening = true;
        notifyListeners();
      case RecognizerHearing():
        _hearing = true;
        notifyListeners();
      case RecognizerTranscript(:final finalText, :final interimText):
        _final = finalText;
        _interim = interimText;
        _write();
        notifyListeners();
      case RecognizerEnded():
        final heard = (_final + _interim).trim().isNotEmpty;
        emptyResult = !heard;
        _finish();
      case RecognizerFailed(problem: final p):
        // Whatever was heard before the failure stays in the box.
        problem = p;
        _finish();
    }
  }

  void _write() {
    final heard = _final + _interim;
    if (heard.trim().isNotEmpty) usedVoice = true;
    final value = '$_base$heard';
    text.value = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );
  }

  @override
  void dispose() {
    _disposed = true;
    recognizer.abort();
    super.dispose();
  }
}

/// Reads the current question aloud with the browser's speech output.
class QuestionReader extends ChangeNotifier {
  QuestionReader({required this.synthesizer, this.locale = questionReadingLocale});

  final SpeechSynthesizerService synthesizer;
  final String locale;

  SynthesisState state = SynthesisState.idle;
  bool _disposed = false;

  bool get supported => synthesizer.supported;
  bool get speaking => state == SynthesisState.speaking;
  bool get paused => state == SynthesisState.paused;
  bool get failed => state == SynthesisState.failed;

  void speak(String question) {
    if (_disposed) return;
    synthesizer.speak(question, locale: locale, onState: (s) {
      if (_disposed) return;
      state = s;
      notifyListeners();
    });
  }

  void pause() {
    if (speaking) synthesizer.pause();
  }

  void resume() {
    if (paused) synthesizer.resume();
  }

  void stop() {
    synthesizer.stop();
    if (state != SynthesisState.idle && !_disposed) {
      state = SynthesisState.idle;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    synthesizer.stop();
    super.dispose();
  }
}
