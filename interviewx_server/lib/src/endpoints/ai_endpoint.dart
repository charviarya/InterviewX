import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/ai/ai_service.dart';
import '../services/auth/auth_guard.dart';

/// Tells the app whether AI features are available so it can show the right
/// controls and a clear setup message instead of pretending.
class AiEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<AiStatus> getStatus(Session session) async =>
      AiService.status(session, AuthGuard.requireUserId(session));
}
