import 'package:serverpod/serverpod.dart';

import '../services/auth/auth_guard.dart';
import '../services/demo/demo_service.dart';

/// Optional, clearly labelled sample data for the signed-in user.
class DemoEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<bool> isLoaded(Session session) =>
      DemoService.isLoaded(session, AuthGuard.requireUserId(session));

  Future<void> loadDemoData(Session session) =>
      DemoService.load(session, AuthGuard.requireUserId(session));

  /// Returns how many demo interviews were removed.
  Future<int> removeDemoData(Session session) =>
      DemoService.remove(session, AuthGuard.requireUserId(session));
}
