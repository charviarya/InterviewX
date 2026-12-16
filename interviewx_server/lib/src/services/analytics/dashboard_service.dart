import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../coach/coach_service.dart';

/// Builds the dashboard from the user's own database records. Nothing here is
/// hard-coded or random: a brand-new account yields zeros and empty lists.
class DashboardService {
  static const _maxSessions = 1000;
  static const _weeks = 8;
  static const _months = 6;
  static const _trendPoints = 20;

  static Future<DashboardData> build(Session session, UuidValue userId,
      {DateTime? now}) async {
    final clock = (now ?? DateTime.now()).toUtc();
    await CoachService.ensureRows(session, userId);

    final sessions = await InterviewSession.db.find(
      session,
      where: (t) => t.authUserId.equals(userId),
      orderByList: (t) => [t.startedAt.desc()],
      limit: _maxSessions,
    );
    final answered = await InterviewAnswer.db.count(
      session,
      where: (t) => t.authUserId.equals(userId) & t.skipped.equals(false),
    );

    final scored = sessions.where(_isScored).toList();
    final scores = scored.map((s) => s.finalScore!).toList();

    final stats = DashboardStats(
      totalInterviews: sessions.length,
      completedInterviews:
          sessions.where((s) => s.status == SessionStatus.completed).length,
      averageScore: scores.isEmpty ? null : _round(_mean(scores)),
      bestScore: scores.isEmpty ? null : _round(scores.reduce((a, b) => a > b ? a : b)),
      practiceSeconds: sessions.fold<int>(0, (sum, s) => sum + s.elapsedSeconds),
      questionsAnswered: answered,
    );

    return DashboardData(
      stats: stats,
      scoreTrend: _scoreTrend(scored),
      weeklyProgress: _weekly(sessions, clock),
      monthlyProgress: _monthly(sessions, clock),
      recentInterviews: sessions.take(5).map(_summary).toList(),
      recommendations: await LearningRecommendation.db.find(
        session,
        where: (t) => t.authUserId.equals(userId) & t.dismissed.equals(false),
        orderByList: (t) => [t.priority.desc()],
        limit: 4,
      ),
      recentActivity: await _activity(session, userId),
    );
  }

  static InterviewSummary _summary(InterviewSession s) => InterviewSummary(
        id: s.id!,
        title: s.title,
        jobRole: s.jobRole,
        interviewType: s.interviewType,
        startedAt: s.startedAt,
        durationSeconds: s.elapsedSeconds,
        score: s.finalScore,
        status: s.status,
      );

  /// An interview counts towards scores once it has a report score. That
  /// includes one ended early: its score covers the questions answered.
  static bool _isScored(InterviewSession s) =>
      s.finalScore != null &&
      (s.status == SessionStatus.completed || s.status == SessionStatus.abandoned);

  /// Chronological scores of the latest scored interviews.
  static List<ProgressPoint> _scoreTrend(List<InterviewSession> scored) {
    final latest = scored.take(_trendPoints).toList().reversed;
    return [
      for (final s in latest)
        ProgressPoint(
          label: _shortDate(s.completedAt ?? s.startedAt),
          periodStart: s.completedAt ?? s.startedAt,
          averageScore: _round(s.finalScore!),
          interviewCount: 1,
          practiceMinutes: (s.elapsedSeconds / 60).round(),
        ),
    ];
  }

  static List<ProgressPoint> _weekly(List<InterviewSession> sessions, DateTime now) {
    final thisWeek = _startOfWeek(now);
    return [
      for (var i = _weeks - 1; i >= 0; i--)
        _bucket(
          sessions,
          start: thisWeek.subtract(Duration(days: 7 * i)),
          end: thisWeek.subtract(Duration(days: 7 * (i - 1))),
          label: _shortDate(thisWeek.subtract(Duration(days: 7 * i))),
        ),
    ];
  }

  static List<ProgressPoint> _monthly(List<InterviewSession> sessions, DateTime now) {
    return [
      for (var i = _months - 1; i >= 0; i--)
        () {
          final start = DateTime.utc(now.year, now.month - i, 1);
          final end = DateTime.utc(now.year, now.month - i + 1, 1);
          return _bucket(sessions, start: start, end: end, label: _monthName(start));
        }(),
    ];
  }

  static ProgressPoint _bucket(
    List<InterviewSession> sessions, {
    required DateTime start,
    required DateTime end,
    required String label,
  }) {
    final inRange = sessions.where((s) {
      final at = (s.completedAt ?? s.startedAt).toUtc();
      return !at.isBefore(start) && at.isBefore(end);
    }).toList();
    final scores = inRange.where(_isScored).map((s) => s.finalScore!).toList();
    return ProgressPoint(
      label: label,
      periodStart: start,
      averageScore: scores.isEmpty ? null : _round(_mean(scores)),
      interviewCount: inRange.length,
      practiceMinutes:
          (inRange.fold<int>(0, (sum, s) => sum + s.elapsedSeconds) / 60).round(),
    );
  }

  static Future<List<ActivityItem>> _activity(Session session, UuidValue userId) async {
    final rows = await ActivityLog.db.find(
      session,
      where: (t) => t.authUserId.equals(userId),
      orderByList: (t) => [t.createdAt.desc()],
      limit: 8,
    );
    return [
      for (final r in rows)
        ActivityItem(
          action: r.action,
          description: describeAction(r.action),
          occurredAt: r.createdAt,
        ),
    ];
  }

  /// Human readable text for audit actions that are safe to show to the owner.
  static String describeAction(String action) => switch (action) {
        'user_registered' => 'Joined InterviewX',
        'profile_updated' => 'Updated your profile',
        'profile_picture_updated' => 'Changed your profile picture',
        'interview_created' => 'Started an interview',
        'interview_completed' => 'Completed an interview',
        'interview_ended_early' => 'Ended an interview early',
        'resume_uploaded' => 'Uploaded a resume',
        'report_generated' => 'Generated an interview report',
        _ => _humanize(action),
      };

  static String _humanize(String action) {
    final text = action.replaceAll('_', ' ').trim();
    return text.isEmpty ? 'Activity' : text[0].toUpperCase() + text.substring(1);
  }

  static double _mean(List<double> v) => v.reduce((a, b) => a + b) / v.length;
  static double _round(double v) => (v * 10).round() / 10;

  static DateTime _startOfWeek(DateTime d) {
    final day = DateTime.utc(d.year, d.month, d.day);
    return day.subtract(Duration(days: day.weekday - 1)); // Monday
  }

  static const _months3 = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  static String _monthName(DateTime d) => _months3[d.month - 1];
  static String _shortDate(DateTime d) {
    final u = d.toUtc();
    return '${_months3[u.month - 1]} ${u.day}';
  }
}
