import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth/auth_guard.dart';
import '../services/interview/interview_service.dart';

/// Interview sessions for the signed-in user. Ownership is enforced in the
/// service: the user id always comes from the session, never from a parameter.
class InterviewEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<InterviewView> createInterview(
          Session session, InterviewConfig config) =>
      InterviewService.create(session, AuthGuard.requireUserId(session), config);

  Future<InterviewView> getInterview(Session session, int interviewId) =>
      InterviewService.get(session, AuthGuard.requireUserId(session), interviewId);

  /// The latest unfinished interview, used to offer "resume" after a refresh.
  Future<InterviewView?> getActiveInterview(Session session) =>
      InterviewService.active(session, AuthGuard.requireUserId(session));

  Future<InterviewView> submitAnswer(
    Session session, {
    required int interviewId,
    required int questionId,
    required String text,
    required AnswerInputMode inputMode,
    required int timeSpentSeconds,
    required int elapsedSeconds,
  }) =>
      InterviewService.submitAnswer(session, AuthGuard.requireUserId(session),
          interviewId: interviewId,
          questionId: questionId,
          text: text,
          inputMode: inputMode,
          timeSpentSeconds: timeSpentSeconds,
          elapsedSeconds: elapsedSeconds);

  Future<InterviewView> skipQuestion(
    Session session, {
    required int interviewId,
    required int questionId,
    required int timeSpentSeconds,
    required int elapsedSeconds,
  }) =>
      InterviewService.skipQuestion(session, AuthGuard.requireUserId(session),
          interviewId: interviewId,
          questionId: questionId,
          timeSpentSeconds: timeSpentSeconds,
          elapsedSeconds: elapsedSeconds);

  Future<InterviewView> saveProgress(
          Session session, int interviewId, int elapsedSeconds) =>
      InterviewService.saveProgress(
          session, AuthGuard.requireUserId(session), interviewId, elapsedSeconds);

  Future<InterviewView> pauseInterview(
          Session session, int interviewId, int elapsedSeconds) =>
      InterviewService.pause(
          session, AuthGuard.requireUserId(session), interviewId, elapsedSeconds);

  Future<InterviewView> resumeInterview(Session session, int interviewId) =>
      InterviewService.resume(
          session, AuthGuard.requireUserId(session), interviewId);

  Future<InterviewView> endInterview(
          Session session, int interviewId, int elapsedSeconds) =>
      InterviewService.end(
          session, AuthGuard.requireUserId(session), interviewId, elapsedSeconds);
}
