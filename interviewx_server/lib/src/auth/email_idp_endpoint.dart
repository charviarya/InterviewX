import 'package:serverpod_auth_idp_server/providers/email.dart';

/// Email + password authentication: registration with email verification,
/// login, and the forgot-password / reset flow. Extending
/// [EmailIdpBaseEndpoint] exposes these methods and enables the matching
/// sign-in widget on the client.
class EmailIdpEndpoint extends EmailIdpBaseEndpoint {}
