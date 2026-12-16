import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../common/activity_logger.dart';
import '../common/app_errors.dart';
import '../common/like_pattern.dart';

/// The caller's interview history: search, filter, sort, page and delete.
/// Every query is limited to the caller's own interviews.
class HistoryService {
  static const maxLimit = 50;
  static const maxSearchLength = 100;
  static const _maxRows = 1000;

  static Future<HistoryPage> list(
    Session session,
    UuidValue userId, {
    String? search,
    InterviewType? type,
    SessionStatus? status,
    Difficulty? difficulty,
    HistorySort sort = HistorySort.newest,
    int offset = 0,
    int limit = 20,
  }) async {
    final text = search?.trim() ?? '';
    if (text.length > maxSearchLength) {
      throw Errors.validation('The search text is too long.');
    }
    if (offset < 0) throw Errors.validation('The page offset cannot be negative.');
    final pageSize = limit.clamp(1, maxLimit);
    final pattern = text.isEmpty ? null : likePattern(text);
    final idMatch = int.tryParse(text.startsWith('#') ? text.substring(1) : text);

    final rows = await InterviewSession.db.find(
      session,
      where: (t) {
        Expression e = t.authUserId.equals(userId);
        if (type != null) e = e & t.interviewType.equals(type);
        if (status != null) e = e & t.status.equals(status);
        if (difficulty != null) e = e & t.difficulty.equals(difficulty);
        if (pattern != null) {
          var m = t.title.ilike(pattern) | t.jobRole.ilike(pattern);
          if (idMatch != null) m = m | t.id.equals(idMatch);
          e = e & m;
        }
        return e;
      },
      limit: _maxRows,
    );

    // Sorted in memory: unscored interviews must stay in the list whichever
    // way scores are ordered, and a user's own history is small.
    rows.sort((a, b) => switch (sort) {
          HistorySort.newest => _byDate(b, a),
          HistorySort.oldest => _byDate(a, b),
          HistorySort.highestScore => _byScore(a, b, descending: true),
          HistorySort.lowestScore => _byScore(a, b, descending: false),
        });

    final page = rows.skip(offset).take(pageSize).toList();
    return HistoryPage(items: await _items(session, userId, page), total: rows.length);
  }

  static int _byDate(InterviewSession a, InterviewSession b) {
    final c = a.startedAt.compareTo(b.startedAt);
    return c != 0 ? c : a.id!.compareTo(b.id!);
  }

  /// Interviews without a score always come last.
  static int _byScore(InterviewSession a, InterviewSession b,
      {required bool descending}) {
    final x = a.finalScore;
    final y = b.finalScore;
    if (x == null && y == null) return _byDate(b, a);
    if (x == null) return 1; // a goes after b
    if (y == null) return -1;
    final c = descending ? y.compareTo(x) : x.compareTo(y);
    return c != 0 ? c : _byDate(b, a);
  }

  static Future<List<HistoryItem>> _items(
      Session session, UuidValue userId, List<InterviewSession> page) async {
    if (page.isEmpty) return [];
    final ids = {for (final s in page) s.id!};
    final questions = await InterviewQuestion.db.find(session,
        where: (t) => t.authUserId.equals(userId) & t.interviewId.inSet(ids));
    final answers = await InterviewAnswer.db.find(session,
        where: (t) =>
            t.authUserId.equals(userId) &
            t.interviewId.inSet(ids) &
            t.skipped.equals(false));
    final reports = await InterviewReport.db.find(session,
        where: (t) => t.authUserId.equals(userId) & t.interviewId.inSet(ids));
    final reported = {for (final r in reports) r.interviewId};
    return [
      for (final s in page)
        HistoryItem(
          id: s.id!,
          title: s.title,
          jobRole: s.jobRole,
          interviewType: s.interviewType,
          difficulty: s.difficulty,
          startedAt: s.startedAt,
          durationSeconds: s.elapsedSeconds,
          score: s.finalScore,
          status: s.status,
          answeredCount: answers.where((a) => a.interviewId == s.id).length,
          questionCount: questions.where((q) => q.interviewId == s.id).length,
          hasReport: reported.contains(s.id),
        ),
    ];
  }

  /// Deletes one of the caller's interviews with its questions, answers,
  /// evaluations and report (database cascade). Someone else's interview looks
  /// the same as one that does not exist.
  static Future<void> delete(
      Session session, UuidValue userId, int interviewId) async {
    final row = await InterviewSession.db.findFirstRow(session,
        where: (t) => t.id.equals(interviewId) & t.authUserId.equals(userId));
    if (row == null) throw Errors.notFound('Interview');
    await InterviewSession.db.deleteRow(session, row);
    await ActivityLogger.log(session,
        action: 'interview_deleted',
        userId: userId,
        entityType: 'interview',
        entityId: interviewId);
  }
}
