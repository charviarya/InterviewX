import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../core/api/client.dart';
import 'auth_state.dart';

/// Whether the server has an AI provider set up. Never contains keys.
final aiStatusProvider = FutureProvider.autoDispose<AiStatus>((ref) async {
  if (!ref.watch(authProvider)) {
    return AiStatus(configured: false, message: 'Sign in to use AI features.');
  }
  return client.ai.getStatus();
});

/// True only when the server said AI is available. While loading or after an
/// error this is false, so the app never offers AI it cannot confirm.
bool aiAvailable(AsyncValue<AiStatus> status) =>
    status.asData?.value.configured ?? false;
