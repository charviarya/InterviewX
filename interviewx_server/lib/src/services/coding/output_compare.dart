/// Decides whether a program's output matches the expected output.
///
/// Line endings and trailing spaces on a line do not matter, and neither do
/// blank lines at the very end, because those are the usual invisible
/// differences between a correct answer and a "wrong" one. Everything else
/// (case, inner spaces, order) must match exactly.
class OutputCompare {
  OutputCompare._();

  static List<String> _lines(String text) {
    final lines = text
        .replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .split('\n')
        .map((l) => l.replaceFirst(RegExp(r'[ \t]+$'), ''))
        .toList();
    while (lines.isNotEmpty && lines.last.isEmpty) {
      lines.removeLast();
    }
    return lines;
  }

  static bool matches(String expected, String actual) {
    final a = _lines(expected);
    final b = _lines(actual);
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
