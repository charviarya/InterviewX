import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../core/api/client.dart';
import 'auth_state.dart';

/// Everything the coding pages ask of the server. Pages go through this so
/// tests can replace it; the default talks to the Serverpod endpoint. The
/// server never runs code itself: it forwards it to a sandbox service, or
/// only saves the attempt when none is configured.
abstract class CodingRepository {
  Future<CodingStatus> status();
  Future<List<CodingChallengeView>> challenges();
  Future<CodingChallengeView> challenge(int id);
  Future<CodingRunResult> run(
      {required int challengeId, required String language, required String code});
  Future<CodingRunResult> submit(
      {required int challengeId, required String language, required String code});
  Future<List<CodingSubmission>> submissions(int challengeId);
}

class ServerCodingRepository implements CodingRepository {
  @override
  Future<CodingStatus> status() => client.coding.getStatus();

  @override
  Future<List<CodingChallengeView>> challenges() => client.coding.listChallenges();

  @override
  Future<CodingChallengeView> challenge(int id) => client.coding.getChallenge(id);

  @override
  Future<CodingRunResult> run(
          {required int challengeId, required String language, required String code}) =>
      client.coding.runCode(challengeId: challengeId, language: language, code: code);

  @override
  Future<CodingRunResult> submit(
          {required int challengeId, required String language, required String code}) =>
      client.coding.submitCode(challengeId: challengeId, language: language, code: code);

  @override
  Future<List<CodingSubmission>> submissions(int challengeId) =>
      client.coding.getSubmissions(challengeId);
}

final codingRepositoryProvider =
    Provider<CodingRepository>((ref) => ServerCodingRepository());

/// Whether code can really be run on this server, and where it is sent.
final codingStatusProvider = FutureProvider.autoDispose<CodingStatus>((ref) async {
  return ref.watch(codingRepositoryProvider).status();
});

final codingChallengesProvider =
    FutureProvider.autoDispose<List<CodingChallengeView>>((ref) async {
  if (!ref.watch(authProvider)) return const [];
  return ref.watch(codingRepositoryProvider).challenges();
});

final codingChallengeProvider =
    FutureProvider.autoDispose.family<CodingChallengeView, int>((ref, id) async {
  return ref.watch(codingRepositoryProvider).challenge(id);
});

/// The signed-in user's own attempts on one challenge, newest first.
final codingSubmissionsProvider =
    FutureProvider.autoDispose.family<List<CodingSubmission>, int>((ref, id) async {
  return ref.watch(codingRepositoryProvider).submissions(id);
});
