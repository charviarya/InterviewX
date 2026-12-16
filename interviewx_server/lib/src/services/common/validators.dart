import 'app_errors.dart';

/// Server-side input validation. The client validates too, but is never trusted.
class Validators {
  static const supportedLanguages = {'en', 'hi', 'es', 'fr', 'de', 'pt'};

  /// Returns [value] trimmed, or throws a validation error.
  static String requiredText(String? value, String label,
      {int min = 1, int max = 200}) {
    final v = (value ?? '').trim();
    if (v.length < min) {
      throw Errors.validation(min <= 1
          ? '$label is required.'
          : '$label must be at least $min characters.');
    }
    if (v.length > max) {
      throw Errors.validation('$label must be at most $max characters.');
    }
    return v;
  }

  /// Returns trimmed text or null when blank; throws if too long.
  static String? optionalText(String? value, String label, {int max = 200}) {
    final v = (value ?? '').trim();
    if (v.isEmpty) return null;
    if (v.length > max) {
      throw Errors.validation('$label must be at most $max characters.');
    }
    return v;
  }

  /// Trims, de-duplicates (case-insensitive) and bounds a list of short strings.
  static List<String> stringList(List<String> values, String label,
      {int maxItems = 10, int maxLength = 40}) {
    final seen = <String>{};
    final out = <String>[];
    for (final raw in values) {
      final v = raw.trim();
      if (v.isEmpty) continue;
      if (v.length > maxLength) {
        throw Errors.validation(
            'Each entry in $label must be at most $maxLength characters.');
      }
      if (seen.add(v.toLowerCase())) out.add(v);
    }
    if (out.length > maxItems) {
      throw Errors.validation('$label can have at most $maxItems entries.');
    }
    return out;
  }
}
