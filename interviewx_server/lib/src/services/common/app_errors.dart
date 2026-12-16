import '../../generated/protocol.dart';

/// Factory helpers so every error returned to clients has a stable `code`.
class Errors {
  static AppException unauthenticated() =>
      AppException(code: 'unauthenticated', message: 'Please sign in to continue.');

  static AppException forbidden([String? message]) => AppException(
        code: 'forbidden',
        message: message ?? 'You do not have permission to do that.',
      );

  static AppException notFound(String what) =>
      AppException(code: 'notFound', message: '$what was not found.');

  static AppException validation(String message) =>
      AppException(code: 'validation', message: message);

  static AppException conflict(String message) =>
      AppException(code: 'conflict', message: message);

  static AppException rateLimited(String message) =>
      AppException(code: 'rateLimited', message: message);

  static AppException aiNotConfigured() => AppException(
        code: 'aiNotConfigured',
        message:
            'No AI provider is configured on the server, so AI features are unavailable.',
      );

  static AppException aiDisabledByUser() => AppException(
        code: 'aiDisabled',
        message:
            'AI processing is turned off in your Settings, so this was not sent to an AI provider.',
      );

  static AppException aiFailure(String message) =>
      AppException(code: 'aiFailure', message: message);

  static AppException codeExecutionUnavailable() => AppException(
        code: 'codeExecutionUnavailable',
        message:
            'Code execution is not set up on this server, so code cannot be run or checked. '
            'You can still write code and save it as practice.',
      );

  static AppException codeExecutionFailed(String message) =>
      AppException(code: 'codeExecutionFailed', message: message);
}
