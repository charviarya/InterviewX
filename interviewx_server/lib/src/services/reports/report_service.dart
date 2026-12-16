import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../ai/ai_service.dart';
import '../ai/evaluation_prompts.dart';
import '../ai/llm_client.dart';
import '../common/activity_logger.dart';
import '../common/app_errors.dart';
import '../coach/coach_service.dart';
import '../notifications/notification_service.dart';
import 'evaluation_service.dart';
import 'report_builder.dart';

/// Builds the report for a finished interview from its stored evaluations.
class ReportService {
  // ------------------------------------------------------------------ read

  static Future<ReportView> view(
      Session session, UuidValue userId, int interviewId) async {
    final interview =
        await EvaluationService.loadFinished(session, userId, interviewId);

    final questions = await InterviewQuestion.db.find(
      session,
      where: (t) => t.interviewId.equals(interviewId) & t.authUserId.equals(userId),
      orderByList: (t) => [t.orderIndex.asc()],
    );
    final answers = await InterviewAnswer.db.find(
      session,
      where: (t) => t.interviewId.equals(interviewId) & t.authUserId.equals(userId),
    );
    final evals = await AnswerEvaluation.db.find(
      session,
      where: (t) => t.interviewId.equals(interviewId) & t.authUserId.equals(userId),
    );
    final report = await InterviewReport.db.findFirstRow(
      session,
      where: (t) => t.interviewId.equals(interviewId) & t.authUserId.equals(userId),
    );

    final bankIds = {
      for (final q in questions)
        if (q.bankQuestionId != null) q.bankQuestionId!
    };
    final bank = bankIds.isEmpty
        ? <int, QuestionBank>{}
        : {
            for (final b in await QuestionBank.db
                .find(session, where: (t) => t.id.inSet(bankIds)))
              b.id!: b
          };

    final answerByQuestion = {for (final a in answers) a.questionId: a};
    final evalByAnswer = {for (final e in evals) e.answerId: e};

    final items = [
      for (final q in questions)
        ReportItem(
          question: q,
          answer: answerByQuestion[q.id],
          evaluation: answerByQuestion[q.id] == null
              ? null
              : evalByAnswer[answerByQuestion[q.id]!.id],
          referenceAnswer: bank[q.bankQuestionId]?.sampleAnswer,
          explanation: bank[q.bankQuestionId]?.explanation,
        ),
    ];

    return ReportView(
      session: interview,
      items: items,
      report: report,
      dimensionAverages: ReportBuilder.dimensionAverages(evals),
      pendingAnswerIds: [
        for (final a in answers)
          if (!a.skipped && !evalByAnswer.containsKey(a.id)) a.id!
      ],
      aiAvailable: await AiService.availableFor(session, userId),
    );
  }

  // -------------------------------------------------------------- generate

  /// Creates the report from the evaluated answers, or returns the one that
  /// already exists. Answers that could not be evaluated are left out and the
  /// report says how many were scored.
  static Future<InterviewReport> generate(
      Session session, UuidValue userId, int interviewId) async {
    final interview =
        await EvaluationService.loadFinished(session, userId, interviewId);

    final existing = await _report(session, userId, interviewId);
    if (existing != null) return existing;

    final questions = await InterviewQuestion.db.find(
      session,
      where: (t) => t.interviewId.equals(interviewId) & t.authUserId.equals(userId),
      orderByList: (t) => [t.orderIndex.asc()],
    );
    final answers = await InterviewAnswer.db.find(
      session,
      where: (t) => t.interviewId.equals(interviewId) & t.authUserId.equals(userId),
    );
    final evals = await AnswerEvaluation.db.find(
      session,
      where: (t) => t.interviewId.equals(interviewId) & t.authUserId.equals(userId),
    );

    final scored = <ScoredAnswer>[
      for (final q in questions)
        ..._scoredFor(q, answers, evals),
    ];
    if (scored.isEmpty) {
      throw Errors.validation(
          'There are no evaluated answers yet, so a report cannot be built.');
    }

    final stats = ReportBuilder.stats(scored);
    final answeredCount = answers.where((a) => !a.skipped).length;
    final evaluations = scored.map((s) => s.evaluation).toList();

    var narrative = ReportBuilder.computedNarrative(stats, evaluations,
        answered: answeredCount, total: questions.length);
    var source = ContentSource.computed;
    String? model;

    if (await AiService.availableFor(session, userId)) {
      try {
        final response = await AiService.run(
          session,
          userId,
          AiTask.report,
          LlmRequest(
            system: EvaluationPrompts.reportSystem(),
            user: EvaluationPrompts.reportUser(
              interview: interview,
              answered: answeredCount,
              total: questions.length,
              overall: stats.overall,
              dimensions: stats.dimensions,
              topics: stats.topics,
              perQuestion: ReportBuilder.perQuestionLines(scored),
            ),
            maxTokens: 900,
            temperature: 0.4,
            timeout: const Duration(seconds: 45),
            maxAttempts: 1,
          ),
        );
        try {
          narrative = ReportBuilder.parseNarrative(response.text);
          source = ContentSource.ai;
          model = AiService.resolve(session)?.client.model;
        } on LlmException {
          await AiService.recordUnusableReply(session, userId, AiTask.report);
        }
      } on AppException {
        // Keep the computed summary: the scores themselves are unaffected.
      }
    }

    // Be upfront when some answers could not be scored: the averages only
    // cover the scored ones.
    final unscored = answeredCount - scored.length;
    if (unscored > 0) {
      narrative = Narrative(
        '${narrative.summary} Only ${scored.length} of $answeredCount answered '
        'questions could be scored, so these figures cover those.',
        narrative.strengths,
        narrative.weaknesses,
        narrative.recommendations,
      );
    }

    try {
      return await session.db.transaction((tx) async {
        final saved = await InterviewReport.db.insertRow(
          session,
          InterviewReport(
            authUserId: userId,
            interviewId: interviewId,
            overallScore: stats.overall,
            technicalScore: stats.technical,
            hrScore: stats.hr,
            communicationScore: stats.communication,
            topicScores: stats.topics,
            summary: narrative.summary,
            strengths: narrative.strengths,
            weaknesses: narrative.weaknesses,
            recommendations: narrative.recommendations,
            source: source,
            model: model,
          ),
          transaction: tx,
        );
        await InterviewSession.db.updateRow(
          session,
          interview.copyWith(finalScore: stats.overall),
          transaction: tx,
        );
        return saved;
      }).then((saved) async {
        await ActivityLogger.log(session,
            action: 'report_generated',
            userId: userId,
            entityType: 'interview',
            entityId: interviewId);
        await NotificationService.reportReady(
            session, userId, interview, stats.overall);
        await CoachService.refreshQuietly(session, userId);
        return saved;
      });
    } catch (e) {
      // A concurrent request may have created the report first.
      final raced = await _report(session, userId, interviewId);
      if (raced != null) return raced;
      rethrow;
    }
  }

  static Iterable<ScoredAnswer> _scoredFor(InterviewQuestion q,
      List<InterviewAnswer> answers, List<AnswerEvaluation> evals) sync* {
    final answer = answers.where((a) => a.questionId == q.id).firstOrNull;
    if (answer == null || answer.skipped) return;
    final eval = evals.where((e) => e.answerId == answer.id).firstOrNull;
    if (eval != null) yield ScoredAnswer(q, eval);
  }

  static Future<InterviewReport?> _report(
          Session session, UuidValue userId, int interviewId) =>
      InterviewReport.db.findFirstRow(
        session,
        where: (t) => t.interviewId.equals(interviewId) & t.authUserId.equals(userId),
      );
}
