import 'dart:convert';

import 'llm_client.dart';

/// Pulls one JSON object out of a model reply. Models sometimes wrap JSON in a
/// markdown fence or add a sentence around it, so this accepts those, but
/// anything that is not a single JSON object is rejected.
Map<String, dynamic> extractJsonObject(String reply) {
  var text = reply.trim();
  final fence = RegExp(r'```(?:json)?\s*([\s\S]*?)```', caseSensitive: false)
      .firstMatch(text);
  if (fence != null) text = fence.group(1)!.trim();

  Object? decoded;
  try {
    decoded = jsonDecode(text);
  } catch (_) {
    final start = text.indexOf('{');
    final end = text.lastIndexOf('}');
    if (start >= 0 && end > start) {
      try {
        decoded = jsonDecode(text.substring(start, end + 1));
      } catch (_) {}
    }
  }
  if (decoded is Map<String, dynamic>) return decoded;
  throw const LlmException(
      'badResponse', 'The AI reply was not valid structured data.');
}

/// Cleans a model-written string for display: no markdown emphasis or leading
/// list markers, collapsed whitespace, bounded length.
String cleanModelText(Object? value, {required int maxLength}) {
  if (value is! String) return '';
  var t = value
      .replaceAll(RegExp(r'[*_`#]+'), '')
      .replaceAll(RegExp(r'^\s*(?:[-•]|\d+[.)])\s+'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
  if (t.length > maxLength) t = t.substring(0, maxLength).trimRight();
  return t;
}
