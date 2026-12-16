import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/api/client.dart';
import 'auth_state.dart';

/// Optional sample data, clearly labelled, so a new account can explore the
/// analytics and history pages.
abstract class DemoRepository {
  Future<bool> isLoaded();
  Future<void> load();
  Future<int> remove();
}

class ServerDemoRepository implements DemoRepository {
  @override
  Future<bool> isLoaded() => client.demo.isLoaded();

  @override
  Future<void> load() => client.demo.loadDemoData();

  @override
  Future<int> remove() => client.demo.removeDemoData();
}

final demoRepositoryProvider =
    Provider<DemoRepository>((ref) => ServerDemoRepository());

final demoLoadedProvider = FutureProvider.autoDispose<bool>((ref) async {
  if (!ref.watch(authProvider)) return false;
  return ref.watch(demoRepositoryProvider).isLoaded();
});
