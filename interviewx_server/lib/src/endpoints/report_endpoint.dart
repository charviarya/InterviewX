import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth/auth_guard.dart';
import '../services/reports/evaluation_service.dart';
import '../services/reports/report_service.dart';

/// Answer evaluation and reports for the signed-in user's finished interviews.
/// The user id always comes from the session, never from a parameter.
class ReportEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<ReportView> getReport(Session session, int interviewId) =>
      ReportService.view(session, AuthGuard.requireUserId(session), interviewId);

  /// Scores one answer. Safe to call again: a stored evaluation is returned
  /// as is, without another model call.
  Future<AnswerEvaluation> evaluateAnswer(
          Session session, int interviewId, int answerId) =>
      EvaluationService.evaluate(session, AuthGuard.requireUserId(session),
          interviewId: interviewId, answerId: answerId);

  /// Builds the report from the evaluated answers (or returns the existing one).
  Future<InterviewReport> generateReport(Session session, int interviewId) =>
      ReportService.generate(session, AuthGuard.requireUserId(session), interviewId);
}
