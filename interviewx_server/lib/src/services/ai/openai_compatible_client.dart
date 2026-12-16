import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'ai_config.dart';
import 'llm_client.dart';

/// Talks to any provider that offers the OpenAI chat-completions API (OpenAI,
/// Azure OpenAI, OpenRouter, Groq, Together, a local Ollama or vLLM, ...).
class OpenAiCompatibleClient implements LlmClient {
  final AiConfig config;
  final http.Client _http;
  final Duration _retryDelay;

  OpenAiCompatibleClient(this.config,
      {http.Client? httpClient,
      Duration retryDelay = const Duration(milliseconds: 600)})
      : _http = httpClient ?? http.Client(),
        // ignore: prefer_initializing_formals
        _retryDelay = retryDelay;

  @override
  String get model => config.model;

  @override
  String get providerLabel => config.baseUrl.host;

  Uri get _endpoint {
    final base = config.baseUrl.toString().replaceAll(RegExp(r'/+$'), '');
    return Uri.parse('$base/chat/completions');
  }

  @override
  Future<LlmResponse> complete(LlmRequest request) async {
    final body = jsonEncode({
      'model': config.model,
      'messages': [
        {'role': 'system', 'content': request.system},
        {'role': 'user', 'content': request.user},
      ],
      'temperature': request.temperature,
      'max_tokens': request.maxTokens,
      if (request.expectJson && config.jsonMode)
        'response_format': {'type': 'json_object'},
    });

    // One retry, and only for failures that are likely to be temporary:
    // network errors, rate limiting and server errors. Timeouts and client
    // errors are not retried (a retry would double the wait or the cost).
    LlmException? last;
    final timeout = request.timeout ?? config.timeout;
    for (var attempt = 0; attempt < request.maxAttempts; attempt++) {
      if (attempt > 0) await Future<void>.delayed(_retryDelay);
      try {
        return await _once(body, timeout);
      } on LlmException catch (e) {
        last = e;
        final retryable =
            e.code == 'network' || e.code == 'rateLimited' || e.code == 'server';
        if (!retryable) rethrow;
      }
    }
    throw last!;
  }

  Future<LlmResponse> _once(String body, Duration timeout) async {
    final http.Response res;
    try {
      res = await _http
          .post(
            _endpoint,
            headers: {
              'Authorization': 'Bearer ${config.apiKey}',
              'Content-Type': 'application/json',
            },
            body: body,
          )
          .timeout(timeout);
    } on TimeoutException {
      throw const LlmException('timeout', 'The AI provider took too long to respond.');
    } catch (_) {
      // Do not include the underlying error: it can contain the request URL.
      throw const LlmException('network', 'Could not reach the AI provider.');
    }

    final status = res.statusCode;
    if (status == 401 || status == 403) {
      throw const LlmException('auth', 'The AI provider rejected the server credentials.');
    }
    if (status == 429) {
      throw const LlmException('rateLimited', 'The AI provider is rate limiting requests.');
    }
    if (status >= 500) {
      throw LlmException('server', 'The AI provider had an error (HTTP $status).');
    }
    if (status < 200 || status >= 300) {
      throw LlmException('badRequest', 'The AI provider refused the request (HTTP $status).');
    }

    try {
      final json = jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
      final choices = json['choices'] as List;
      final message = (choices.first as Map)['message'] as Map;
      final content = message['content'];
      if (content is! String || content.trim().isEmpty) {
        throw const FormatException('empty content');
      }
      final usage = json['usage'] as Map?;
      return LlmResponse(
        content,
        promptTokens: (usage?['prompt_tokens'] as num?)?.toInt() ?? 0,
        completionTokens: (usage?['completion_tokens'] as num?)?.toInt() ?? 0,
      );
    } catch (_) {
      throw const LlmException('badResponse', 'The AI provider sent a response in an unexpected format.');
    }
  }
}
