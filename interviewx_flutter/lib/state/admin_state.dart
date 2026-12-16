import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../core/api/client.dart';
import 'auth_state.dart';

/// Administrator calls. The server checks the admin role on every one of them;
/// the app only hides the screen from people who are not admins.
abstract class AdminRepository {
  Future<AdminOverview> overview();
  Future<AdminUserPage> users({String? search, required int limit});
  Future<AdminUserRow> setRole(UuidValue userId, UserRole role);
  Future<AdminReportPage> reports({required int limit});
  Future<void> deleteReport(int interviewId);
  Future<List<QuestionBank>> questions({String? text});
  Future<QuestionBank> saveQuestion(QuestionBank question);
  Future<void> deleteQuestion(int id);
}

class ServerAdminRepository implements AdminRepository {
  @override
  Future<AdminOverview> overview() => client.admin.getOverview();

  @override
  Future<AdminUserPage> users({String? search, required int limit}) =>
      client.admin.listUsers(search: search, offset: 0, limit: limit);

  @override
  Future<AdminUserRow> setRole(UuidValue userId, UserRole role) =>
      client.admin.setUserRole(userId, role);

  @override
  Future<AdminReportPage> reports({required int limit}) =>
      client.admin.listReports(offset: 0, limit: limit);

  @override
  Future<void> deleteReport(int interviewId) => client.admin.deleteReport(interviewId);

  @override
  Future<List<QuestionBank>> questions({String? text}) =>
      client.questionBank.adminListQuestions(text: text, includeInactive: true, offset: 0, limit: 100);

  @override
  Future<QuestionBank> saveQuestion(QuestionBank question) =>
      client.questionBank.adminSaveQuestion(question);

  @override
  Future<void> deleteQuestion(int id) => client.questionBank.adminDeleteQuestion(id);
}

final adminRepositoryProvider =
    Provider<AdminRepository>((ref) => ServerAdminRepository());

final adminOverviewProvider = FutureProvider.autoDispose<AdminOverview?>((ref) async {
  if (!ref.watch(authProvider)) return null;
  return ref.watch(adminRepositoryProvider).overview();
});
