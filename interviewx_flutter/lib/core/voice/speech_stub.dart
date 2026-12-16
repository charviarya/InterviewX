import 'speech.dart';

/// Used where there is no browser (tests, other platforms): nothing is
/// supported, so the app falls back to typing and never pretends otherwise.
class UnsupportedRecognizer implements SpeechRecognizerService {
  @override
  bool get supported => false;
  @override
  void start({required String locale, required void Function(RecognizerEvent) onEvent}) =>
      onEvent(const RecognizerFailed(SpeechProblem.unsupported));
  @override
  void stop() {}
  @override
  void abort() {}
}

class UnsupportedSynthesizer implements SpeechSynthesizerService {
  @override
  bool get supported => false;
  @override
  void speak(String text, {required String locale, required void Function(SynthesisState) onState}) =>
      onState(SynthesisState.failed);
  @override
  void pause() {}
  @override
  void resume() {}
  @override
  void stop() {}
}

SpeechRecognizerService createRecognizer() => UnsupportedRecognizer();
SpeechSynthesizerService createSynthesizer() => UnsupportedSynthesizer();
