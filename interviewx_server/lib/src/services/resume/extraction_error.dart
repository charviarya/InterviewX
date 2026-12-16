/// A file that cannot be turned into text. The message is written for the
/// user (it never contains file contents) and is shown as a validation error.
class ExtractionError implements Exception {
  final String message;
  const ExtractionError(this.message);

  @override
  String toString() => message;
}
