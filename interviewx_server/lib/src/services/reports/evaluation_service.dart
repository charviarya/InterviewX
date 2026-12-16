import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../ai/ai_service.dart';
import '../ai/evaluation_prompts.dart';
import '../ai/llm_client.dart';
import '../common/app_errors.dart';
import 'evaluation_parser.dart';

/// Scores one answer against the rubric.
///
/// Scores always come from a configured AI provider. Without one nothing is
/// scored and nothing is invented.
class EvaluationService {
  static const maxAnswerCharsSent = 6000;

  /// Loads an interview the user owns and checks it has ended. Shared with the
  /// report service.
  static Future<InterviewSession> loadFinished(
      Session session, UuidValue userId, int interviewId) async {
    final interview = await InterviewSession.db.findFirstRow(
      session,
      where: (t) => t.id.equals(interviewId) & t.authUserId.equals(userId),
    );
    if (interview == null) throw Errors.notFound('Interview');
    if (interview.status != SessionStatus.completed &&
        interview.status != SessionStatus.abandoned) {
      throw Errors.conflict(
          'Finish the interview before it can be evaluated or reported.');
    }
    return interview;
  }

  static Future<AnswerEvaluation?> existing(
          Session session, UuidValue userId, int answerId) =>
      AnswerEvaluation.db.findFirstRow(
        session,
        where: (t) => t.answerId.equals(answerId) & t.authUserId.equals(userId),
      );

  /// Evaluates the answer, or returns the stored evaluation if there already is
  /// one, so asking twice never costs a second model call.
  static Future<AnswerEvaluation> evaluate(
    Session session,
    UuidValue userId, {
    required int interviewId,
    required int answerId,
  }) async {
    final interview = await loadFinished(session, userId, interviewId);

    final answer = await InterviewAnswer.db.findFirstRow(
      session,
      where: (t) =>
          t.id.equals(answerId) &
          t.interviewId.equals(interviewId) &
          t.authUserId.equals(userId),
    );
    if (answer == null) throw Errors.notFound('Answer');
    if (answer.skipped) {
      throw Errors.validation('Skipped questions are not evaluated.');
    }

    final stored = await existing(session, userId, answerId);
    if (stored != null) return stored;

    if (!AiService.isConfigured(session)) throw Errors.aiNotConfigured();
    if (!await AiService.userAllows(session, userId)) throw Errors.aiDisabledByUser();

    final question = await InterviewQuestion.db.findFirstRow(
      session,
      where: (t) =>
          t.id.equals(answer.questionId) & t.authUserId.equals(userId),
    );
    if (question == null) throw Errors.notFound('Question');

    String? reference;
    if (question.bankQuestionId != null) {
      reference =
          (await QuestionBank.db.findById(session, question.bankQuestionId!))
              ?.sampleAnswer;
    }

    final text = answer.text.length > maxAnswerCharsSent
        ? answer.text.substring(0, maxAnswerCharsSent)
        : answer.text;
    final response = await AiService.run(
      session,
      userId,
      AiTask.evaluation,
      LlmRequest(
        system: EvaluationPrompts.evaluationSystem(),
        user: EvaluationPrompts.evaluationUser(
          interview: interview,
          question: question,
          answer: text,
          referencePoints: reference,
        ),
        maxTokens: 1500,
        // Low temperature so the same answer gets a similar score each time.
        temperature: 0.2,
        timeout: const Duration(seconds: 60),
      ),
    );

    final ParsedEvaluation parsed;
    try {
      parsed = EvaluationParser.parse(response.text,
          category: question.category, answer: answer.text);
    } on LlmException {
      await AiService.recordUnusableReply(session, userId, AiTask.evaluation);
      throw Errors.aiFailure('The AI reply could not be used. Please try again.');
    }

    final star = parsed.star;
    try {
      return await AnswerEvaluation.db.insertRow(
        session,
        AnswerEvaluation(
          authUserId: userId,
          interviewId: interviewId,
          answerId: answerId,
          relevance: parsed.relevance,
          technicalAccuracy: parsed.technicalAccuracy,
          completeness: parsed.completeness,
          clarity: parsed.clarity,
          communication: parsed.communication,
          problemSolving: parsed.problemSolving,
          overallScore: parsed.overall,
          scoreRationale: parsed.basis,
          feedback: parsed.feedback,
          positives: parsed.positives,
          missingConcepts: parsed.missingConcepts,
          mistakes: parsed.mistakes,
          suggestions: parsed.suggestions,
          improvedAnswer: parsed.improvedAnswer,
          studyTopics: parsed.studyTopics,
          starSituation: star?.situation,
          starTask: star?.task,
          starAction: star?.action,
          starResult: star?.result,
          starFeedback: star?.feedback,
          source: ContentSource.ai,
          model: AiService.resolve(session)?.client.model,
          promptTokens: response.promptTokens,
          completionTokens: response.completionTokens,
        ),
      );
    } catch (e) {
      // A concurrent request may have stored the same evaluation first.
      final raced = await existing(session, userId, answerId);
      if (raced != null) return raced;
      rethrow;
    }
  }
}
