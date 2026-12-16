import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth/auth_guard.dart';
import '../services/coding/coding_service.dart';

/// Coding practice for the signed-in user. Submitted code is never run by this
/// server: it goes to a separate sandbox service, or is only saved as practice
/// when none is configured. Hidden test cases never leave the server.
class CodingEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Whether code can really be run, and where it would be sent.
  Future<CodingStatus> getStatus(Session session) async {
    AuthGuard.requireUserId(session);
    return CodingService.status(session);
  }

  Future<List<CodingChallengeView>> listChallenges(Session session) =>
      CodingService.list(session, AuthGuard.requireUserId(session));

  Future<CodingChallengeView> getChallenge(Session session, int challengeId) =>
      CodingService.get(session, AuthGuard.requireUserId(session), challengeId);

  /// Runs the code against the sample tests. Nothing is stored.
  Future<CodingRunResult> runCode(
    Session session, {
    required int challengeId,
    required String language,
    required String code,
  }) =>
      CodingService.run(session, AuthGuard.requireUserId(session),
          challengeId: challengeId, language: language, code: code);

  /// Runs the sample and hidden tests and stores the attempt in the user's
  /// history (or saves it as a practice-only attempt without a sandbox).
  Future<CodingRunResult> submitCode(
    Session session, {
    required int challengeId,
    required String language,
    required String code,
  }) =>
      CodingService.submit(session, AuthGuard.requireUserId(session),
          challengeId: challengeId, language: language, code: code);

  /// The user's own recent attempts on one challenge, newest first.
  Future<List<CodingSubmission>> getSubmissions(Session session, int challengeId) =>
      CodingService.submissions(session, AuthGuard.requireUserId(session), challengeId);
}
