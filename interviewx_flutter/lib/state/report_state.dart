import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../core/api/client.dart';
import '../core/errors/error_text.dart';
import 'dashboard_state.dart';

/// Everything the report screen shows for one finished interview.
final reportProvider =
    FutureProvider.autoDispose.family<ReportView, int>((ref, interviewId) {
  return client.report.getReport(interviewId);
});

/// Progress of scoring the answers of one interview.
class ScoringState {
  final bool running;
  final int done;
  final int total;
  final int failed;
  final String? error;

  const ScoringState({
    this.running = false,
    this.done = 0,
    this.total = 0,
    this.failed = 0,
    this.error,
  });

  bool get hasFailures => failed > 0 || error != null;
}

/// Scores the pending answers one at a time, then builds the report. Each
/// answer is its own request, so one failure never loses the others, and
/// asking again only scores what is still missing.
class ScoringController extends Notifier<ScoringState> {
  final int interviewId;
  ScoringController(this.interviewId);

  @override
  ScoringState build() => const ScoringState();

  void _publish(ScoringState s) {
    if (ref.mounted) state = s;
  }

  /// Scores [pendingAnswerIds]; if every answer was scored, builds the report.
  Future<void> run(List<int> pendingAnswerIds) async {
    if (state.running || pendingAnswerIds.isEmpty) return;
    // Keep going if the user leaves the page: the work is saved as it goes.
    final link = ref.keepAlive();
    try {
      var done = 0, failed = 0;
      String? error;
      _publish(ScoringState(running: true, total: pendingAnswerIds.length));
      for (final id in pendingAnswerIds) {
        try {
          await client.report.evaluateAnswer(interviewId, id);
        } on AppException catch (e) {
          failed++;
          error = e.message;
          // No point trying the rest if the provider is off or the limit is hit.
          if (e.code == 'aiNotConfigured' || e.code == 'aiDisabled' || e.code == 'rateLimited') {
            failed += pendingAnswerIds.length - done - 1;
            done = pendingAnswerIds.length;
            break;
          }
        } catch (e) {
          failed++;
          error = friendlyError(e);
        }
        done++;
        _publish(ScoringState(
            running: true,
            done: done,
            total: pendingAnswerIds.length,
            failed: failed,
            error: error));
      }
      if (failed == 0) {
        try {
          await client.report.generateReport(interviewId);
        } catch (e) {
          error = friendlyError(e);
          failed = 1;
        }
      }
      _publish(ScoringState(
          done: pendingAnswerIds.length,
          total: pendingAnswerIds.length,
          failed: failed,
          error: error));
      _refresh();
    } finally {
      link.close();
    }
  }

  /// Builds the report from the answers that are already scored.
  Future<void> buildReport() async {
    if (state.running) return;
    final link = ref.keepAlive();
    try {
      _publish(const ScoringState(running: true, total: 1));
      String? error;
      try {
        await client.report.generateReport(interviewId);
      } catch (e) {
        error = friendlyError(e);
      }
      _publish(ScoringState(done: 1, total: 1, failed: error == null ? 0 : 1, error: error));
      _refresh();
    } finally {
      link.close();
    }
  }

  void _refresh() {
    if (!ref.mounted) return;
    ref.invalidate(reportProvider(interviewId));
    ref.invalidate(dashboardProvider);
  }
}

final scoringProvider = NotifierProvider.autoDispose
    .family<ScoringController, ScoringState, int>(ScoringController.new);
