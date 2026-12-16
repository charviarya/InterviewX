import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

/// Builds the analytics page from the caller's own interviews and evaluated
/// answers. Every figure is computed from stored rows; a user with no data
/// gets nulls, zeros and empty lists rather than invented numbers.
class AnalyticsService {
  static const _maxSessions = 1000;
  static const _maxEvaluations = 5000;
  static const _performancePoints = 40;

  /// Days covered by each range. [AnalyticsRange.allTime] has no start.
  static int? daysOf(AnalyticsRange range) => switch (range) {
        AnalyticsRange.days7 => 7,
        AnalyticsRange.days30 => 30,
        AnalyticsRange.days90 => 90,
        AnalyticsRange.allTime => null,
      };

  /// Topic name used for grouping: the question's own topic, else its category.
  static String topicOf(InterviewQuestion q) {
    final t = q.topic?.trim();
    if (t != null && t.isNotEmpty) return t;
    return categoryLabel(q.category);
  }

  static String categoryLabel(QuestionCategory c) => switch (c) {
        QuestionCategory.hr => 'HR',
        QuestionCategory.technical => 'Technical',
        QuestionCategory.coding => 'Coding',
        QuestionCategory.behavioral => 'Behavioral',
        QuestionCategory.aptitude => 'Aptitude',
      };

  /// Technical, coding and aptitude questions count as "technical"; HR and
  /// behavioural ones as "HR".
  static bool isTechnical(QuestionCategory c) =>
      c == QuestionCategory.technical ||
      c == QuestionCategory.coding ||
      c == QuestionCategory.aptitude;

  static Future<AnalyticsData> build(
    Session session,
    UuidValue userId,
    AnalyticsRange range, {
    DateTime? now,
  }) async {
    final clock = (now ?? DateTime.now()).toUtc();
    final days = daysOf(range);
    final since = days == null ? null : clock.subtract(Duration(days: days));

    final sessions = await InterviewSession.db.find(
      session,
      where: (t) => since == null
          ? t.authUserId.equals(userId)
          : t.authUserId.equals(userId) & (t.startedAt >= since),
      orderByList: (t) => [t.startedAt.desc()],
      limit: _maxSessions,
    );
    final answered = await InterviewAnswer.db.count(
      session,
      where: (t) => since == null
          ? t.authUserId.equals(userId) & t.skipped.equals(false)
          : t.authUserId.equals(userId) &
              t.skipped.equals(false) &
              (t.submittedAt >= since),
    );
    final evals = await AnswerEvaluation.db.find(
      session,
      where: (t) => since == null
          ? t.authUserId.equals(userId)
          : t.authUserId.equals(userId) & (t.createdAt >= since),
      limit: _maxEvaluations,
    );
    final questionByEval = await questionsFor(session, userId, evals);

    final started = sessions.length;
    final completed =
        sessions.where((s) => s.status == SessionStatus.completed).length;
    final scored = sessions.where(_isScored).toList();

    final techScores = <double>[];
    final hrScores = <double>[];
    final communication = <double>[];
    final topicScores = <String, List<double>>{};
    for (final e in evals) {
      communication.add(e.communication.toDouble());
      final q = questionByEval[e.id];
      if (q == null) continue;
      (isTechnical(q.category) ? techScores : hrScores).add(e.overallScore);
      topicScores.putIfAbsent(topicOf(q), () => []).add(e.overallScore);
    }

    final topics = [
      for (final entry in topicScores.entries)
        TopicStat(
          topic: entry.key,
          averageScore: _round(_mean(entry.value)),
          answerCount: entry.value.length,
        ),
    ]..sort((a, b) {
        final c = a.averageScore.compareTo(b.averageScore);
        return c != 0 ? c : a.topic.compareTo(b.topic);
      });
    final split = _split(topics);

    return AnalyticsData(
      range: range,
      interviewsStarted: started,
      interviewsCompleted: completed,
      completionRate: started == 0 ? null : _round(completed * 100 / started),
      scoredInterviews: scored.length,
      averageInterviewScore:
          scored.isEmpty ? null : _round(_mean([for (final s in scored) s.finalScore!])),
      practiceSeconds: sessions.fold<int>(0, (sum, s) => sum + s.elapsedSeconds),
      questionsAnswered: answered,
      answersEvaluated: evals.length,
      averageAnswerScore: evals.isEmpty
          ? null
          : _round(_mean([for (final e in evals) e.overallScore])),
      technicalScore: techScores.isEmpty ? null : _round(_mean(techScores)),
      technicalAnswers: techScores.length,
      hrScore: hrScores.isEmpty ? null : _round(_mean(hrScores)),
      hrAnswers: hrScores.length,
      communicationScore: communication.isEmpty ? null : _round(_mean(communication)),
      aiScoredAnswers: evals.where((e) => e.source == ContentSource.ai).length,
      calculatedAnswers: evals.where((e) => e.source == ContentSource.computed).length,
      demoAnswers: evals.where((e) => e.source == ContentSource.demo).length,
      performance: _performance(scored),
      scoreDistribution: _distribution([for (final e in evals) e.overallScore]),
      topics: topics,
      strongestTopics: split.strongest,
      weakestTopics: split.weakest,
      activity: _activity(sessions, clock, range),
      activityUnit: (days != null && days <= 30) ? 'day' : 'week',
    );
  }

  /// Loads the question behind each evaluation (through its answer).
  static Future<Map<int, InterviewQuestion>> questionsFor(
    Session session,
    UuidValue userId,
    List<AnswerEvaluation> evals,
  ) async {
    if (evals.isEmpty) return {};
    final answerIds = {for (final e in evals) e.answerId};
    final answers = await InterviewAnswer.db.find(
      session,
      where: (t) => t.authUserId.equals(userId) & t.id.inSet(answerIds),
    );
    final questionIds = {for (final a in answers) a.questionId};
    final questions = await InterviewQuestion.db.find(
      session,
      where: (t) => t.authUserId.equals(userId) & t.id.inSet(questionIds),
    );
    final byId = {for (final q in questions) q.id!: q};
    final questionOfAnswer = {for (final a in answers) a.id!: byId[a.questionId]};
    return {
      for (final e in evals)
        if (questionOfAnswer[e.answerId] != null) e.id!: questionOfAnswer[e.answerId]!,
    };
  }

  /// Strongest and weakest topics, never the same topic twice: with fewer than
  /// two topics there is nothing to compare, and with few topics each side
  /// gets half of them.
  static ({List<TopicStat> strongest, List<TopicStat> weakest}) _split(
      List<TopicStat> ascending) {
    final k = (ascending.length ~/ 2).clamp(0, 3);
    return (
      weakest: ascending.take(k).toList(),
      strongest: ascending.reversed.take(k).toList(),
    );
  }

  static bool _isScored(InterviewSession s) =>
      s.finalScore != null &&
      (s.status == SessionStatus.completed || s.status == SessionStatus.abandoned);

  static List<ProgressPoint> _performance(List<InterviewSession> scored) {
    final chronological = scored.toList()
      ..sort((a, b) => (a.completedAt ?? a.startedAt)
          .compareTo(b.completedAt ?? b.startedAt));
    final latest = chronological.length > _performancePoints
        ? chronological.sublist(chronological.length - _performancePoints)
        : chronological;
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

  static const bucketLabels = ['0-39', '40-59', '60-79', '80-100'];

  static List<ScoreBucket> _distribution(List<double> scores) {
    final counts = [0, 0, 0, 0];
    for (final s in scores) {
      final i = s < 40 ? 0 : (s < 60 ? 1 : (s < 80 ? 2 : 3));
      counts[i]++;
    }
    return [
      for (var i = 0; i < 4; i++) ScoreBucket(label: bucketLabels[i], count: counts[i]),
    ];
  }

  /// Practice activity: one bar per day for 7 and 30 days, per week otherwise
  /// (13 weeks for 90 days, 26 weeks for all time).
  static List<ProgressPoint> _activity(
      List<InterviewSession> sessions, DateTime now, AnalyticsRange range) {
    final days = daysOf(range);
    final today = DateTime.utc(now.year, now.month, now.day);
    if (days != null && days <= 30) {
      return [
        for (var i = days - 1; i >= 0; i--)
          _bucket(sessions,
              start: today.subtract(Duration(days: i)),
              end: today.subtract(Duration(days: i - 1)),
              label: _shortDate(today.subtract(Duration(days: i)))),
      ];
    }
    final weeks = days == null ? 26 : 13;
    final thisWeek = today.subtract(Duration(days: today.weekday - 1));
    return [
      for (var i = weeks - 1; i >= 0; i--)
        _bucket(sessions,
            start: thisWeek.subtract(Duration(days: 7 * i)),
            end: thisWeek.subtract(Duration(days: 7 * (i - 1))),
            label: _shortDate(thisWeek.subtract(Duration(days: 7 * i)))),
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

  static double _mean(List<double> v) => v.reduce((a, b) => a + b) / v.length;
  static double _round(double v) => (v * 10).round() / 10;

  static const _months3 = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  static String _shortDate(DateTime d) {
    final u = d.toUtc();
    return '${_months3[u.month - 1]} ${u.day}';
  }
}
