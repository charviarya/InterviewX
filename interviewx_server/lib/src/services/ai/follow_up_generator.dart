import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../common/app_errors.dart';
import 'ai_service.dart';
import 'json_utils.dart';
import 'llm_client.dart';
import 'prompts.dart';

class GeneratedFollowUp {
  final String text;
  final String? topic;
  const GeneratedFollowUp(this.text, {this.topic});
}

/// Decides whether the candidate's last answer deserves one follow-up and, if
/// so, writes it. The follow-up must build on what was actually said.
class AiFollowUpGenerator {
  static const minTextLength = 10;
  static const maxTextLength = 250;
  static const maxAnswerCharsSent = 3000;

  /// Returns null when the model decides no follow-up is needed. Throws
  /// [AppException] when the model is unavailable or its reply is unusable.
  static Future<GeneratedFollowUp?> generate(
    Session session,
    UuidValue userId, {
    required InterviewSession interview,
    required InterviewQuestion question,
    required String answer,
  }) async {
    final sent = answer.length > maxAnswerCharsSent
        ? answer.substring(0, maxAnswerCharsSent)
        : answer;
    final response = await AiService.run(
      session,
      userId,
      AiTask.followUp,
      LlmRequest(
        system: Prompts.followUpSystem(),
        user: Prompts.followUpUser(
            interview: interview, question: question, answer: sent),
        maxTokens: 220,
        temperature: 0.6,
        // The candidate is waiting, so do not wait long or retry.
        timeout: const Duration(seconds: 15),
        maxAttempts: 1,
      ),
    );
    try {
      return parse(response.text, question.text);
    } on LlmException {
      await AiService.recordUnusableReply(session, userId, AiTask.followUp);
      throw Errors.aiFailure('The AI reply could not be used.');
    }
  }

  /// Public for testing.
  static GeneratedFollowUp? parse(String reply, String parentQuestion) {
    final json = extractJsonObject(reply);
    final ask = json['ask'];
    if (ask is! bool) {
      throw const LlmException('badResponse', 'Missing decision in the AI reply.');
    }
    if (!ask) return null;

    final text = cleanModelText(json['question'], maxLength: maxTextLength);
    if (text.length < minTextLength) {
      throw const LlmException('badResponse', 'The follow-up was empty.');
    }
    // A follow-up that just repeats the original question is not a follow-up.
    if (text.toLowerCase() == parentQuestion.trim().toLowerCase()) return null;

    final topic = cleanModelText(json['topic'], maxLength: 60);
    return GeneratedFollowUp(text, topic: topic.isEmpty ? null : topic);
  }
}
