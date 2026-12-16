import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:interviewx_server/src/generated/protocol.dart';
import 'package:interviewx_server/src/services/ai/ai_config.dart';
import 'package:interviewx_server/src/services/ai/follow_up_generator.dart';
import 'package:interviewx_server/src/services/ai/json_utils.dart';
import 'package:interviewx_server/src/services/ai/llm_client.dart';
import 'package:interviewx_server/src/services/ai/openai_compatible_client.dart';
import 'package:interviewx_server/src/services/common/secrets.dart';
import 'package:interviewx_server/src/services/ai/question_generator.dart';
import 'package:test/test.dart';

void main() {
  group('AiConfig.parseBaseUrl', () {
    test('defaults to OpenAI over https', () {
      expect(AiConfig.parseBaseUrl(null).toString(), 'https://api.openai.com/v1');
      expect(AiConfig.parseBaseUrl('  ').host, 'api.openai.com');
    });

    test('accepts https providers', () {
      expect(AiConfig.parseBaseUrl('https://openrouter.ai/api/v1').host, 'openrouter.ai');
    });

    test('refuses plain http to a remote host so the key is never sent in clear', () {
      expect(() => AiConfig.parseBaseUrl('http://api.example.com/v1'), throwsArgumentError);
    });

    test('allows http only for a model running on this machine', () {
      expect(AiConfig.parseBaseUrl('http://localhost:11434/v1').port, 11434);
      expect(AiConfig.parseBaseUrl('http://127.0.0.1:8000/v1').host, '127.0.0.1');
    });

    test('rejects values that are not URLs', () {
      expect(() => AiConfig.parseBaseUrl('not a url'), throwsArgumentError);
      expect(() => AiConfig.parseBaseUrl('ftp://example.com'), throwsArgumentError);
    });

    test('is configured only with a non-blank key', () {
      AiConfig c(String k) => AiConfig(apiKey: k, baseUrl: Uri.parse('https://x.test'), model: 'm');
      expect(c('').isConfigured, isFalse);
      expect(c('   ').isConfigured, isFalse);
      expect(c('sk-abc').isConfigured, isTrue);
    });
  });

  group('secretFrom', () {
    test('finds a secret by its exact name', () {
      expect(secretFrom({'aiApiKey': 'k1'}, 'aiApiKey'), 'k1');
    });

    test('finds it when the platform upper-cased the name (Windows environment variables)', () {
      expect(secretFrom({'AIAPIKEY': 'k2'}, 'aiApiKey'), 'k2');
    });

    test('prefers the exact name and returns empty when missing', () {
      expect(secretFrom({'aiApiKey': 'exact', 'AIAPIKEY': 'upper'}, 'aiApiKey'), 'exact');
      expect(secretFrom({'other': 'x'}, 'aiApiKey'), '');
      expect(secretFrom({}, 'aiApiKey'), '');
    });
  });

  group('extractJsonObject', () {
    test('reads plain JSON', () {
      expect(extractJsonObject('{"a":1}'), {'a': 1});
    });

    test('reads JSON inside a markdown fence', () {
      expect(extractJsonObject('Here you go:\n```json\n{"a": 2}\n```'), {'a': 2});
    });

    test('reads JSON surrounded by prose', () {
      expect(extractJsonObject('Sure! {"a": 3} Hope that helps.'), {'a': 3});
    });

    test('rejects anything that is not one JSON object', () {
      for (final bad in ['', 'hello', '[1,2]', '"text"', '{broken', '42']) {
        expect(() => extractJsonObject(bad),
            throwsA(isA<LlmException>().having((e) => e.code, 'code', 'badResponse')),
            reason: bad);
      }
    });
  });

  group('cleanModelText', () {
    test('strips markdown, list markers and extra whitespace', () {
      expect(cleanModelText('  **Explain**   `joins`\n now ', maxLength: 100), 'Explain joins now');
      expect(cleanModelText('1) What is a view?', maxLength: 100), 'What is a view?');
      expect(cleanModelText('- What is a view?', maxLength: 100), 'What is a view?');
    });

    test('bounds length and tolerates non-strings', () {
      expect(cleanModelText('x' * 500, maxLength: 20).length, 20);
      expect(cleanModelText(null, maxLength: 20), '');
      expect(cleanModelText(5, maxLength: 20), '');
    });
  });

  group('AiQuestionGenerator.parse', () {
    String reply(List<Map<String, Object?>> qs) => jsonEncode({'questions': qs});
    Map<String, Object?> q(String text, [String category = 'technical']) =>
        {'text': text, 'category': category, 'topic': 'T', 'hint': 'H'};

    test('keeps valid questions with topic and hint', () {
      final out = AiQuestionGenerator.parse(
          reply([q('What is a primary key in SQL?')]), InterviewType.technical, 5);
      expect(out, hasLength(1));
      expect(out.single.text, 'What is a primary key in SQL?');
      expect(out.single.topic, 'T');
      expect(out.single.hint, 'H');
      expect(out.single.category, QuestionCategory.technical);
    });

    test('never returns more than requested', () {
      final out = AiQuestionGenerator.parse(
          reply([for (var i = 0; i < 9; i++) q('Question number $i about databases?')]),
          InterviewType.technical,
          4);
      expect(out, hasLength(4));
    });

    test('drops duplicates, too-short and malformed items', () {
      final out = AiQuestionGenerator.parse(
          jsonEncode({
            'questions': [
              q('What is normalization?'),
              q('what is normalization?'),
              q('Short?'),
              'not a map',
              {'category': 'technical'},
              q('What is an index and when would you add one?'),
            ],
          }),
          InterviewType.technical,
          5);
      expect(out.map((e) => e.text),
          ['What is normalization?', 'What is an index and when would you add one?']);
    });

    test('forces the category of a single-type interview', () {
      final out = AiQuestionGenerator.parse(
          reply([q('Tell me about a time you led a team.', 'technical')]),
          InterviewType.behavioral,
          3);
      expect(out.single.category, QuestionCategory.behavioral);
    });

    test('an unknown category in a mixed interview becomes technical', () {
      final out = AiQuestionGenerator.parse(
          reply([q('What does a load balancer do?', 'astrology')]), InterviewType.mixed, 3);
      expect(out.single.category, QuestionCategory.technical);
    });

    test('mixed interviews are ordered people, technical, then coding', () {
      final out = AiQuestionGenerator.parse(
          reply([
            q('Reverse a linked list and explain the complexity.', 'coding'),
            q('What is a deadlock in operating systems?', 'technical'),
            q('Tell me about yourself and your goals.', 'hr'),
            q('Describe a conflict with a teammate you resolved.', 'behavioral'),
          ]),
          InterviewType.mixed,
          4);
      expect(out.map((e) => e.category), [
        QuestionCategory.hr,
        QuestionCategory.behavioral,
        QuestionCategory.technical,
        QuestionCategory.coding,
      ]);
    });

    test('rejects replies with no usable questions', () {
      for (final bad in [
        '{"questions": []}',
        '{"questions": "none"}',
        '{"other": 1}',
        'sorry, I cannot help',
      ]) {
        expect(() => AiQuestionGenerator.parse(bad, InterviewType.hr, 3),
            throwsA(isA<LlmException>()),
            reason: bad);
      }
    });
  });

  group('AiFollowUpGenerator.parse', () {
    const parent = 'What is the difference between authentication and authorization?';

    test('returns the follow-up when the model asks one', () {
      final f = AiFollowUpGenerator.parse(
          '{"ask":true,"question":"Can you give a real-world example where both are used?","topic":"Examples"}',
          parent)!;
      expect(f.text, 'Can you give a real-world example where both are used?');
      expect(f.topic, 'Examples');
    });

    test('returns null when the model decides not to ask', () {
      expect(AiFollowUpGenerator.parse('{"ask":false}', parent), isNull);
    });

    test('a follow-up that repeats the question is ignored', () {
      expect(
          AiFollowUpGenerator.parse(
              jsonEncode({'ask': true, 'question': parent.toUpperCase()}), parent),
          isNull);
    });

    test('rejects replies without a clear decision or text', () {
      for (final bad in [
        '{"question":"What else?"}',
        '{"ask":"yes","question":"Why is that so?"}',
        '{"ask":true}',
        '{"ask":true,"question":"Why?"}',
        'plain text',
      ]) {
        expect(() => AiFollowUpGenerator.parse(bad, parent), throwsA(isA<LlmException>()),
            reason: bad);
      }
    });
  });

  group('OpenAiCompatibleClient against a local stand-in provider', () {
    late HttpServer server;
    late List<({Map<String, String> headers, Map<String, dynamic> body})> seen;
    late Future<void> Function(HttpRequest req, int n) handler;

    Future<void> json(HttpRequest req, int status, Object body) async {
      req.response
        ..statusCode = status
        ..headers.contentType = ContentType.json
        ..write(jsonEncode(body));
      await req.response.close();
    }

    Map<String, dynamic> ok(String content) => {
          'choices': [
            {'message': {'role': 'assistant', 'content': content}}
          ],
          'usage': {'prompt_tokens': 12, 'completion_tokens': 7},
        };

    OpenAiCompatibleClient client({Duration timeout = const Duration(seconds: 5), bool jsonMode = true}) =>
        OpenAiCompatibleClient(
          AiConfig(
            apiKey: 'sk-test-secret-123',
            baseUrl: Uri.parse('http://127.0.0.1:${server.port}/v1/'),
            model: 'test-model',
            timeout: timeout,
            jsonMode: jsonMode,
          ),
          retryDelay: Duration.zero,
        );

    const request = LlmRequest(system: 'sys', user: 'usr');

    setUp(() async {
      seen = [];
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen((req) async {
        final body = jsonDecode(await utf8.decoder.bind(req).join()) as Map<String, dynamic>;
        final headers = <String, String>{};
        req.headers.forEach((k, v) => headers[k] = v.join(','));
        seen.add((headers: headers, body: body));
        await handler(req, seen.length);
      });
    });

    tearDown(() => server.close(force: true));

    test('sends the key as a bearer token and the request in chat format', () async {
      handler = (req, _) => json(req, 200, ok('{"a":1}'));
      final res = await client().complete(request);

      expect(res.text, '{"a":1}');
      expect(res.promptTokens, 12);
      expect(res.completionTokens, 7);
      final sent = seen.single;
      expect(sent.headers['authorization'], 'Bearer sk-test-secret-123');
      expect(sent.body['model'], 'test-model');
      expect(sent.body['messages'], [
        {'role': 'system', 'content': 'sys'},
        {'role': 'user', 'content': 'usr'},
      ]);
      expect(sent.body['response_format'], {'type': 'json_object'});
    });

    test('omits JSON mode when the provider does not support it', () async {
      handler = (req, _) => json(req, 200, ok('{}'));
      await client(jsonMode: false).complete(request);
      expect(seen.single.body.containsKey('response_format'), isFalse);
    });

    test('a rejected key is reported as an auth failure and not retried', () async {
      handler = (req, _) => json(req, 401, {'error': {'message': 'bad key sk-test-secret-123'}});
      await expectLater(
        client().complete(request),
        throwsA(isA<LlmException>()
            .having((e) => e.code, 'code', 'auth')
            .having((e) => e.message, 'message', isNot(contains('sk-test')))),
      );
      expect(seen, hasLength(1));
    });

    test('rate limiting is retried once and then succeeds', () async {
      handler = (req, n) => n == 1 ? json(req, 429, {}) : json(req, 200, ok('fine'));
      final res = await client().complete(request);
      expect(res.text, 'fine');
      expect(seen, hasLength(2));
    });

    test('server errors are retried once, then reported', () async {
      handler = (req, _) => json(req, 503, {});
      await expectLater(client().complete(request),
          throwsA(isA<LlmException>().having((e) => e.code, 'code', 'server')));
      expect(seen, hasLength(2));
    });

    test('a request limited to one attempt is not retried', () async {
      handler = (req, _) => json(req, 503, {});
      await expectLater(
          client().complete(const LlmRequest(system: 's', user: 'u', maxAttempts: 1)),
          throwsA(isA<LlmException>().having((e) => e.code, 'code', 'server')));
      expect(seen, hasLength(1));
    });

    test('a request can use a shorter timeout than the provider default', () async {
      final release = Completer<void>();
      handler = (req, _) async {
        await release.future;
        await json(req, 200, ok('late'));
      };
      await expectLater(
          client().complete(const LlmRequest(
              system: 's', user: 'u', timeout: Duration(milliseconds: 200))),
          throwsA(isA<LlmException>().having((e) => e.code, 'code', 'timeout')));
      release.complete();
    });

    test('other client errors are not retried', () async {
      handler = (req, _) => json(req, 400, {});
      await expectLater(client().complete(request),
          throwsA(isA<LlmException>().having((e) => e.code, 'code', 'badRequest')));
      expect(seen, hasLength(1));
    });

    test('a slow provider times out and is not retried', () async {
      final release = Completer<void>();
      handler = (req, _) async {
        await release.future;
        await json(req, 200, ok('late'));
      };
      await expectLater(
          client(timeout: const Duration(milliseconds: 250)).complete(request),
          throwsA(isA<LlmException>().having((e) => e.code, 'code', 'timeout')));
      expect(seen, hasLength(1));
      release.complete();
    });

    test('malformed or empty replies are reported as badResponse', () async {
      for (final body in <Object>[
        {'unexpected': true},
        {'choices': []},
        ok('   '),
        {'choices': [{'message': {'content': null}}]},
      ]) {
        handler = (req, _) => json(req, 200, body);
        await expectLater(client().complete(request),
            throwsA(isA<LlmException>().having((e) => e.code, 'code', 'badResponse')),
            reason: '$body');
      }
    });

    test('an unreachable provider is a network error that does not leak the key or URL', () async {
      final c = client();
      await server.close(force: true);
      await expectLater(
        c.complete(request),
        throwsA(isA<LlmException>()
            .having((e) => e.code, 'code', 'network')
            .having((e) => e.message, 'message',
                allOf(isNot(contains('sk-test')), isNot(contains('127.0.0.1'))))),
      );
      // setUp's server is closed again in tearDown; rebinding keeps that safe.
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    });
  });
}
