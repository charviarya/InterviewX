import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:interviewx/core/voice/speech.dart';
import 'package:interviewx/core/voice/speech_stub.dart';
import 'package:interviewx/features/interview/voice_controllers.dart';
import 'package:interviewx/state/voice_state.dart';
import 'package:interviewx_client/interviewx_client.dart';

import 'interview_room_test.dart' show makeView, pumpRoom, FakeInterview;
import 'support/fakes.dart';

void main() {
  group('VoiceAnswerController', () {
    late FakeRecognizer rec;
    late TextEditingController text;
    late VoiceAnswerController voice;
    var before = 0;

    setUp(() {
      rec = FakeRecognizer();
      text = TextEditingController();
      before = 0;
      voice = VoiceAnswerController(
          recognizer: rec, text: text, locale: 'en-US', beforeStart: () => before++);
    });
    tearDown(() {
      voice.dispose();
      text.dispose();
    });

    test('writes what is heard into the answer box as it arrives', () {
      voice.start();
      expect(voice.active, isTrue);
      expect(voice.listening, isFalse); // not until the browser says so
      rec.emit(const RecognizerStarted());
      expect(voice.listening, isTrue);
      rec.emit(const RecognizerTranscript('', 'hel'));
      expect(text.text, 'hel');
      rec.emit(const RecognizerTranscript('hello world', ''));
      expect(text.text, 'hello world');
      expect(voice.usedVoice, isTrue);
    });

    test('keeps what was typed and adds the spoken words after it', () {
      text.text = 'I typed this.';
      voice.start();
      rec.emit(const RecognizerStarted());
      rec.emit(const RecognizerTranscript('And then I said this', ''));
      expect(text.text, 'I typed this. And then I said this');
    });

    test('the transcript stays editable once recording has ended', () {
      voice.start();
      rec.emit(const RecognizerStarted());
      rec.emit(const RecognizerTranscript('teh answer', ''));
      voice.stop();
      expect(rec.stops, 1);
      rec.emit(const RecognizerEnded());
      expect(voice.active, isFalse);
      text.text = 'the answer';
      expect(text.text, 'the answer');
      expect(voice.emptyResult, isFalse);
    });

    test('text still being recognised when recording ends is kept', () {
      voice.start();
      rec.emit(const RecognizerStarted());
      rec.emit(const RecognizerTranscript('', 'last words'));
      rec.emit(const RecognizerEnded());
      expect(text.text, 'last words');
    });

    test('ending with nothing heard is reported as an empty transcription', () {
      voice.start();
      rec.emit(const RecognizerStarted());
      rec.emit(const RecognizerEnded());
      expect(voice.emptyResult, isTrue);
      expect(voice.usedVoice, isFalse);
      expect(text.text, isEmpty);
    });

    test('a failure is reported, ends recording and keeps what was heard', () {
      voice.start();
      rec.emit(const RecognizerStarted());
      rec.emit(const RecognizerTranscript('partial answer', ''));
      rec.emit(const RecognizerFailed(SpeechProblem.network));
      expect(voice.active, isFalse);
      expect(voice.problem, SpeechProblem.network);
      expect(text.text, 'partial answer');
    });

    test('permission denied leaves nothing in the box and says so', () {
      voice.start();
      rec.emit(const RecognizerFailed(SpeechProblem.permissionDenied));
      expect(voice.problem, SpeechProblem.permissionDenied);
      expect(voice.usedVoice, isFalse);
      expect(text.text, isEmpty);
    });

    test('starting again clears the previous problem', () {
      voice.start();
      rec.emit(const RecognizerFailed(SpeechProblem.noMicrophone));
      voice.start();
      expect(voice.problem, isNull);
      expect(rec.starts, 2);
    });

    test('pressing start twice opens the microphone once', () {
      voice.start();
      voice.start();
      expect(rec.starts, 1);
    });

    test('the microphone waits until the question has stopped being read', () {
      voice.start();
      expect(before, 1);
    });

    test('abort ends recording at once, keeps the text and ignores late events', () {
      voice.start();
      rec.emit(const RecognizerStarted());
      rec.emit(const RecognizerTranscript('kept words', ''));
      voice.abort();
      expect(rec.aborts, 1);
      expect(voice.active, isFalse);
      rec.emit(const RecognizerTranscript('late words', ''));
      expect(text.text, 'kept words');
    });

    test('reset forgets the previous question', () {
      voice.start();
      rec.emit(const RecognizerStarted());
      rec.emit(const RecognizerTranscript('old', ''));
      voice.reset();
      expect(voice.active, isFalse);
      expect(voice.usedVoice, isFalse);
      expect(voice.problem, isNull);
    });

    test('the locale is passed to the browser', () {
      voice.locale = 'hi-IN';
      voice.start();
      expect(rec.lastLocale, 'hi-IN');
    });
  });

  group('without browser support', () {
    test('the stand-in says it is unsupported instead of pretending', () {
      final r = UnsupportedRecognizer();
      expect(r.supported, isFalse);
      RecognizerEvent? seen;
      r.start(locale: 'en-US', onEvent: (e) => seen = e);
      expect(seen, isA<RecognizerFailed>());
      expect((seen as RecognizerFailed).problem, SpeechProblem.unsupported);
      final s = UnsupportedSynthesizer();
      expect(s.supported, isFalse);
      SynthesisState? state;
      s.speak('hi', locale: 'en-US', onState: (v) => state = v);
      expect(state, SynthesisState.failed);
    });

    test('every problem has a message that offers a way forward', () {
      for (final p in SpeechProblem.values) {
        final m = speechProblemMessage(p);
        expect(m, isNotEmpty);
        expect(m.toLowerCase(), contains('type'));
      }
    });

    test('languages map to browser locales, English by default', () {
      expect(speechLocaleFor('en'), 'en-US');
      expect(speechLocaleFor('hi'), 'hi-IN');
      expect(speechLocaleFor('pt'), 'pt-BR');
      expect(speechLocaleFor(null), 'en-US');
      expect(speechLocaleFor('xx'), 'en-US');
      expect(speechLocaleName('hi-IN'), 'Hindi');
    });
  });

  group('QuestionReader', () {
    test('follows the browser through speaking, pause, resume and stop', () {
      final synth = FakeSynthesizer();
      final reader = QuestionReader(synthesizer: synth);
      reader.speak('What is a closure?');
      expect(synth.spoken, ['What is a closure?']);
      synth.emit(SynthesisState.speaking);
      expect(reader.speaking, isTrue);
      reader.pause();
      expect(synth.pauses, 1);
      synth.emit(SynthesisState.paused);
      expect(reader.paused, isTrue);
      reader.resume();
      expect(synth.resumes, 1);
      synth.emit(SynthesisState.speaking);
      reader.stop();
      expect(synth.stops, 1);
      expect(reader.state, SynthesisState.idle);
      reader.dispose();
    });

    test('a failure is exposed so the screen can say so', () {
      final synth = FakeSynthesizer();
      final reader = QuestionReader(synthesizer: synth);
      reader.speak('Q');
      synth.emit(SynthesisState.failed);
      expect(reader.failed, isTrue);
      reader.dispose();
    });
  });

  group('in the interview room', () {
    Future<(FakeInterview, FakeRecognizer, FakeSynthesizer)> room(
      WidgetTester tester, {
      AnswerMode mode = AnswerMode.voice,
      bool readAloud = false,
      bool canListen = true,
      bool canSpeak = true,
      int answered = 0,
    }) async {
      final rec = FakeRecognizer(supported: canListen);
      final synth = FakeSynthesizer(supported: canSpeak);
      final fake = await pumpRoom(
        tester,
        makeView(mode: mode, readAloud: readAloud, answered: answered),
        extra: [
          speechRecognizerProvider.overrideWithValue(rec),
          speechSynthesizerProvider.overrideWithValue(synth),
        ],
      );
      return (fake, rec, synth);
    }

    testWidgets('a text interview has no microphone and no reading controls', (tester) async {
      await room(tester, mode: AnswerMode.text);
      expect(find.text('Start recording'), findsNothing);
      expect(find.text('Listen'), findsNothing);
    });

    testWidgets('a voice interview offers recording and the listening language', (tester) async {
      await room(tester);
      expect(find.text('Start recording'), findsOneWidget);
      expect(find.text('Listening for English'), findsOneWidget);
    });

    testWidgets('speak, stop, edit the transcription, submit: stored as a voice answer',
        (tester) async {
      final (fake, rec, _) = await room(tester);
      await tester.tap(find.text('Start recording'));
      await tester.pump();
      expect(rec.starts, 1);
      expect(rec.lastLocale, 'en-US');

      rec.emit(const RecognizerStarted());
      await tester.pump();
      expect(find.text('Recording'), findsOneWidget);
      expect(find.textContaining('Waiting for you to speak'), findsOneWidget);

      rec.emit(const RecognizerHearing());
      rec.emit(const RecognizerTranscript('a closure captures variables', ''));
      await tester.pump();
      expect(find.textContaining('Speech detected'), findsOneWidget);
      expect(find.text('a closure captures variables'), findsOneWidget);
      // While recording the box is read-only so typing cannot be overwritten.
      expect(tester.widget<TextField>(find.byType(TextField)).readOnly, isTrue);

      await tester.tap(find.text('Stop recording'));
      await tester.pump();
      expect(rec.stops, 1);
      rec.emit(const RecognizerEnded());
      await tester.pump();
      expect(find.text('Recording'), findsNothing);
      expect(tester.widget<TextField>(find.byType(TextField)).readOnly, isFalse);

      await tester.enterText(find.byType(TextField), 'A closure captures variables from its scope.');
      await tester.tap(find.text('Submit Answer'));
      await tester.pumpAndSettle();
      expect(fake.calls, contains('submit:100:A closure captures variables from its scope.:voice'));
    });

    testWidgets('a typed answer in a voice interview is stored as text', (tester) async {
      final (fake, _, _) = await room(tester, mode: AnswerMode.both);
      await tester.enterText(find.byType(TextField), 'Typed instead');
      await tester.tap(find.text('Submit Answer'));
      await tester.pumpAndSettle();
      expect(fake.calls, contains('submit:100:Typed instead'));
    });

    testWidgets('submitting while still recording stops the microphone first', (tester) async {
      final (fake, rec, _) = await room(tester);
      await tester.tap(find.text('Start recording'));
      await tester.pump();
      rec.emit(const RecognizerStarted());
      rec.emit(const RecognizerTranscript('spoken answer', ''));
      await tester.pump();
      await tester.tap(find.text('Submit Answer'));
      await tester.pumpAndSettle();
      expect(rec.aborts, greaterThanOrEqualTo(1));
      expect(fake.calls, contains('submit:100:spoken answer:voice'));
    });

    testWidgets('permission denied explains how to fix it and typing still works',
        (tester) async {
      final (fake, rec, _) = await room(tester);
      await tester.tap(find.text('Start recording'));
      await tester.pump();
      rec.emit(const RecognizerFailed(SpeechProblem.permissionDenied));
      await tester.pump();
      expect(find.textContaining('Microphone access was blocked'), findsOneWidget);
      expect(find.text('Start recording'), findsOneWidget); // can try again
      await tester.enterText(find.byType(TextField), 'I will type it');
      await tester.tap(find.text('Submit Answer'));
      await tester.pumpAndSettle();
      expect(fake.calls, contains('submit:100:I will type it'));
    });

    testWidgets('an empty transcription is reported, not submitted', (tester) async {
      final (fake, rec, _) = await room(tester);
      await tester.tap(find.text('Start recording'));
      await tester.pump();
      rec.emit(const RecognizerStarted());
      rec.emit(const RecognizerEnded());
      await tester.pump();
      expect(find.textContaining('Nothing was transcribed'), findsOneWidget);
      await tester.tap(find.text('Submit Answer'));
      await tester.pump();
      expect(find.textContaining('Write an answer before submitting'), findsOneWidget);
      expect(fake.calls.where((c) => c.startsWith('submit')), isEmpty);
    });

    testWidgets('a network failure and a missing microphone each get their own message',
        (tester) async {
      final (_, rec, _) = await room(tester);
      await tester.tap(find.text('Start recording'));
      await tester.pump();
      rec.emit(const RecognizerFailed(SpeechProblem.network));
      await tester.pump();
      expect(find.textContaining('speech service could not be reached'), findsOneWidget);
      await tester.tap(find.text('Start recording'));
      await tester.pump();
      rec.emit(const RecognizerFailed(SpeechProblem.noMicrophone));
      await tester.pump();
      expect(find.textContaining('No working microphone'), findsOneWidget);
      expect(find.textContaining('speech service could not be reached'), findsNothing);
    });

    testWidgets('a browser without speech recognition says so and falls back to typing',
        (tester) async {
      final (fake, rec, _) = await room(tester, canListen: false);
      expect(find.text('Start recording'), findsNothing);
      expect(find.textContaining("can't turn speech into text"), findsOneWidget);
      expect(rec.starts, 0);
      await tester.enterText(find.byType(TextField), 'typed in Firefox');
      await tester.tap(find.text('Submit Answer'));
      await tester.pumpAndSettle();
      expect(fake.calls, contains('submit:100:typed in Firefox'));
    });

    testWidgets('pausing the interview turns the microphone off', (tester) async {
      final (_, rec, _) = await room(tester);
      await tester.tap(find.text('Start recording'));
      await tester.pump();
      rec.emit(const RecognizerStarted());
      await tester.pump();
      await tester.tap(find.text('Pause'));
      await tester.pumpAndSettle();
      expect(rec.aborts, greaterThanOrEqualTo(1));
      expect(find.text('Interview paused'), findsOneWidget);
    });

    testWidgets('questions are read aloud automatically when enabled', (tester) async {
      final (_, _, synth) = await room(tester, mode: AnswerMode.text, readAloud: true);
      expect(synth.spoken, ['Question number 1?']);
      expect(find.text('Listen'), findsOneWidget);
    });

    testWidgets('nothing is read aloud when it was not enabled', (tester) async {
      final (_, _, synth) = await room(tester, mode: AnswerMode.text);
      expect(synth.spoken, isEmpty);
    });

    testWidgets('playback controls: replay, pause, resume, stop', (tester) async {
      final (_, _, synth) = await room(tester, mode: AnswerMode.text, readAloud: true);
      synth.emit(SynthesisState.speaking);
      await tester.pump();
      expect(find.text('Replay'), findsOneWidget);
      await tester.tap(find.text('Pause audio'));
      await tester.pump();
      expect(synth.pauses, 1);
      synth.emit(SynthesisState.paused);
      await tester.pump();
      await tester.tap(find.text('Resume audio'));
      await tester.pump();
      expect(synth.resumes, 1);
      synth.emit(SynthesisState.speaking);
      await tester.pump();
      await tester.tap(find.text('Replay'));
      await tester.pump();
      expect(synth.spoken, ['Question number 1?', 'Question number 1?']);
      await tester.tap(find.text('Stop audio'));
      await tester.pump();
      expect(find.text('Stop audio'), findsNothing);
      expect(find.text('Listen'), findsOneWidget);
    });

    testWidgets('a browser that blocks automatic reading tells the user to press Listen',
        (tester) async {
      final (_, _, synth) = await room(tester, mode: AnswerMode.text, readAloud: true);
      synth.emit(SynthesisState.failed);
      await tester.pump();
      expect(find.textContaining('did not allow the question to be read automatically'),
          findsOneWidget);
      await tester.tap(find.text('Listen'));
      await tester.pump();
      expect(synth.spoken.length, 2);
      synth.emit(SynthesisState.failed);
      await tester.pump();
      // Pressed by the user this time, so the message no longer blames auto-play.
      expect(find.textContaining('could not be read aloud'), findsOneWidget);
    });

    testWidgets('a browser that cannot speak says the question is text only', (tester) async {
      final (_, _, synth) = await room(tester,
          mode: AnswerMode.text, readAloud: true, canSpeak: false);
      expect(find.textContaining("can't read questions aloud"), findsOneWidget);
      expect(find.text('Listen'), findsNothing);
      expect(synth.spoken, isEmpty);
    });

    testWidgets('recording silences a question that is being read', (tester) async {
      final (_, _, synth) = await room(tester, readAloud: true);
      final before = synth.stops;
      await tester.tap(find.text('Start recording'));
      await tester.pump();
      expect(synth.stops, greaterThan(before));
    });

    testWidgets('moving to the next question reads it and clears the voice state', (tester) async {
      final (_, rec, synth) = await room(tester, readAloud: true);
      await tester.tap(find.text('Start recording'));
      await tester.pump();
      rec.emit(const RecognizerStarted());
      rec.emit(const RecognizerTranscript('first answer', ''));
      await tester.pump();
      await tester.tap(find.text('Submit Answer'));
      await tester.pumpAndSettle();
      expect(find.text('Question number 2?'), findsWidgets);
      expect(synth.spoken, ['Question number 1?', 'Question number 2?']);
      expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, isEmpty);
      expect(find.text('Recording'), findsNothing);
    });
  });
}
