import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../common/app_errors.dart';
import 'ai_service.dart';
import 'json_utils.dart';
import 'llm_client.dart';
import 'prompts.dart';

/// One question written by the model, already checked and cleaned.
class GeneratedQuestion {
  final String text;
  final QuestionCategory category;
  final String? topic;
  final String? hint;
  const GeneratedQuestion(
      {required this.text, required this.category, this.topic, this.hint});
}

/// Asks the model for a set of interview questions and validates the answer.
class AiQuestionGenerator {
  static const minTextLength = 12;
  static const maxTextLength = 300;

  /// Writes up to [count] questions. Throws [AppException] when the model is
  /// unavailable, rate limited, or returns nothing usable, so the caller can
  /// fall back to the question bank.
  static Future<List<GeneratedQuestion>> generate(
    Session session,
    UuidValue userId,
    InterviewConfig config, {
    required int count,
    List<String> avoid = const [],
    String? resumeContext,
  }) async {
    final response = await AiService.run(
      session,
      userId,
      AiTask.questionGeneration,
      LlmRequest(
        system: Prompts.questionSystem(),
        user: Prompts.questionUser(
            config: config,
            count: count,
            avoid: avoid,
            resumeContext: resumeContext),
        maxTokens: (count * 140 + 200).clamp(400, 4000),
        temperature: 0.8,
      ),
    );
    try {
      return parse(response.text, config.interviewType, count);
    } on LlmException {
      await AiService.recordUnusableReply(
          session, userId, AiTask.questionGeneration);
      throw Errors.aiFailure('The AI reply could not be used.');
    }
  }

  /// Turns a model reply into validated questions. Public for testing.
  static List<GeneratedQuestion> parse(
      String reply, InterviewType type, int count) {
    final json = extractJsonObject(reply);
    final raw = json['questions'];
    if (raw is! List) {
      throw const LlmException('badResponse', 'No questions in the AI reply.');
    }

    final allowed = _allowedCategories(type);
    final seen = <String>{};
    final out = <GeneratedQuestion>[];
    for (final item in raw) {
      if (out.length >= count) break;
      if (item is! Map) continue;
      final text = cleanModelText(item['text'], maxLength: maxTextLength);
      if (text.length < minTextLength) continue;
      if (!seen.add(text.toLowerCase())) continue;

      final parsed = _category(item['category']);
      final category = parsed != null && allowed.contains(parsed)
          ? parsed
          : (type == InterviewType.mixed
              ? QuestionCategory.technical
              : allowed.first);
      final topic = cleanModelText(item['topic'], maxLength: 60);
      final hint = cleanModelText(item['hint'], maxLength: 200);
      out.add(GeneratedQuestion(
        text: text,
        category: category,
        topic: topic.isEmpty ? null : topic,
        hint: hint.isEmpty ? null : hint,
      ));
    }
    if (out.isEmpty) {
      throw const LlmException(
          'badResponse', 'The AI reply had no usable questions.');
    }
    // Mixed interviews run people questions first, then technical, then coding.
    if (type == InterviewType.mixed) {
      int rank(QuestionCategory c) => switch (c) {
            QuestionCategory.hr || QuestionCategory.behavioral => 0,
            QuestionCategory.technical => 1,
            _ => 2,
          };
      final indexed = out.asMap().entries.toList()
        ..sort((a, b) {
          final r = rank(a.value.category).compareTo(rank(b.value.category));
          return r != 0 ? r : a.key.compareTo(b.key);
        });
      return [for (final e in indexed) e.value];
    }
    return out;
  }

  static List<QuestionCategory> _allowedCategories(InterviewType t) =>
      switch (t) {
        InterviewType.hr => [QuestionCategory.hr],
        InterviewType.behavioral => [QuestionCategory.behavioral],
        InterviewType.technical => [QuestionCategory.technical],
        InterviewType.coding => [QuestionCategory.coding],
        InterviewType.mixed => [
            QuestionCategory.hr,
            QuestionCategory.behavioral,
            QuestionCategory.technical,
            QuestionCategory.coding,
          ],
      };

  static QuestionCategory? _category(Object? v) {
    if (v is! String) return null;
    final name = v.trim().toLowerCase();
    for (final c in QuestionCategory.values) {
      if (c.name.toLowerCase() == name) return c;
    }
    return null;
  }
}
