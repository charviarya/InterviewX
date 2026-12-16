import 'package:test/test.dart';

import 'package:interviewx_server/src/services/coding/output_compare.dart';

void main() {
  group('OutputCompare', () {
    test('identical output matches', () {
      expect(OutputCompare.matches('6', '6'), isTrue);
      expect(OutputCompare.matches('1\n2\nFizz', '1\n2\nFizz'), isTrue);
    });

    test('line endings, trailing spaces and trailing blank lines do not matter', () {
      expect(OutputCompare.matches('1\n2\n3', '1\r\n2  \r\n3\r\n\r\n'), isTrue);
      expect(OutputCompare.matches('true', 'true\n'), isTrue);
      expect(OutputCompare.matches('a b', 'a b \t'), isTrue);
    });

    test('case, inner spaces, order and missing lines do matter', () {
      expect(OutputCompare.matches('true', 'True'), isFalse);
      expect(OutputCompare.matches('0 1', '0  1'), isFalse);
      expect(OutputCompare.matches('1\n2', '2\n1'), isFalse);
      expect(OutputCompare.matches('1\n2', '1'), isFalse);
      expect(OutputCompare.matches('1', '1\n2'), isFalse);
    });

    test('leading blank lines and leading spaces do matter', () {
      expect(OutputCompare.matches('1', '\n1'), isFalse);
      expect(OutputCompare.matches('1', ' 1'), isFalse);
    });

    test('empty output matches only empty output', () {
      expect(OutputCompare.matches('', ''), isTrue);
      expect(OutputCompare.matches('', '\n\n'), isTrue);
      expect(OutputCompare.matches('0', ''), isFalse);
    });
  });
}
