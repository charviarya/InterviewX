import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../common/activity_logger.dart';
import '../common/app_errors.dart';
import '../common/like_pattern.dart';

/// Browsing, bookmarking and (for admins) managing the question bank.
class QuestionBankQueryService {
  static const maxLimit = 50;
  static const maxSearchLength = 100;
  static const maxTextLength = 2000;
  static const maxFieldLength = 8000;

  /// List results leave out the model answer and explanation: they are fetched
  /// one question at a time with [get], when the user asks to see them.
  static QuestionBank _forList(QuestionBank q) =>
      q.copyWith(sampleAnswer: null, explanation: null);

  static Future<QuestionBankPage> search(
    Session session,
    UuidValue userId, {
    String? text,
    QuestionCategory? category,
    Difficulty? difficulty,
    String? subject,
    bool bookmarkedOnly = false,
    int offset = 0,
    int limit = 20,
  }) async {
    final query = text?.trim() ?? '';
    if (query.length > maxSearchLength) {
      throw Errors.validation('The search text is too long.');
    }
    if (offset < 0) throw Errors.validation('The page offset cannot be negative.');
    final pageSize = limit.clamp(1, maxLimit);
    final pattern = query.isEmpty ? null : likePattern(query);
    final subjectFilter = subject?.trim();

    final bookmarkIds = await _bookmarkIds(session, userId);
    if (bookmarkedOnly && bookmarkIds.isEmpty) {
      return QuestionBankPage(
          items: const [], total: 0, subjects: await _subjects(session));
    }

    Expression filter(QuestionBankTable t) {
      Expression e = t.isActive.equals(true);
      if (category != null) e = e & t.category.equals(category);
      if (difficulty != null) e = e & t.difficulty.equals(difficulty);
      if (subjectFilter != null && subjectFilter.isNotEmpty) {
        e = e & t.subject.equals(subjectFilter);
      }
      if (bookmarkedOnly) e = e & t.id.inSet(bookmarkIds);
      if (pattern != null) {
        e = e &
            (t.text.ilike(pattern) | t.subject.ilike(pattern) | t.topic.ilike(pattern));
      }
      return e;
    }

    final total = await QuestionBank.db.count(session, where: filter);
    final rows = await QuestionBank.db.find(
      session,
      where: filter,
      orderByList: (t) => [t.id.asc()],
      limit: pageSize,
      offset: offset,
    );
    return QuestionBankPage(
      items: [
        for (final q in rows)
          QuestionBankItem(question: _forList(q), bookmarked: bookmarkIds.contains(q.id)),
      ],
      total: total,
      subjects: await _subjects(session),
    );
  }

  static Future<Set<int>> _bookmarkIds(Session session, UuidValue userId) async {
    final rows = await BookmarkedQuestion.db
        .find(session, where: (t) => t.authUserId.equals(userId));
    return {for (final b in rows) b.questionId};
  }

  static Future<List<String>> _subjects(Session session) async {
    final rows = await QuestionBank.db
        .find(session, where: (t) => t.isActive.equals(true));
    return ({for (final q in rows) q.subject}.toList()..sort());
  }

  /// One active question with its model answer and explanation.
  static Future<QuestionBankItem> get(
      Session session, UuidValue userId, int questionId) async {
    final q = await QuestionBank.db.findFirstRow(session,
        where: (t) => t.id.equals(questionId) & t.isActive.equals(true));
    if (q == null) throw Errors.notFound('Question');
    final marked = await BookmarkedQuestion.db.count(session,
        where: (t) => t.authUserId.equals(userId) & t.questionId.equals(questionId));
    return QuestionBankItem(question: q, bookmarked: marked > 0);
  }

  /// Adds or removes the caller's bookmark and returns the new state.
  static Future<bool> toggleBookmark(
      Session session, UuidValue userId, int questionId) async {
    final q = await QuestionBank.db.findFirstRow(session,
        where: (t) => t.id.equals(questionId) & t.isActive.equals(true));
    if (q == null) throw Errors.notFound('Question');
    final existing = await BookmarkedQuestion.db.findFirstRow(session,
        where: (t) => t.authUserId.equals(userId) & t.questionId.equals(questionId));
    if (existing != null) {
      await BookmarkedQuestion.db.deleteRow(session, existing);
      return false;
    }
    try {
      await BookmarkedQuestion.db.insertRow(
          session, BookmarkedQuestion(authUserId: userId, questionId: questionId));
    } catch (_) {
      // A concurrent request bookmarked it first: the end state is the same.
    }
    return true;
  }

  // ------------------------------------------------------------------ admin

  static Future<List<QuestionBank>> adminList(Session session,
      {String? text, bool includeInactive = true, int offset = 0, int limit = 50}) {
    final query = text?.trim() ?? '';
    if (query.length > maxSearchLength) {
      throw Errors.validation('The search text is too long.');
    }
    final pattern = query.isEmpty ? null : likePattern(query);
    return QuestionBank.db.find(
      session,
      where: (t) {
        Expression e = includeInactive ? Constant.bool(true) : t.isActive.equals(true);
        if (pattern != null) {
          e = e & (t.text.ilike(pattern) | t.subject.ilike(pattern));
        }
        return e;
      },
      orderByList: (t) => [t.id.desc()],
      limit: limit.clamp(1, 100),
      offset: offset < 0 ? 0 : offset,
    );
  }

  /// Creates (no id) or updates a question after validating every field.
  static Future<QuestionBank> adminSave(
      Session session, UuidValue adminId, QuestionBank input) async {
    final text = input.text.trim();
    final subject = input.subject.trim();
    if (text.length < 10 || text.length > maxTextLength) {
      throw Errors.validation(
          'The question must be between 10 and $maxTextLength characters.');
    }
    if (subject.isEmpty || subject.length > 60) {
      throw Errors.validation('The subject is required (at most 60 characters).');
    }
    String? optional(String? v, String name) {
      final t = v?.trim();
      if (t == null || t.isEmpty) return null;
      if (t.length > maxFieldLength) {
        throw Errors.validation('$name is too long.');
      }
      return t;
    }

    final topic = optional(input.topic, 'The topic');
    final clean = input.copyWith(
      text: text,
      subject: subject,
      topic: topic,
      hint: optional(input.hint, 'The hint'),
      explanation: optional(input.explanation, 'The explanation'),
      sampleAnswer: optional(input.sampleAnswer, 'The model answer'),
      tags: [
        for (final t in input.tags.map((e) => e.trim()).where((e) => e.isNotEmpty).take(10))
          t.length > 40 ? t.substring(0, 40) : t,
      ],
      isDemo: false,
      updatedAt: DateTime.now().toUtc(),
    );

    final QuestionBank saved;
    if (input.id == null) {
      saved = await QuestionBank.db.insertRow(session, clean.copyWith(id: null));
    } else {
      final existing = await QuestionBank.db.findById(session, input.id!);
      if (existing == null) throw Errors.notFound('Question');
      saved = await QuestionBank.db
          .updateRow(session, clean.copyWith(createdAt: existing.createdAt));
    }
    await ActivityLogger.log(session,
        action: input.id == null ? 'question_created' : 'question_updated',
        userId: adminId,
        entityType: 'question',
        entityId: saved.id);
    return saved;
  }

  static Future<void> adminDelete(
      Session session, UuidValue adminId, int questionId) async {
    final q = await QuestionBank.db.findById(session, questionId);
    if (q == null) throw Errors.notFound('Question');
    await QuestionBank.db.deleteRow(session, q);
    await ActivityLogger.log(session,
        action: 'question_deleted',
        userId: adminId,
        entityType: 'question',
        entityId: questionId);
  }
}
