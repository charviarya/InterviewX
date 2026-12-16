import 'package:interviewx_client/interviewx_client.dart';

/// Turns any thrown object into a message that is safe and useful to show.
String friendlyError(Object error) {
  if (error is AppException) return error.message;
  if (error is ServerpodClientUnauthorized) {
    return 'Your session has expired. Please sign in again.';
  }
  if (error is ServerpodClientForbidden) {
    return 'You do not have permission to do that.';
  }
  if (error is ServerpodClientNetworkException) {
    return 'Cannot reach the server. Check your connection and try again.';
  }
  if (error is ServerpodClientException) {
    return 'The server could not complete that request. Please try again.';
  }
  return 'Something went wrong. Please try again.';
}
