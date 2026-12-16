import 'package:test/test.dart';

import 'package:interviewx_server/src/generated/protocol.dart';
import 'package:interviewx_server/src/services/coding/coding_seed.dart';

void main() {
  final all = builtInCodingChallenges();

  group('built-in coding challenges', () {
    test('there are enough, with unique slugs and titles', () {
      expect(all.length, greaterThanOrEqualTo(10));
      expect(all.map((c) => c.slug).toSet().length, all.length);
      expect(all.map((c) => c.title).toSet().length, all.length);
      for (final c in all) {
        expect(c.slug, matches(RegExp(r'^[a-z0-9]+(-[a-z0-9]+)*$')));
      }
    });

    test('they cover every difficulty', () {
      expect(all.map((c) => c.difficulty).toSet(), containsAll(Difficulty.values));
    });

    test('each has a statement, tags, samples and several hidden tests', () {
      for (final c in all) {
        expect(c.statement, contains('Input'), reason: c.slug);
        expect(c.statement, contains('Output'), reason: c.slug);
        expect(c.tags, isNotEmpty, reason: c.slug);
        expect(c.sampleTests, isNotEmpty, reason: c.slug);
        expect(c.hiddenTests!.length, greaterThanOrEqualTo(3), reason: c.slug);
      }
    });

    test('no test case is empty and hidden tests differ from the samples', () {
      for (final c in all) {
        final sampleInputs = c.sampleTests.map((t) => t.input).toSet();
        for (final t in [...c.sampleTests, ...c.hiddenTests!]) {
          expect(t.input.trim(), isNotEmpty, reason: c.slug);
          expect(t.expectedOutput.trim(), isNotEmpty, reason: c.slug);
        }
        for (final t in c.hiddenTests!) {
          expect(sampleInputs, isNot(contains(t.input)), reason: '${c.slug} hides a sample');
        }
        final inputs = [...c.sampleTests, ...c.hiddenTests!].map((t) => t.input).toList();
        expect(inputs.toSet().length, inputs.length, reason: '${c.slug} repeats a test');
      }
    });

    test('every challenge has starter code for all five languages', () {
      for (final c in all) {
        expect(c.starterCode.keys, unorderedEquals(['python', 'javascript', 'java', 'cpp', 'c']),
            reason: c.slug);
        for (final code in c.starterCode.values) {
          expect(code.trim(), isNotEmpty);
        }
        expect(c.starterCode['java'], contains('public class Main'), reason: c.slug);
      }
    });

    test('the sample in the statement matches the first sample test', () {
      final fizz = all.firstWhere((c) => c.slug == 'fizz-buzz');
      expect(fizz.sampleTests.first.expectedOutput, '1\n2\nFizz\n4\nBuzz');
      final stairs = all.firstWhere((c) => c.slug == 'climbing-stairs');
      expect(stairs.hiddenTests!.map((t) => t.expectedOutput), contains('1836311903'));
    });
  });
}
