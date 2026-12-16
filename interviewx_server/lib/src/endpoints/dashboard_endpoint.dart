import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/analytics/dashboard_service.dart';
import '../services/auth/auth_guard.dart';

/// Read-only statistics for the signed-in user's dashboard.
class DashboardEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<DashboardData> getDashboard(Session session) {
    return DashboardService.build(session, AuthGuard.requireUserId(session));
  }
}
