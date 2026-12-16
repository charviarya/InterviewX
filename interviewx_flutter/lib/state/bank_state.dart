import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../core/api/client.dart';
import 'auth_state.dart';

/// Browsing and bookmarking the question bank. Pages go through this so tests
/// can replace it.
abstract class BankRepository {
  Future<QuestionBankPage> search(BankQuery query);
  Future<QuestionBankItem> question(int id);
  Future<bool> toggleBookmark(int id);
}

class BankQuery {
  final String text;
  final QuestionCategory? category;
  final Difficulty? difficulty;
  final String? subject;
  final bool bookmarkedOnly;
  final int limit;
  const BankQuery({
    this.text = '',
    this.category,
    this.difficulty,
    this.subject,
    this.bookmarkedOnly = false,
    this.limit = 20,
  });

  BankQuery copyWith({
    String? text,
    QuestionCategory? Function()? category,
    Difficulty? Function()? difficulty,
    String? Function()? subject,
    bool? bookmarkedOnly,
    int? limit,
  }) =>
      BankQuery(
        text: text ?? this.text,
        category: category != null ? category() : this.category,
        difficulty: difficulty != null ? difficulty() : this.difficulty,
        subject: subject != null ? subject() : this.subject,
        bookmarkedOnly: bookmarkedOnly ?? this.bookmarkedOnly,
        limit: limit ?? this.limit,
      );

  bool get hasFilters =>
      text.isNotEmpty ||
      category != null ||
      difficulty != null ||
      subject != null ||
      bookmarkedOnly;

  @override
  bool operator ==(Object other) =>
      other is BankQuery &&
      other.text == text &&
      other.category == category &&
      other.difficulty == difficulty &&
      other.subject == subject &&
      other.bookmarkedOnly == bookmarkedOnly &&
      other.limit == limit;

  @override
  int get hashCode =>
      Object.hash(text, category, difficulty, subject, bookmarkedOnly, limit);
}

class ServerBankRepository implements BankRepository {
  @override
  Future<QuestionBankPage> search(BankQuery q) => client.questionBank.searchQuestions(
        text: q.text.isEmpty ? null : q.text,
        category: q.category,
        difficulty: q.difficulty,
        subject: q.subject,
        bookmarkedOnly: q.bookmarkedOnly,
        offset: 0,
        limit: q.limit,
      );

  @override
  Future<QuestionBankItem> question(int id) => client.questionBank.getQuestion(id);

  @override
  Future<bool> toggleBookmark(int id) => client.questionBank.toggleBookmark(id);
}

final bankRepositoryProvider =
    Provider<BankRepository>((ref) => ServerBankRepository());

final bankQueryProvider =
    NotifierProvider<BankQueryNotifier, BankQuery>(BankQueryNotifier.new);

class BankQueryNotifier extends Notifier<BankQuery> {
  @override
  BankQuery build() => const BankQuery();
  void set(BankQuery q) => state = q;
}

final bankProvider = FutureProvider.autoDispose<QuestionBankPage?>((ref) async {
  if (!ref.watch(authProvider)) return null;
  return ref.watch(bankRepositoryProvider).search(ref.watch(bankQueryProvider));
});

/// One question with its model answer and explanation, fetched on demand.
final bankQuestionProvider =
    FutureProvider.autoDispose.family<QuestionBankItem, int>((ref, id) {
  return ref.watch(bankRepositoryProvider).question(id);
});
