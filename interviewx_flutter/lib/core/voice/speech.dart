/// Speech input and output for the interview room.
///
/// Both run in the user's browser (the Web Speech API). The app never records
/// or receives audio: it only sees the text the browser produces. These
/// interfaces keep the browser details out of the screens and let tests supply
/// a fake.
library;

/// Why speech recognition stopped working, in terms the UI can explain.
enum SpeechProblem {
  /// The user (or the browser, or the site's policy) refused microphone access.
  permissionDenied,

  /// The microphone was open but no speech was detected.
  noSpeech,

  /// No microphone was found, or it could not be opened.
  noMicrophone,

  /// The browser's speech service could not be reached.
  network,

  /// The chosen language is not supported for recognition.
  languageUnsupported,

  /// This browser has no speech recognition.
  unsupported,

  /// Anything else the browser reported.
  other,
}

/// What a recognition session reports while it runs.
sealed class RecognizerEvent {
  const RecognizerEvent();
}

/// The microphone is open and the browser is listening.
class RecognizerStarted extends RecognizerEvent {
  const RecognizerStarted();
}

/// The browser has started to hear speech (as opposed to silence).
class RecognizerHearing extends RecognizerEvent {
  const RecognizerHearing();
}

/// Everything recognised so far in this session: [finalText] will not change,
/// [interimText] may still be revised by the browser.
class RecognizerTranscript extends RecognizerEvent {
  final String finalText;
  final String interimText;
  const RecognizerTranscript(this.finalText, this.interimText);
}

/// The session ended (after stop, a long silence, or an error).
class RecognizerEnded extends RecognizerEvent {
  const RecognizerEnded();
}

class RecognizerFailed extends RecognizerEvent {
  final SpeechProblem problem;
  const RecognizerFailed(this.problem);
}

abstract class SpeechRecognizerService {
  /// Whether this browser can recognise speech at all.
  bool get supported;

  /// Opens the microphone and starts listening. Results arrive through
  /// [onEvent]. Starting while a session is running is ignored.
  void start({required String locale, required void Function(RecognizerEvent) onEvent});

  /// Stops listening and lets the browser deliver what it has heard.
  void stop();

  /// Stops at once and discards the session (used when leaving the page).
  void abort();
}

enum SynthesisState { idle, speaking, paused, failed }

abstract class SpeechSynthesizerService {
  /// Whether this browser can read text aloud.
  bool get supported;

  void speak(String text, {required String locale, required void Function(SynthesisState) onState});
  void pause();
  void resume();
  void stop();
}

/// Language tag used for speech recognition for a saved "preferred language".
/// Questions are written in English for now, so reading them aloud always uses
/// English; this only decides what the browser listens for.
String speechLocaleFor(String? preferredLanguage) => switch (preferredLanguage) {
      'hi' => 'hi-IN',
      'es' => 'es-ES',
      'fr' => 'fr-FR',
      'de' => 'de-DE',
      'pt' => 'pt-BR',
      _ => 'en-US',
    };

/// Human name of a locale from [speechLocaleFor], shown next to the mic.
String speechLocaleName(String locale) => switch (locale) {
      'hi-IN' => 'Hindi',
      'es-ES' => 'Spanish',
      'fr-FR' => 'French',
      'de-DE' => 'German',
      'pt-BR' => 'Portuguese',
      _ => 'English',
    };

const questionReadingLocale = 'en-US';

/// The message shown to the user for each problem, with what they can do.
String speechProblemMessage(SpeechProblem p) => switch (p) {
      SpeechProblem.permissionDenied =>
        'Microphone access was blocked. Allow the microphone for this site in your '
            "browser's address bar (the lock or tune icon), then try again, or type your answer instead.",
      SpeechProblem.noSpeech =>
        'No speech was heard. Check that your microphone is on and close enough, then try again, or type your answer.',
      SpeechProblem.noMicrophone =>
        'No working microphone was found. Connect one and try again, or type your answer.',
      SpeechProblem.network =>
        "The browser's speech service could not be reached. Check your connection and try again, or type your answer.",
      SpeechProblem.languageUnsupported =>
        "Your browser can't recognise this language. Change the interview language in Settings, or type your answer.",
      SpeechProblem.unsupported =>
        "This browser can't turn speech into text. Use Chrome or Edge for voice answers, or type your answer.",
      SpeechProblem.other =>
        'Voice input stopped unexpectedly. Try again, or type your answer.',
    };
