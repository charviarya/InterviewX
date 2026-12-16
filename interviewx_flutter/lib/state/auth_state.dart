import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../core/api/client.dart';

/// Whether a user is currently signed in. Mirrors Serverpod's session manager,
/// so sign-in, sign-out and token expiry all update the UI automatically.
class AuthNotifier extends Notifier<bool> {
  @override
  bool build() {
    final listenable = client.auth.authInfoListenable;
    void onChanged() => state = client.auth.isAuthenticated;
    listenable.addListener(onChanged);
    ref.onDispose(() => listenable.removeListener(onChanged));
    return client.auth.isAuthenticated;
  }

  Future<void> signOut() => client.auth.signOutDevice();
  Future<void> signOutEverywhere() => client.auth.signOutAllDevices();
}

final authProvider = NotifierProvider<AuthNotifier, bool>(AuthNotifier.new);
