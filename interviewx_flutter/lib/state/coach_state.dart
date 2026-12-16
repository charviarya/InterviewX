import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../core/api/client.dart';
import 'auth_state.dart';

/// The learning coach: a plan built from the user's own scored answers.
abstract class CoachRepository {
  Future<CoachPlan> plan();
  Future<CoachPlan> generateAiPlan();
  Future<void> dismiss(int recommendationId);
}

class ServerCoachRepository implements CoachRepository {
  @override
  Future<CoachPlan> plan() => client.coach.getPlan();

  @override
  Future<CoachPlan> generateAiPlan() => client.coach.generateAiPlan();

  @override
  Future<void> dismiss(int recommendationId) =>
      client.coach.dismissRecommendation(recommendationId);
}

final coachRepositoryProvider =
    Provider<CoachRepository>((ref) => ServerCoachRepository());

final coachProvider = FutureProvider.autoDispose<CoachPlan?>((ref) async {
  if (!ref.watch(authProvider)) return null;
  return ref.watch(coachRepositoryProvider).plan();
});
