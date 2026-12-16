import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../analytics/analytics_service.dart';
import '../common/app_errors.dart';

/// Creates and manages in-app notifications. There is no email or push: a
/// notification is a row the owner sees in the notification centre. Every
/// kind honours the matching switch in the user's settings.
class NotificationService {
  static const maxPerUser = 200;
  static const maxLimit = 50;

  static Future<bool> _enabled(
      Session session, UuidValue userId, NotificationKind kind) async {
    final s = await UserSettings.db
        .findFirstRow(session, where: (t) => t.authUserId.equals(userId));
    if (s == null) return true; // defaults are all on
    return switch (kind) {
      NotificationKind.interviewCompleted ||
      NotificationKind.reportReady =>
        s.notifyInterviewComplete,
      NotificationKind.dailyReminder => s.notifyDailyReminder,
      NotificationKind.weeklySummary => s.notifyWeeklySummary,
      NotificationKind.recommendedChallenge => s.notifyRecommendations,
      NotificationKind.system => true,
    };
  }

  /// Stores a notification unless the user switched that kind off. Never
  /// throws: a failed notification must not break the action behind it.
  static Future<AppNotification?> notify(
    Session session,
    UuidValue userId, {
    required NotificationKind kind,
    required String title,
    required String body,
    String? link,
  }) async {
    try {
      if (!await _enabled(session, userId, kind)) return null;
      final saved = await AppNotification.db.insertRow(
        session,
        AppNotification(
          authUserId: userId,
          kind: kind,
          title: title,
          body: body,
          link: link,
        ),
      );
      await _prune(session, userId);
      return saved;
    } catch (e, st) {
      session.log('Failed to create a notification',
          level: LogLevel.warning, exception: e, stackTrace: st);
      return null;
    }
  }

  static Future<void> _prune(Session session, UuidValue userId) async {
    final count = await AppNotification.db
        .count(session, where: (t) => t.authUserId.equals(userId));
    if (count <= maxPerUser) return;
    final oldest = await AppNotification.db.find(
      session,
      where: (t) => t.authUserId.equals(userId),
      orderByList: (t) => [t.createdAt.asc(), t.id.asc()],
      limit: count - maxPerUser,
    );
    await AppNotification.db.delete(session, oldest);
  }

  static Future<void> interviewCompleted(
      Session session, UuidValue userId, InterviewSession interview) async {
    final link = '/app/interview/${interview.id}';
    final already = await AppNotification.db.count(session,
        where: (t) =>
            t.authUserId.equals(userId) &
            t.kind.equals(NotificationKind.interviewCompleted) &
            t.link.equals(link));
    if (already > 0) return;
    await notify(session, userId,
        kind: NotificationKind.interviewCompleted,
        title: 'Interview completed',
        body: '"${interview.title}" is finished. Score your answers to get a report.',
        link: link);
  }

  static Future<void> reportReady(
          Session session, UuidValue userId, InterviewSession interview, double score) =>
      notify(session, userId,
          kind: NotificationKind.reportReady,
          title: 'Your report is ready',
          body: '"${interview.title}" scored ${score.round()} out of 100.',
          link: '/app/interview/${interview.id}/report').then((_) {});

  /// A recommendation notice, at most once a week for the same topic.
  static Future<void> recommendTopic(
      Session session, UuidValue userId, String topic, double score) async {
    final title = 'Recommended: practise $topic';
    final since = DateTime.now().toUtc().subtract(const Duration(days: 7));
    final seen = await AppNotification.db.count(session,
        where: (t) =>
            t.authUserId.equals(userId) &
            t.kind.equals(NotificationKind.recommendedChallenge) &
            t.title.equals(title) &
            (t.createdAt >= since));
    if (seen > 0) return;
    await notify(session, userId,
        kind: NotificationKind.recommendedChallenge,
        title: title,
        body: 'Your average on $topic is ${score.round()} out of 100. '
            'The coach has questions and a plan for it.',
        link: '/app/coach');
  }

  /// Creates the reminder and weekly summary that are due. There is no
  /// background scheduler: this runs when the app asks for the notification
  /// count or list, so a notice appears the next time the user opens the app.
  /// Times are UTC. New accounts (no interviews yet) get no reminders.
  static Future<void> ensureScheduled(Session session, UuidValue userId,
      {DateTime? now}) async {
    try {
      final clock = (now ?? DateTime.now()).toUtc();
      final everStarted = await InterviewSession.db
          .count(session, where: (t) => t.authUserId.equals(userId), limit: 1);
      if (everStarted == 0) return;

      final today = DateTime.utc(clock.year, clock.month, clock.day);
      final practicedToday = await InterviewSession.db.count(session,
          where: (t) => t.authUserId.equals(userId) & (t.startedAt >= today));
      final remindedToday = await AppNotification.db.count(session,
          where: (t) =>
              t.authUserId.equals(userId) &
              t.kind.equals(NotificationKind.dailyReminder) &
              (t.createdAt >= today));
      if (practicedToday == 0 && remindedToday == 0) {
        final goal = await LearningRecommendation.db.findFirstRow(session,
            where: (t) =>
                t.authUserId.equals(userId) &
                t.kind.equals(RecommendationKind.dailyGoal) &
                t.dismissed.equals(false),
            orderByList: (t) => [t.createdAt.desc()]);
        await notify(session, userId,
            kind: NotificationKind.dailyReminder,
            title: 'Time for today\'s practice',
            body: goal?.body ??
                'You have not practised yet today. A short 10-minute interview helps.',
            link: '/app/interview/new');
      }

      final weekAgo = clock.subtract(const Duration(days: 7));
      final lastWeekly = await AppNotification.db.findFirstRow(session,
          where: (t) =>
              t.authUserId.equals(userId) &
              t.kind.equals(NotificationKind.weeklySummary),
          orderByList: (t) => [t.createdAt.desc()]);
      if (lastWeekly == null || lastWeekly.createdAt.isBefore(weekAgo)) {
        final week = await AnalyticsService.build(
            session, userId, AnalyticsRange.days7, now: clock);
        if (week.interviewsStarted > 0 && await _enabled(session, userId, NotificationKind.weeklySummary)) {
          final avg = week.averageInterviewScore;
          await notify(session, userId,
              kind: NotificationKind.weeklySummary,
              title: 'Your week in practice',
              body: 'In the last 7 days you started ${week.interviewsStarted} '
                  'interview${week.interviewsStarted == 1 ? '' : 's'} '
                  '(${week.interviewsCompleted} completed), practised '
                  '${(week.practiceSeconds / 60).round()} minutes and answered '
                  '${week.questionsAnswered} questions.'
                  '${avg == null ? '' : ' Average interview score: ${avg.round()}.'}',
              link: '/app/analytics');
        }
      }
    } catch (e, st) {
      session.log('Could not schedule notifications',
          level: LogLevel.warning, exception: e, stackTrace: st);
    }
  }

  // ---------------------------------------------------------------- reading

  static Future<NotificationPage> list(
    Session session,
    UuidValue userId, {
    bool unreadOnly = false,
    int offset = 0,
    int limit = 20,
  }) async {
    if (offset < 0) throw Errors.validation('The page offset cannot be negative.');
    final size = limit.clamp(1, maxLimit);
    Expression filter(AppNotificationTable t) => unreadOnly
        ? t.authUserId.equals(userId) & t.isRead.equals(false)
        : t.authUserId.equals(userId);
    final items = await AppNotification.db.find(
      session,
      where: filter,
      orderByList: (t) => [t.createdAt.desc(), t.id.desc()],
      limit: size,
      offset: offset,
    );
    return NotificationPage(
      items: items,
      total: await AppNotification.db.count(session, where: filter),
      unread: await unreadCount(session, userId),
    );
  }

  static Future<int> unreadCount(Session session, UuidValue userId) =>
      AppNotification.db.count(session,
          where: (t) => t.authUserId.equals(userId) & t.isRead.equals(false));

  static Future<AppNotification> _own(
      Session session, UuidValue userId, int id) async {
    final n = await AppNotification.db.findFirstRow(session,
        where: (t) => t.id.equals(id) & t.authUserId.equals(userId));
    if (n == null) throw Errors.notFound('Notification');
    return n;
  }

  static Future<void> markRead(Session session, UuidValue userId, int id) async {
    final n = await _own(session, userId, id);
    if (!n.isRead) {
      await AppNotification.db.updateRow(session, n.copyWith(isRead: true));
    }
  }

  static Future<void> markAllRead(Session session, UuidValue userId) async {
    final unread = await AppNotification.db.find(session,
        where: (t) => t.authUserId.equals(userId) & t.isRead.equals(false));
    if (unread.isEmpty) return;
    await AppNotification.db.update(
        session, [for (final n in unread) n.copyWith(isRead: true)]);
  }

  static Future<void> delete(Session session, UuidValue userId, int id) async {
    final n = await _own(session, userId, id);
    await AppNotification.db.deleteRow(session, n);
  }
}
