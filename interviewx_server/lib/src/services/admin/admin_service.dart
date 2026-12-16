import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../ai/ai_service.dart';
import '../coding/coding_service.dart';
import '../common/activity_logger.dart';
import '../common/app_errors.dart';
import '../common/like_pattern.dart';

/// Operations only administrators may run. Callers must have passed
/// `AuthGuard.requireAdmin` first; nothing here trusts the client.
///
/// Privacy: an administrator sees accounts, counts and scores, never another
/// user's answers, resume text or report text.
class AdminService {
  static const maxLimit = 50;
  static const maxSearchLength = 100;

  static Future<AdminOverview> overview(Session session) async {
    final now = DateTime.now().toUtc();
    final week = now.subtract(const Duration(days: 7));
    final month = now.subtract(const Duration(days: 30));

    final started = Stopwatch()..start();
    var dbOk = true;
    try {
      await session.db.unsafeQuery('SELECT 1');
    } catch (_) {
      dbOk = false;
    }
    final dbMs = started.elapsedMilliseconds;

    final totalUsers = await AppUserProfile.db.count(session);
    final newUsers = await AppUserProfile.db
        .count(session, where: (t) => t.createdAt >= week);
    final admins = await AppUserProfile.db
        .count(session, where: (t) => t.role.equals(UserRole.admin));
    final recent = await InterviewSession.db
        .find(session, where: (t) => t.startedAt >= week, limit: 5000);
    final activeUsers = {for (final s in recent) s.authUserId}.length;

    final usage = await AiUsageLog.db
        .find(session, where: (t) => t.createdAt >= month, limit: 20000);
    final byTask = <String, int>{};
    var prompt = 0, completion = 0, latency = 0, latencyN = 0, failures = 0;
    for (final u in usage) {
      byTask[u.task.name] = (byTask[u.task.name] ?? 0) + 1;
      prompt += u.promptTokens;
      completion += u.completionTokens;
      if (!u.success) failures++;
      if (u.success && u.latencyMs > 0) {
        latency += u.latencyMs;
        latencyN++;
      }
    }

    final activity = await ActivityLog.db
        .find(session, where: (t) => t.createdAt >= week, limit: 20000);
    final byAction = <String, int>{};
    for (final a in activity) {
      byAction[a.action] = (byAction[a.action] ?? 0) + 1;
    }

    final ai = AiService.resolve(session);
    final code = CodingService.status(session);

    return AdminOverview(
      totalUsers: totalUsers,
      newUsers7d: newUsers,
      adminCount: admins,
      activeUsers7d: activeUsers,
      totalInterviews: await InterviewSession.db.count(session),
      completedInterviews: await InterviewSession.db.count(session,
          where: (t) => t.status.equals(SessionStatus.completed)),
      inProgressInterviews: await InterviewSession.db.count(session,
          where: (t) =>
              t.status.equals(SessionStatus.inProgress) |
              t.status.equals(SessionStatus.paused)),
      reportsCount: await InterviewReport.db.count(session),
      answersEvaluated: await AnswerEvaluation.db.count(session),
      codingSubmissions: await CodingSubmission.db.count(session),
      aiRequests30d: usage.length,
      aiFailures30d: failures,
      aiPromptTokens30d: prompt,
      aiCompletionTokens30d: completion,
      aiAverageLatencyMs: latencyN == 0 ? null : (latency / latencyN).round(),
      aiRequestsByTask: byTask,
      activityByAction7d: byAction,
      databaseOk: dbOk,
      databaseLatencyMs: dbMs,
      aiConfigured: ai != null,
      aiProviderHost: ai?.client.providerLabel,
      aiModel: ai?.client.model,
      codeExecutionConfigured: code.executionAvailable,
      codeExecutionHost: code.providerHost,
      questionBankTotal: await QuestionBank.db.count(session),
      questionBankActive: await QuestionBank.db
          .count(session, where: (t) => t.isActive.equals(true)),
      serverTime: now,
    );
  }

  static Future<AdminUserPage> users(
    Session session, {
    String? search,
    int offset = 0,
    int limit = 20,
  }) async {
    final text = search?.trim() ?? '';
    if (text.length > maxSearchLength) {
      throw Errors.validation('The search text is too long.');
    }
    if (offset < 0) throw Errors.validation('The page offset cannot be negative.');
    final pattern = text.isEmpty ? null : likePattern(text);
    Expression filter(AppUserProfileTable t) => pattern == null
        ? Constant.bool(true)
        : (t.fullName.ilike(pattern) | t.email.ilike(pattern));

    final rows = await AppUserProfile.db.find(
      session,
      where: filter,
      orderByList: (t) => [t.createdAt.desc(), t.id.desc()],
      limit: limit.clamp(1, maxLimit),
      offset: offset,
    );
    final ids = {for (final r in rows) r.authUserId};
    final sessions = ids.isEmpty
        ? <InterviewSession>[]
        : await InterviewSession.db
            .find(session, where: (t) => t.authUserId.inSet(ids), limit: 20000);
    return AdminUserPage(
      items: [
        for (final r in rows)
          () {
            final mine = sessions.where((s) => s.authUserId == r.authUserId).toList();
            mine.sort((a, b) => b.startedAt.compareTo(a.startedAt));
            return AdminUserRow(
              userId: r.authUserId,
              fullName: r.fullName,
              email: r.email,
              role: r.role,
              createdAt: r.createdAt,
              interviewCount: mine.length,
              lastInterviewAt: mine.isEmpty ? null : mine.first.startedAt,
            );
          }(),
      ],
      total: await AppUserProfile.db.count(session, where: filter),
    );
  }

  /// Changes another account's role. An administrator cannot change their own
  /// role, so the platform can never be left without one.
  static Future<AdminUserRow> setRole(
    Session session,
    UuidValue adminId,
    UuidValue targetId,
    UserRole role,
  ) async {
    if (adminId == targetId) {
      throw Errors.validation('You cannot change your own role.');
    }
    final profile = await AppUserProfile.db
        .findFirstRow(session, where: (t) => t.authUserId.equals(targetId));
    if (profile == null) throw Errors.notFound('User');
    final saved = profile.role == role
        ? profile
        : await AppUserProfile.db.updateRow(
            session, profile.copyWith(role: role, updatedAt: DateTime.now().toUtc()));
    if (profile.role != role) {
      await ActivityLogger.log(session,
          action: 'admin_role_changed',
          userId: adminId,
          entityType: 'user',
          details: '${profile.role.name} -> ${role.name}');
    }
    final count = await InterviewSession.db
        .count(session, where: (t) => t.authUserId.equals(targetId));
    return AdminUserRow(
      userId: saved.authUserId,
      fullName: saved.fullName,
      email: saved.email,
      role: saved.role,
      createdAt: saved.createdAt,
      interviewCount: count,
    );
  }

  static Future<AdminReportPage> reports(Session session,
      {int offset = 0, int limit = 20}) async {
    if (offset < 0) throw Errors.validation('The page offset cannot be negative.');
    final rows = await InterviewReport.db.find(
      session,
      orderByList: (t) => [t.createdAt.desc(), t.id.desc()],
      limit: limit.clamp(1, maxLimit),
      offset: offset,
    );
    final interviewIds = {for (final r in rows) r.interviewId};
    final userIds = {for (final r in rows) r.authUserId};
    final interviews = interviewIds.isEmpty
        ? <InterviewSession>[]
        : await InterviewSession.db.find(session, where: (t) => t.id.inSet(interviewIds));
    final profiles = userIds.isEmpty
        ? <AppUserProfile>[]
        : await AppUserProfile.db.find(session, where: (t) => t.authUserId.inSet(userIds));
    return AdminReportPage(
      items: [
        for (final r in rows)
          AdminReportRow(
            interviewId: r.interviewId,
            interviewTitle: interviews
                    .where((i) => i.id == r.interviewId)
                    .map((i) => i.title)
                    .firstOrNull ??
                'Interview ${r.interviewId}',
            ownerName: profiles
                    .where((p) => p.authUserId == r.authUserId)
                    .map((p) => p.fullName)
                    .firstOrNull ??
                'Unknown',
            ownerEmail: profiles
                    .where((p) => p.authUserId == r.authUserId)
                    .map((p) => p.email)
                    .firstOrNull ??
                '',
            overallScore: r.overallScore,
            source: r.source,
            createdAt: r.createdAt,
          ),
      ],
      total: await InterviewReport.db.count(session),
    );
  }

  /// Removes a stored report (for example one built from a bad AI reply). The
  /// owner can build it again from their stored answers.
  static Future<void> deleteReport(
      Session session, UuidValue adminId, int interviewId) async {
    final report = await InterviewReport.db
        .findFirstRow(session, where: (t) => t.interviewId.equals(interviewId));
    if (report == null) throw Errors.notFound('Report');
    await session.db.transaction((tx) async {
      await InterviewReport.db.deleteRow(session, report, transaction: tx);
      final interview = await InterviewSession.db
          .findById(session, interviewId, transaction: tx);
      if (interview != null && interview.finalScore != null) {
        await InterviewSession.db.updateRow(
            session, interview.copyWith(finalScore: null),
            transaction: tx);
      }
    });
    await ActivityLogger.log(session,
        action: 'admin_report_deleted',
        userId: adminId,
        entityType: 'interview',
        entityId: interviewId);
  }
}
