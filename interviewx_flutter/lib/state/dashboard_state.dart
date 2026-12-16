import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../core/api/client.dart';
import 'auth_state.dart';

/// Dashboard statistics for the signed-in user, computed on the server.
final dashboardProvider = FutureProvider.autoDispose<DashboardData?>((ref) async {
  if (!ref.watch(authProvider)) return null;
  return client.dashboard.getDashboard();
});
