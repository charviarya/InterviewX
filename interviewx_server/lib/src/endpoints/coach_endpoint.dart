import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth/auth_guard.dart';
import '../services/coach/coach_service.dart';

/// The learning coach for the signed-in user.
class CoachEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<CoachPlan> getPlan(Session session) =>
      CoachService.plan(session, AuthGuard.requireUserId(session));

  /// Writes the daily goal and weekly plan with the AI provider, from
  /// aggregated scores only. Fails clearly when AI is not set up or switched off.
  Future<CoachPlan> generateAiPlan(Session session) =>
      CoachService.generateAiPlan(session, AuthGuard.requireUserId(session));

  Future<void> dismissRecommendation(Session session, int recommendationId) =>
      CoachService.dismiss(session, AuthGuard.requireUserId(session), recommendationId);
}
