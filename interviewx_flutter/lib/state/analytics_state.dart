import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../core/api/client.dart';
import 'auth_state.dart';

/// Reads the performance analytics the server computes from the user's own
/// stored interviews and scores. Pages go through this so tests can replace it.
abstract class AnalyticsRepository {
  Future<AnalyticsData> analytics(AnalyticsRange range);
}

class ServerAnalyticsRepository implements AnalyticsRepository {
  @override
  Future<AnalyticsData> analytics(AnalyticsRange range) =>
      client.analytics.getAnalytics(range);
}

final analyticsRepositoryProvider =
    Provider<AnalyticsRepository>((ref) => ServerAnalyticsRepository());

final analyticsRangeProvider =
    NotifierProvider<AnalyticsRangeNotifier, AnalyticsRange>(AnalyticsRangeNotifier.new);

class AnalyticsRangeNotifier extends Notifier<AnalyticsRange> {
  @override
  AnalyticsRange build() => AnalyticsRange.days30;
  void select(AnalyticsRange range) => state = range;
}

final analyticsProvider = FutureProvider.autoDispose<AnalyticsData?>((ref) async {
  if (!ref.watch(authProvider)) return null;
  final range = ref.watch(analyticsRangeProvider);
  return ref.watch(analyticsRepositoryProvider).analytics(range);
});
