/// One request to a language model.
class LlmRequest {
  final String system;
  final String user;
  final int maxTokens;
  final double temperature;

  /// Ask the provider for a JSON object (the caller still validates it).
  final bool expectJson;

  /// Overrides the provider's default timeout, for requests a user is waiting on.
  final Duration? timeout;

  /// 1 means never retry. Retries only apply to temporary failures.
  final int maxAttempts;

  const LlmRequest({
    required this.system,
    required this.user,
    this.maxTokens = 1200,
    this.temperature = 0.7,
    this.expectJson = true,
    this.timeout,
    this.maxAttempts = 2,
  });
}

class LlmResponse {
  final String text;
  final int promptTokens;
  final int completionTokens;
  const LlmResponse(this.text, {this.promptTokens = 0, this.completionTokens = 0});
}

/// Why a model call failed, in terms the rest of the app can act on. The
/// message never contains the request, the response body or the API key.
class LlmException implements Exception {
  /// auth, rateLimited, timeout, network, server, badRequest, badResponse
  final String code;
  final String message;
  const LlmException(this.code, this.message);

  @override
  String toString() => 'LlmException($code): $message';
}

/// A language-model provider. Implement this to add a provider that is not
/// OpenAI-compatible; nothing else in the app depends on a specific one.
abstract class LlmClient {
  String get model;

  /// Host shown to the user so they can see where requests go.
  String get providerLabel;

  Future<LlmResponse> complete(LlmRequest request);
}
