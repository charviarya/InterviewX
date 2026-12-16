import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/analytics/analytics_service.dart';
import '../services/auth/auth_guard.dart';

/// Performance analytics for the signed-in user only.
class AnalyticsEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<AnalyticsData> getAnalytics(Session session, AnalyticsRange range) =>
      AnalyticsService.build(session, AuthGuard.requireUserId(session), range);
}
