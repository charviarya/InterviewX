import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth/auth_guard.dart';
import '../services/bank/question_bank_query_service.dart';

/// The question bank: browse, bookmark and read model answers. The management
/// methods re-check the admin role in the database on every call.
class QuestionBankEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<QuestionBankPage> searchQuestions(
    Session session, {
    String? text,
    QuestionCategory? category,
    Difficulty? difficulty,
    String? subject,
    bool? bookmarkedOnly,
    int? offset,
    int? limit,
  }) =>
      QuestionBankQueryService.search(session, AuthGuard.requireUserId(session),
          text: text,
          category: category,
          difficulty: difficulty,
          subject: subject,
          bookmarkedOnly: bookmarkedOnly ?? false,
          offset: offset ?? 0,
          limit: limit ?? 20);

  Future<QuestionBankItem> getQuestion(Session session, int questionId) =>
      QuestionBankQueryService.get(
          session, AuthGuard.requireUserId(session), questionId);

  /// Returns true when the question is now bookmarked.
  Future<bool> toggleBookmark(Session session, int questionId) =>
      QuestionBankQueryService.toggleBookmark(
          session, AuthGuard.requireUserId(session), questionId);

  // -------------------------------------------------------------- admin only

  Future<List<QuestionBank>> adminListQuestions(Session session,
      {String? text, bool? includeInactive, int? offset, int? limit}) async {
    await AuthGuard.requireAdmin(session);
    return QuestionBankQueryService.adminList(session,
        text: text,
        includeInactive: includeInactive ?? true,
        offset: offset ?? 0,
        limit: limit ?? 50);
  }

  Future<QuestionBank> adminSaveQuestion(Session session, QuestionBank question) async {
    final admin = await AuthGuard.requireAdmin(session);
    return QuestionBankQueryService.adminSave(session, admin.authUserId, question);
  }

  Future<void> adminDeleteQuestion(Session session, int questionId) async {
    final admin = await AuthGuard.requireAdmin(session);
    return QuestionBankQueryService.adminDelete(session, admin.authUserId, questionId);
  }
}
