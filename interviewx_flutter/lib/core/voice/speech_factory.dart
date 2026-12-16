import 'speech.dart';
import 'speech_stub.dart' if (dart.library.js_interop) 'speech_web.dart' as impl;

/// The speech services for the current platform: the browser's Web Speech API
/// on the web, an "unsupported" stand-in everywhere else.
SpeechRecognizerService createRecognizer() => impl.createRecognizer();
SpeechSynthesizerService createSynthesizer() => impl.createSynthesizer();
