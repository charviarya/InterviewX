import 'dart:convert';

import 'package:interviewx_server/src/services/ai/llm_client.dart';

/// A language model for tests. Replies are queued; a queued [LlmException] is
/// thrown instead of returned. Every request is recorded so tests can check
/// exactly what would have been sent to a provider.
class FakeLlm implements LlmClient {
  final List<Object> _queue = [];
  final List<LlmRequest> requests = [];

  @override
  String get model => 'fake-model';

  @override
  String get providerLabel => 'fake.test';

  void reply(String text) => _queue.add(text);
  void fail(String code, [String message = 'boom']) =>
      _queue.add(LlmException(code, message));

  int get calls => requests.length;

  @override
  Future<LlmResponse> complete(LlmRequest request) async {
    requests.add(request);
    if (_queue.isEmpty) {
      throw const LlmException('server', 'No reply queued in the test.');
    }
    final next = _queue.removeAt(0);
    if (next is LlmException) throw next;
    return LlmResponse(next as String, promptTokens: 100, completionTokens: 50);
  }
}

String questionsJson(int n, {String category = 'technical', String prefix = 'Explain concept'}) =>
    jsonEncode({
      'questions': [
        for (var i = 0; i < n; i++)
          {
            'text': '$prefix number ${i + 1} in your own words?',
            'category': category,
            'topic': 'Topic ${i + 1}',
            'hint': 'Think about case ${i + 1}.',
          },
      ],
    });

String followUpJson(String text) =>
    jsonEncode({'ask': true, 'question': text, 'topic': 'Examples'});

const noFollowUpJson = '{"ask":false}';
