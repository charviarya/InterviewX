/// Turns user search text into a safe `ILIKE` pattern: the characters that
/// mean something to LIKE are escaped so they only match themselves.
String likePattern(String text) {
  final escaped = text
      .replaceAll(r'\', r'\\')
      .replaceAll('%', r'\%')
      .replaceAll('_', r'\_');
  return '%$escaped%';
}
