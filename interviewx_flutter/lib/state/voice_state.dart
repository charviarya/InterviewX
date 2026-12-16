import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/voice/speech.dart';
import '../core/voice/speech_factory.dart';
import 'profile_state.dart';

/// The browser's speech recognition (or an "unsupported" stand-in). Tests
/// replace it with a fake.
final speechRecognizerProvider = Provider<SpeechRecognizerService>((ref) {
  final service = createRecognizer();
  ref.onDispose(service.abort);
  return service;
});

/// The browser's speech output (or an "unsupported" stand-in).
final speechSynthesizerProvider = Provider<SpeechSynthesizerService>((ref) {
  final service = createSynthesizer();
  ref.onDispose(service.stop);
  return service;
});

/// What the browser should listen for, from the saved interview language.
final speechLocaleProvider = Provider<String>((ref) {
  final language = ref.watch(profileProvider).asData?.value?.settings.preferredLanguage;
  return speechLocaleFor(language);
});
