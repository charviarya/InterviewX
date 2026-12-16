import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../core/api/client.dart';
import 'auth_state.dart';
import 'dashboard_state.dart';

/// The user's latest unfinished interview, used to offer "resume".
final activeInterviewProvider =
    FutureProvider.autoDispose<InterviewView?>((ref) async {
  if (!ref.watch(authProvider)) return null;
  return client.interview.getActiveInterview();
});

/// One interview as shown in the room. Every action calls the server and
/// replaces the state with the server's answer, so what is on screen is what
/// is stored; nothing is kept only in memory.
class InterviewNotifier extends AsyncNotifier<InterviewView> {
  final int interviewId;
  InterviewNotifier(this.interviewId);

  @override
  Future<InterviewView> build() => client.interview.getInterview(interviewId);

  /// Seeds the state with a view the caller already has (right after creation).
  void seed(InterviewView view) => state = AsyncData(view);

  InterviewView get _view => state.requireValue;

  Future<InterviewView> _apply(Future<InterviewView> call) async {
    final view = await call;
    state = AsyncData(view);
    // Statistics change as soon as an interview finishes.
    ref.invalidate(dashboardProvider);
    ref.invalidate(activeInterviewProvider);
    return view;
  }

  Future<void> reload() async {
    state = await AsyncValue.guard(() => client.interview.getInterview(interviewId));
  }

  Future<InterviewView> submit({
    required int questionId,
    required String text,
    required int timeSpentSeconds,
    required int elapsedSeconds,
    AnswerInputMode inputMode = AnswerInputMode.text,
  }) =>
      _apply(client.interview.submitAnswer(
        interviewId: interviewId,
        questionId: questionId,
        text: text,
        inputMode: inputMode,
        timeSpentSeconds: timeSpentSeconds,
        elapsedSeconds: elapsedSeconds,
      ));

  Future<InterviewView> skip({
    required int questionId,
    required int timeSpentSeconds,
    required int elapsedSeconds,
  }) =>
      _apply(client.interview.skipQuestion(
        interviewId: interviewId,
        questionId: questionId,
        timeSpentSeconds: timeSpentSeconds,
        elapsedSeconds: elapsedSeconds,
      ));

  Future<InterviewView> pause(int elapsedSeconds) =>
      _apply(client.interview.pauseInterview(interviewId, elapsedSeconds));

  Future<InterviewView> resume() =>
      _apply(client.interview.resumeInterview(interviewId));

  Future<InterviewView> end(int elapsedSeconds) =>
      _apply(client.interview.endInterview(interviewId, elapsedSeconds));

  /// Periodic save so a closed tab loses at most a few seconds of timing.
  Future<void> heartbeat(int elapsedSeconds) async {
    if (_view.session.status != SessionStatus.inProgress) return;
    state = AsyncData(
        await client.interview.saveProgress(interviewId, elapsedSeconds));
  }
}

final interviewProvider = AsyncNotifierProvider.autoDispose
    .family<InterviewNotifier, InterviewView, int>(InterviewNotifier.new);
