import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth/auth_guard.dart';
import '../services/history/history_service.dart';

/// The signed-in user's interview history. The user id always comes from the
/// session; someone else's interview behaves like a missing one.
class HistoryEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<HistoryPage> listInterviews(
    Session session, {
    String? search,
    InterviewType? type,
    SessionStatus? status,
    Difficulty? difficulty,
    HistorySort? sort,
    int? offset,
    int? limit,
  }) =>
      HistoryService.list(session, AuthGuard.requireUserId(session),
          search: search,
          type: type,
          status: status,
          difficulty: difficulty,
          sort: sort ?? HistorySort.newest,
          offset: offset ?? 0,
          limit: limit ?? 20);

  Future<void> deleteInterview(Session session, int interviewId) =>
      HistoryService.delete(session, AuthGuard.requireUserId(session), interviewId);
}
