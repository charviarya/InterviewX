import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

import 'speech.dart';

/// The browser's recognition constructor, or null where there is none. Chrome
/// and Edge expose it as `webkitSpeechRecognition`; the standard name is tried
/// first. Firefox has neither, and Safari support is partial.
JSFunction? _recognitionConstructor() {
  for (final name in const ['SpeechRecognition', 'webkitSpeechRecognition']) {
    final value = web.window.getProperty<JSAny?>(name.toJS);
    if (value.isA<JSFunction>()) return value as JSFunction;
  }
  return null;
}

SpeechProblem _problemFor(String error) => switch (error) {
      'not-allowed' || 'service-not-allowed' => SpeechProblem.permissionDenied,
      'no-speech' => SpeechProblem.noSpeech,
      'audio-capture' => SpeechProblem.noMicrophone,
      'network' => SpeechProblem.network,
      'language-not-supported' => SpeechProblem.languageUnsupported,
      _ => SpeechProblem.other,
    };

class WebRecognizer implements SpeechRecognizerService {
  JSObject? _active;

  @override
  bool get supported => _recognitionConstructor() != null;

  @override
  void start({required String locale, required void Function(RecognizerEvent) onEvent}) {
    final ctor = _recognitionConstructor();
    if (ctor == null) {
      onEvent(const RecognizerFailed(SpeechProblem.unsupported));
      return;
    }
    if (_active != null) return;

    final JSObject rec;
    try {
      rec = ctor.callAsConstructor<JSObject>();
    } catch (_) {
      onEvent(const RecognizerFailed(SpeechProblem.other));
      return;
    }
    rec.setProperty('lang'.toJS, locale.toJS);
    rec.setProperty('continuous'.toJS, true.toJS);
    rec.setProperty('interimResults'.toJS, true.toJS);
    rec.setProperty('maxAlternatives'.toJS, 1.toJS);

    var failed = false;
    _active = rec;

    rec.setProperty('onstart'.toJS, ((JSObject _) => onEvent(const RecognizerStarted())).toJS);
    rec.setProperty('onspeechstart'.toJS, ((JSObject _) => onEvent(const RecognizerHearing())).toJS);
    rec.setProperty(
      'onresult'.toJS,
      ((JSObject event) {
        final results = event.getProperty<JSObject>('results'.toJS);
        final length = results.getProperty<JSNumber>('length'.toJS).toDartInt;
        final done = StringBuffer();
        final interim = StringBuffer();
        for (var i = 0; i < length; i++) {
          final result = results.getProperty<JSObject>(i.toJS);
          final text = result
              .getProperty<JSObject>(0.toJS)
              .getProperty<JSString>('transcript'.toJS)
              .toDart;
          final isFinal = result.getProperty<JSBoolean>('isFinal'.toJS).toDart;
          (isFinal ? done : interim).write(text);
        }
        onEvent(RecognizerTranscript(done.toString(), interim.toString()));
      }).toJS,
    );
    rec.setProperty(
      'onerror'.toJS,
      ((JSObject event) {
        final code = event.getProperty<JSString>('error'.toJS).toDart;
        // "aborted" is what the browser reports when we stop it ourselves.
        if (code == 'aborted') return;
        failed = true;
        onEvent(RecognizerFailed(_problemFor(code)));
      }).toJS,
    );
    rec.setProperty(
      'onend'.toJS,
      ((JSObject _) {
        _active = null;
        // After an error the failure is already reported; do not also say "ended".
        if (!failed) onEvent(const RecognizerEnded());
      }).toJS,
    );

    try {
      rec.callMethod<JSAny?>('start'.toJS);
    } catch (_) {
      _active = null;
      onEvent(const RecognizerFailed(SpeechProblem.other));
    }
  }

  @override
  void stop() {
    final rec = _active;
    if (rec == null) return;
    try {
      rec.callMethod<JSAny?>('stop'.toJS);
    } catch (_) {}
  }

  @override
  void abort() {
    final rec = _active;
    if (rec == null) return;
    _active = null;
    try {
      rec.setProperty('onend'.toJS, null);
      rec.setProperty('onresult'.toJS, null);
      rec.setProperty('onerror'.toJS, null);
      rec.callMethod<JSAny?>('abort'.toJS);
    } catch (_) {}
  }
}

class WebSynthesizer implements SpeechSynthesizerService {
  @override
  bool get supported => web.window.has('speechSynthesis') && web.window.has('SpeechSynthesisUtterance');

  @override
  void speak(String text, {required String locale, required void Function(SynthesisState) onState}) {
    if (!supported) {
      onState(SynthesisState.failed);
      return;
    }
    final synth = web.window.speechSynthesis;
    // Cancelling the previous utterance reports an "interrupted" error that is
    // not a real failure, so remember which utterance is current.
    synth.cancel();
    final utterance = web.SpeechSynthesisUtterance(text)
      ..lang = locale
      ..rate = 1.0;
    var current = true;
    utterance.onstart = ((web.Event _) {
      if (current) onState(SynthesisState.speaking);
    }).toJS;
    utterance.onend = ((web.Event _) {
      if (current) onState(SynthesisState.idle);
    }).toJS;
    utterance.onpause = ((web.Event _) {
      if (current) onState(SynthesisState.paused);
    }).toJS;
    utterance.onresume = ((web.Event _) {
      if (current) onState(SynthesisState.speaking);
    }).toJS;
    utterance.onerror = ((web.SpeechSynthesisErrorEvent e) {
      if (!current) return;
      final code = e.error;
      if (code == 'canceled' || code == 'interrupted') {
        onState(SynthesisState.idle);
      } else {
        onState(SynthesisState.failed);
      }
    }).toJS;
    _end = () => current = false;
    synth.speak(utterance);
  }

  void Function()? _end;

  @override
  void pause() {
    if (supported) web.window.speechSynthesis.pause();
  }

  @override
  void resume() {
    if (supported) web.window.speechSynthesis.resume();
  }

  @override
  void stop() {
    if (!supported) return;
    _end?.call();
    web.window.speechSynthesis.cancel();
  }
}

SpeechRecognizerService createRecognizer() => WebRecognizer();
SpeechSynthesizerService createSynthesizer() => WebSynthesizer();
