import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../core/api/client.dart';
import 'auth_state.dart';

/// The interview history: search, filter, sort, delete, and the report that an
/// export needs. Pages go through this so tests can replace it.
abstract class HistoryRepository {
  Future<HistoryPage> list(HistoryQuery query);
  Future<void> delete(int interviewId);
  Future<ReportView> report(int interviewId);
}

/// What the history page asks for. Equal queries are equal values, so the
/// provider only refetches when something really changed.
class HistoryQuery {
  final String search;
  final InterviewType? type;
  final SessionStatus? status;
  final Difficulty? difficulty;
  final HistorySort sort;
  final int limit;
  const HistoryQuery({
    this.search = '',
    this.type,
    this.status,
    this.difficulty,
    this.sort = HistorySort.newest,
    this.limit = 20,
  });

  HistoryQuery copyWith({
    String? search,
    InterviewType? Function()? type,
    SessionStatus? Function()? status,
    Difficulty? Function()? difficulty,
    HistorySort? sort,
    int? limit,
  }) =>
      HistoryQuery(
        search: search ?? this.search,
        type: type != null ? type() : this.type,
        status: status != null ? status() : this.status,
        difficulty: difficulty != null ? difficulty() : this.difficulty,
        sort: sort ?? this.sort,
        limit: limit ?? this.limit,
      );

  bool get hasFilters =>
      search.isNotEmpty || type != null || status != null || difficulty != null;

  @override
  bool operator ==(Object other) =>
      other is HistoryQuery &&
      other.search == search &&
      other.type == type &&
      other.status == status &&
      other.difficulty == difficulty &&
      other.sort == sort &&
      other.limit == limit;

  @override
  int get hashCode => Object.hash(search, type, status, difficulty, sort, limit);
}

class ServerHistoryRepository implements HistoryRepository {
  @override
  Future<HistoryPage> list(HistoryQuery q) => client.history.listInterviews(
        search: q.search.isEmpty ? null : q.search,
        type: q.type,
        status: q.status,
        difficulty: q.difficulty,
        sort: q.sort,
        offset: 0,
        limit: q.limit,
      );

  @override
  Future<void> delete(int interviewId) => client.history.deleteInterview(interviewId);

  @override
  Future<ReportView> report(int interviewId) => client.report.getReport(interviewId);
}

final historyRepositoryProvider =
    Provider<HistoryRepository>((ref) => ServerHistoryRepository());

final historyQueryProvider =
    NotifierProvider<HistoryQueryNotifier, HistoryQuery>(HistoryQueryNotifier.new);

class HistoryQueryNotifier extends Notifier<HistoryQuery> {
  @override
  HistoryQuery build() => const HistoryQuery();
  void set(HistoryQuery q) => state = q;
}

final historyProvider = FutureProvider.autoDispose<HistoryPage?>((ref) async {
  if (!ref.watch(authProvider)) return null;
  final query = ref.watch(historyQueryProvider);
  return ref.watch(historyRepositoryProvider).list(query);
});
