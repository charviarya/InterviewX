import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../common/app_errors.dart';
import 'ai_config.dart';
import 'llm_client.dart';
import 'openai_compatible_client.dart';

/// The single place the backend talks to a language model.
///
/// Every call goes through [run], which checks that a provider is configured,
/// enforces the per-user hourly limit, and records a usage row (task, model,
/// token counts, latency, outcome) without ever storing prompts or replies.
class AiService {
  AiService._();

  /// Tests replace the provider with a fake. Production code never sets this.
  static LlmClient? testClient;
  static int? testRatePerHour;

  static OpenAiCompatibleClient? _cached;
  static String? _cachedKey;

  /// The configured client and limits, or null when no provider is set up.
  static ({LlmClient client, int ratePerHour})? resolve(Session session) {
    final fake = testClient;
    if (fake != null) return (client: fake, ratePerHour: testRatePerHour ?? 60);

    final AiConfig config;
    try {
      config = AiConfig.fromServer(session);
    } on ArgumentError catch (e) {
      session.log('AI configuration is invalid: ${e.message}',
          level: LogLevel.error);
      return null;
    }
    if (!config.isConfigured) return null;

    final key = '${config.apiKey.hashCode}|${config.baseUrl}|${config.model}|'
        '${config.timeout.inSeconds}|${config.jsonMode}';
    if (_cached == null || _cachedKey != key) {
      _cached = OpenAiCompatibleClient(config);
      _cachedKey = key;
    }
    return (client: _cached!, ratePerHour: config.ratePerHour);
  }

  static bool isConfigured(Session session) => resolve(session) != null;

  /// Whether the user allows their data to be sent to an AI provider. A user
  /// with no settings row yet has the default, which is allowed.
  static Future<bool> userAllows(Session session, UuidValue userId) async {
    final settings = await UserSettings.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    return settings?.allowAiProcessing ?? true;
  }

  /// True when a provider is set up and this user has not turned AI off.
  static Future<bool> availableFor(Session session, UuidValue userId) async =>
      isConfigured(session) && await userAllows(session, userId);

  static Future<AiStatus> status(Session session, UuidValue userId) async {
    final r = resolve(session);
    if (r != null && !await userAllows(session, userId)) {
      return AiStatus(
        configured: false,
        message: 'You turned off AI processing in Settings. Interviews use the '
            'built-in question bank, and nothing you write is sent to an AI provider.',
      );
    }
    if (r == null) {
      return AiStatus(
        configured: false,
        message: 'AI is not set up on this server. Interviews use the built-in '
            'question bank, and nothing is scored by AI.',
      );
    }
    return AiStatus(
      configured: true,
      providerHost: r.client.providerLabel,
      model: r.client.model,
      message: 'AI is available.',
    );
  }

  /// Calls the model for [task] on behalf of [userId].
  ///
  /// Throws [AppException] (`aiNotConfigured`, `aiDisabled`, `rateLimited`, `aiFailure`) so
  /// callers can fall back instead of failing the whole request.
  static Future<LlmResponse> run(
    Session session,
    UuidValue userId,
    AiTask task,
    LlmRequest request,
  ) async {
    final resolved = resolve(session);
    if (resolved == null) throw Errors.aiNotConfigured();
    if (!await userAllows(session, userId)) throw Errors.aiDisabledByUser();

    final since = DateTime.now().toUtc().subtract(const Duration(hours: 1));
    final recent = await AiUsageLog.db.count(
      session,
      where: (t) => t.authUserId.equals(userId) & (t.createdAt > since),
    );
    if (recent >= resolved.ratePerHour) {
      throw Errors.rateLimited(
          'You have reached the hourly limit for AI requests. Please try again later.');
    }

    final watch = Stopwatch()..start();
    try {
      final response = await resolved.client.complete(request);
      await _record(session, userId, task, resolved.client.model, watch,
          success: true, response: response);
      return response;
    } on LlmException catch (e) {
      await _record(session, userId, task, resolved.client.model, watch,
          success: false, errorCode: e.code);
      throw Errors.aiFailure(e.message);
    }
  }

  /// Records that a reply was unusable (for example malformed JSON). The call
  /// itself was already logged as a success, so this adds a failure marker.
  static Future<void> recordUnusableReply(
      Session session, UuidValue userId, AiTask task) async {
    final resolved = resolve(session);
    await _record(session, userId, task, resolved?.client.model ?? 'unknown',
        Stopwatch(),
        success: false, errorCode: 'unusableReply');
  }

  static Future<void> _record(
    Session session,
    UuidValue userId,
    AiTask task,
    String model,
    Stopwatch watch, {
    required bool success,
    LlmResponse? response,
    String? errorCode,
  }) async {
    try {
      await AiUsageLog.db.insertRow(
        session,
        AiUsageLog(
          authUserId: userId,
          task: task,
          model: model,
          promptTokens: response?.promptTokens ?? 0,
          completionTokens: response?.completionTokens ?? 0,
          latencyMs: watch.elapsedMilliseconds,
          success: success,
          errorCode: errorCode,
        ),
      );
    } catch (e) {
      // Losing a usage row must never break an interview.
      session.log('Could not record AI usage: ${e.runtimeType}',
          level: LogLevel.warning);
    }
  }
}
