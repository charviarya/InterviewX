/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:http/http.dart' as _i85jenna;
import 'package:interviewx_client/src/protocol/answer_evaluation.dart'
    as _inaxjncj;
import 'package:interviewx_client/src/protocol/app_user_profile.dart'
    as _ifu814fe;
import 'package:interviewx_client/src/protocol/coding_submission.dart'
    as _ienyizlh;
import 'package:interviewx_client/src/protocol/dto/account_info.dart'
    as _ica8d09v;
import 'package:interviewx_client/src/protocol/dto/admin_overview.dart'
    as _ignqc13g;
import 'package:interviewx_client/src/protocol/dto/admin_report_page.dart'
    as _i2m9fkjh;
import 'package:interviewx_client/src/protocol/dto/admin_user_page.dart'
    as _ir6tlvvw;
import 'package:interviewx_client/src/protocol/dto/admin_user_row.dart'
    as _i5h4qdkw;
import 'package:interviewx_client/src/protocol/dto/ai_status.dart' as _i8iwnq3u;
import 'package:interviewx_client/src/protocol/dto/analytics_data.dart'
    as _iwkguiwz;
import 'package:interviewx_client/src/protocol/dto/coach_plan.dart'
    as _ivm6ibka;
import 'package:interviewx_client/src/protocol/dto/coding_challenge_view.dart'
    as _ies65r9q;
import 'package:interviewx_client/src/protocol/dto/coding_run_result.dart'
    as _ijf0suxo;
import 'package:interviewx_client/src/protocol/dto/coding_status.dart'
    as _i1ktorwh;
import 'package:interviewx_client/src/protocol/dto/dashboard_data.dart'
    as _isrla9pj;
import 'package:interviewx_client/src/protocol/dto/history_page.dart'
    as _ic0wi0yo;
import 'package:interviewx_client/src/protocol/dto/interview_config.dart'
    as _ish9n6wq;
import 'package:interviewx_client/src/protocol/dto/interview_view.dart'
    as _i8r167bb;
import 'package:interviewx_client/src/protocol/dto/job_description_analysis.dart'
    as _i2pwxlrg;
import 'package:interviewx_client/src/protocol/dto/my_profile.dart'
    as _ikwwvezo;
import 'package:interviewx_client/src/protocol/dto/notification_page.dart'
    as _ihvfqrqz;
import 'package:interviewx_client/src/protocol/dto/profile_update_request.dart'
    as _i2li00vb;
import 'package:interviewx_client/src/protocol/dto/question_bank_item.dart'
    as _igf7uswz;
import 'package:interviewx_client/src/protocol/dto/question_bank_page.dart'
    as _iy00cc54;
import 'package:interviewx_client/src/protocol/dto/report_view.dart'
    as _ih2hrnud;
import 'package:interviewx_client/src/protocol/dto/resume_view.dart'
    as _i2laoxwu;
import 'package:interviewx_client/src/protocol/dto/settings_update_request.dart'
    as _igbss26r;
import 'package:interviewx_client/src/protocol/dto/skill_input.dart'
    as _ipibeue6;
import 'package:interviewx_client/src/protocol/enums/analytics_range.dart'
    as _ieocl8l7;
import 'package:interviewx_client/src/protocol/enums/answer_input_mode.dart'
    as _i3ys1aa9;
import 'package:interviewx_client/src/protocol/enums/difficulty.dart'
    as _it870tt7;
import 'package:interviewx_client/src/protocol/enums/history_sort.dart'
    as _i48nzc2o;
import 'package:interviewx_client/src/protocol/enums/interview_type.dart'
    as _ijluy1cb;
import 'package:interviewx_client/src/protocol/enums/question_category.dart'
    as _iyxlsyb0;
import 'package:interviewx_client/src/protocol/enums/session_status.dart'
    as _iu2wsjdl;
import 'package:interviewx_client/src/protocol/enums/user_role.dart'
    as _ix4lfdeu;
import 'package:interviewx_client/src/protocol/interview_report.dart'
    as _isfj20bx;
import 'package:interviewx_client/src/protocol/question_bank.dart' as _iapg5egq;
import 'package:interviewx_client/src/protocol/user_settings.dart' as _igv0cm8i;
import 'package:interviewx_client/src/protocol/user_skill.dart' as _icjsbyu4;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Email + password authentication: registration with email verification,
/// login, and the forgot-password / reset flow. Extending
/// [EmailIdpBaseEndpoint] exposes these methods and enables the matching
/// sign-in widget on the client.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Administrator operations. Every method re-checks the admin role in the
/// database; the frontend's role check is only cosmetic.
/// {@category Endpoint}
class EndpointAdmin extends _isc.EndpointRef {
  EndpointAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'admin';

  /// Total number of registered users (admin only).
  _ida.Future<int> countUsers() => caller.callServerEndpoint<int>(
    'admin',
    'countUsers',
    {},
  );

  _ida.Future<_ignqc13g.AdminOverview> getOverview() =>
      caller.callServerEndpoint<_ignqc13g.AdminOverview>(
        'admin',
        'getOverview',
        {},
      );

  _ida.Future<_ir6tlvvw.AdminUserPage> listUsers({
    String? search,
    int? offset,
    int? limit,
  }) => caller.callServerEndpoint<_ir6tlvvw.AdminUserPage>(
    'admin',
    'listUsers',
    {
      'search': search,
      'offset': offset,
      'limit': limit,
    },
  );

  _ida.Future<_i5h4qdkw.AdminUserRow> setUserRole(
    _isc.UuidValue userId,
    _ix4lfdeu.UserRole role,
  ) => caller.callServerEndpoint<_i5h4qdkw.AdminUserRow>(
    'admin',
    'setUserRole',
    {
      'userId': userId,
      'role': role,
    },
  );

  _ida.Future<_i2m9fkjh.AdminReportPage> listReports({
    int? offset,
    int? limit,
  }) => caller.callServerEndpoint<_i2m9fkjh.AdminReportPage>(
    'admin',
    'listReports',
    {
      'offset': offset,
      'limit': limit,
    },
  );

  _ida.Future<void> deleteReport(int interviewId) =>
      caller.callServerEndpoint<void>(
        'admin',
        'deleteReport',
        {'interviewId': interviewId},
      );
}

/// Tells the app whether AI features are available so it can show the right
/// controls and a clear setup message instead of pretending.
/// {@category Endpoint}
class EndpointAi extends _isc.EndpointRef {
  EndpointAi(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ai';

  _ida.Future<_i8iwnq3u.AiStatus> getStatus() =>
      caller.callServerEndpoint<_i8iwnq3u.AiStatus>(
        'ai',
        'getStatus',
        {},
      );
}

/// Performance analytics for the signed-in user only.
/// {@category Endpoint}
class EndpointAnalytics extends _isc.EndpointRef {
  EndpointAnalytics(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'analytics';

  _ida.Future<_iwkguiwz.AnalyticsData> getAnalytics(
    _ieocl8l7.AnalyticsRange range,
  ) => caller.callServerEndpoint<_iwkguiwz.AnalyticsData>(
    'analytics',
    'getAnalytics',
    {'range': range},
  );
}

/// The learning coach for the signed-in user.
/// {@category Endpoint}
class EndpointCoach extends _isc.EndpointRef {
  EndpointCoach(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'coach';

  _ida.Future<_ivm6ibka.CoachPlan> getPlan() =>
      caller.callServerEndpoint<_ivm6ibka.CoachPlan>(
        'coach',
        'getPlan',
        {},
      );

  /// Writes the daily goal and weekly plan with the AI provider, from
  /// aggregated scores only. Fails clearly when AI is not set up or switched off.
  _ida.Future<_ivm6ibka.CoachPlan> generateAiPlan() =>
      caller.callServerEndpoint<_ivm6ibka.CoachPlan>(
        'coach',
        'generateAiPlan',
        {},
      );

  _ida.Future<void> dismissRecommendation(int recommendationId) =>
      caller.callServerEndpoint<void>(
        'coach',
        'dismissRecommendation',
        {'recommendationId': recommendationId},
      );
}

/// Coding practice for the signed-in user. Submitted code is never run by this
/// server: it goes to a separate sandbox service, or is only saved as practice
/// when none is configured. Hidden test cases never leave the server.
/// {@category Endpoint}
class EndpointCoding extends _isc.EndpointRef {
  EndpointCoding(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'coding';

  /// Whether code can really be run, and where it would be sent.
  _ida.Future<_i1ktorwh.CodingStatus> getStatus() =>
      caller.callServerEndpoint<_i1ktorwh.CodingStatus>(
        'coding',
        'getStatus',
        {},
      );

  _ida.Future<List<_ies65r9q.CodingChallengeView>> listChallenges() =>
      caller.callServerEndpoint<List<_ies65r9q.CodingChallengeView>>(
        'coding',
        'listChallenges',
        {},
      );

  _ida.Future<_ies65r9q.CodingChallengeView> getChallenge(int challengeId) =>
      caller.callServerEndpoint<_ies65r9q.CodingChallengeView>(
        'coding',
        'getChallenge',
        {'challengeId': challengeId},
      );

  /// Runs the code against the sample tests. Nothing is stored.
  _ida.Future<_ijf0suxo.CodingRunResult> runCode({
    required int challengeId,
    required String language,
    required String code,
  }) => caller.callServerEndpoint<_ijf0suxo.CodingRunResult>(
    'coding',
    'runCode',
    {
      'challengeId': challengeId,
      'language': language,
      'code': code,
    },
  );

  /// Runs the sample and hidden tests and stores the attempt in the user's
  /// history (or saves it as a practice-only attempt without a sandbox).
  _ida.Future<_ijf0suxo.CodingRunResult> submitCode({
    required int challengeId,
    required String language,
    required String code,
  }) => caller.callServerEndpoint<_ijf0suxo.CodingRunResult>(
    'coding',
    'submitCode',
    {
      'challengeId': challengeId,
      'language': language,
      'code': code,
    },
  );

  /// The user's own recent attempts on one challenge, newest first.
  _ida.Future<List<_ienyizlh.CodingSubmission>> getSubmissions(
    int challengeId,
  ) => caller.callServerEndpoint<List<_ienyizlh.CodingSubmission>>(
    'coding',
    'getSubmissions',
    {'challengeId': challengeId},
  );
}

/// Read-only statistics for the signed-in user's dashboard.
/// {@category Endpoint}
class EndpointDashboard extends _isc.EndpointRef {
  EndpointDashboard(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'dashboard';

  _ida.Future<_isrla9pj.DashboardData> getDashboard() =>
      caller.callServerEndpoint<_isrla9pj.DashboardData>(
        'dashboard',
        'getDashboard',
        {},
      );
}

/// Optional, clearly labelled sample data for the signed-in user.
/// {@category Endpoint}
class EndpointDemo extends _isc.EndpointRef {
  EndpointDemo(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'demo';

  _ida.Future<bool> isLoaded() => caller.callServerEndpoint<bool>(
    'demo',
    'isLoaded',
    {},
  );

  _ida.Future<void> loadDemoData() => caller.callServerEndpoint<void>(
    'demo',
    'loadDemoData',
    {},
  );

  /// Returns how many demo interviews were removed.
  _ida.Future<int> removeDemoData() => caller.callServerEndpoint<int>(
    'demo',
    'removeDemoData',
    {},
  );
}

/// The signed-in user's interview history. The user id always comes from the
/// session; someone else's interview behaves like a missing one.
/// {@category Endpoint}
class EndpointHistory extends _isc.EndpointRef {
  EndpointHistory(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'history';

  _ida.Future<_ic0wi0yo.HistoryPage> listInterviews({
    String? search,
    _ijluy1cb.InterviewType? type,
    _iu2wsjdl.SessionStatus? status,
    _it870tt7.Difficulty? difficulty,
    _i48nzc2o.HistorySort? sort,
    int? offset,
    int? limit,
  }) => caller.callServerEndpoint<_ic0wi0yo.HistoryPage>(
    'history',
    'listInterviews',
    {
      'search': search,
      'type': type,
      'status': status,
      'difficulty': difficulty,
      'sort': sort,
      'offset': offset,
      'limit': limit,
    },
  );

  _ida.Future<void> deleteInterview(int interviewId) =>
      caller.callServerEndpoint<void>(
        'history',
        'deleteInterview',
        {'interviewId': interviewId},
      );
}

/// Interview sessions for the signed-in user. Ownership is enforced in the
/// service: the user id always comes from the session, never from a parameter.
/// {@category Endpoint}
class EndpointInterview extends _isc.EndpointRef {
  EndpointInterview(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'interview';

  _ida.Future<_i8r167bb.InterviewView> createInterview(
    _ish9n6wq.InterviewConfig config,
  ) => caller.callServerEndpoint<_i8r167bb.InterviewView>(
    'interview',
    'createInterview',
    {'config': config},
  );

  _ida.Future<_i8r167bb.InterviewView> getInterview(int interviewId) =>
      caller.callServerEndpoint<_i8r167bb.InterviewView>(
        'interview',
        'getInterview',
        {'interviewId': interviewId},
      );

  /// The latest unfinished interview, used to offer "resume" after a refresh.
  _ida.Future<_i8r167bb.InterviewView?> getActiveInterview() =>
      caller.callServerEndpoint<_i8r167bb.InterviewView?>(
        'interview',
        'getActiveInterview',
        {},
      );

  _ida.Future<_i8r167bb.InterviewView> submitAnswer({
    required int interviewId,
    required int questionId,
    required String text,
    required _i3ys1aa9.AnswerInputMode inputMode,
    required int timeSpentSeconds,
    required int elapsedSeconds,
  }) => caller.callServerEndpoint<_i8r167bb.InterviewView>(
    'interview',
    'submitAnswer',
    {
      'interviewId': interviewId,
      'questionId': questionId,
      'text': text,
      'inputMode': inputMode,
      'timeSpentSeconds': timeSpentSeconds,
      'elapsedSeconds': elapsedSeconds,
    },
  );

  _ida.Future<_i8r167bb.InterviewView> skipQuestion({
    required int interviewId,
    required int questionId,
    required int timeSpentSeconds,
    required int elapsedSeconds,
  }) => caller.callServerEndpoint<_i8r167bb.InterviewView>(
    'interview',
    'skipQuestion',
    {
      'interviewId': interviewId,
      'questionId': questionId,
      'timeSpentSeconds': timeSpentSeconds,
      'elapsedSeconds': elapsedSeconds,
    },
  );

  _ida.Future<_i8r167bb.InterviewView> saveProgress(
    int interviewId,
    int elapsedSeconds,
  ) => caller.callServerEndpoint<_i8r167bb.InterviewView>(
    'interview',
    'saveProgress',
    {
      'interviewId': interviewId,
      'elapsedSeconds': elapsedSeconds,
    },
  );

  _ida.Future<_i8r167bb.InterviewView> pauseInterview(
    int interviewId,
    int elapsedSeconds,
  ) => caller.callServerEndpoint<_i8r167bb.InterviewView>(
    'interview',
    'pauseInterview',
    {
      'interviewId': interviewId,
      'elapsedSeconds': elapsedSeconds,
    },
  );

  _ida.Future<_i8r167bb.InterviewView> resumeInterview(int interviewId) =>
      caller.callServerEndpoint<_i8r167bb.InterviewView>(
        'interview',
        'resumeInterview',
        {'interviewId': interviewId},
      );

  _ida.Future<_i8r167bb.InterviewView> endInterview(
    int interviewId,
    int elapsedSeconds,
  ) => caller.callServerEndpoint<_i8r167bb.InterviewView>(
    'interview',
    'endInterview',
    {
      'interviewId': interviewId,
      'elapsedSeconds': elapsedSeconds,
    },
  );
}

/// The signed-in user's notification centre. Polling `getUnreadCount` also
/// creates any reminder or weekly summary that is due.
/// {@category Endpoint}
class EndpointNotification extends _isc.EndpointRef {
  EndpointNotification(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'notification';

  _ida.Future<int> getUnreadCount() => caller.callServerEndpoint<int>(
    'notification',
    'getUnreadCount',
    {},
  );

  _ida.Future<_ihvfqrqz.NotificationPage> listNotifications({
    bool? unreadOnly,
    int? offset,
    int? limit,
  }) => caller.callServerEndpoint<_ihvfqrqz.NotificationPage>(
    'notification',
    'listNotifications',
    {
      'unreadOnly': unreadOnly,
      'offset': offset,
      'limit': limit,
    },
  );

  _ida.Future<void> markRead(int notificationId) =>
      caller.callServerEndpoint<void>(
        'notification',
        'markRead',
        {'notificationId': notificationId},
      );

  _ida.Future<void> markAllRead() => caller.callServerEndpoint<void>(
    'notification',
    'markAllRead',
    {},
  );

  _ida.Future<void> deleteNotification(int notificationId) =>
      caller.callServerEndpoint<void>(
        'notification',
        'deleteNotification',
        {'notificationId': notificationId},
      );
}

/// Profile, settings, skills and account management for the signed-in user.
/// The user id always comes from the session, never from a client argument.
/// {@category Endpoint}
class EndpointProfile extends _isc.EndpointRef {
  EndpointProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  _ida.Future<_ikwwvezo.MyProfile> getMyProfile() =>
      caller.callServerEndpoint<_ikwwvezo.MyProfile>(
        'profile',
        'getMyProfile',
        {},
      );

  _ida.Future<_ifu814fe.AppUserProfile> updateProfile(
    _i2li00vb.ProfileUpdateRequest request,
  ) => caller.callServerEndpoint<_ifu814fe.AppUserProfile>(
    'profile',
    'updateProfile',
    {'request': request},
  );

  _ida.Future<List<_icjsbyu4.UserSkill>> setSkills(
    List<_ipibeue6.SkillInput> skills,
  ) => caller.callServerEndpoint<List<_icjsbyu4.UserSkill>>(
    'profile',
    'setSkills',
    {'skills': skills},
  );

  _ida.Future<_igv0cm8i.UserSettings> updateSettings(
    _igbss26r.SettingsUpdateRequest request,
  ) => caller.callServerEndpoint<_igv0cm8i.UserSettings>(
    'profile',
    'updateSettings',
    {'request': request},
  );

  _ida.Future<_ifu814fe.AppUserProfile> uploadProfilePicture(
    _idt.ByteData imageData,
  ) => caller.callServerEndpoint<_ifu814fe.AppUserProfile>(
    'profile',
    'uploadProfilePicture',
    {'imageData': imageData},
  );

  _ida.Future<_ifu814fe.AppUserProfile> removeProfilePicture() =>
      caller.callServerEndpoint<_ifu814fe.AppUserProfile>(
        'profile',
        'removeProfilePicture',
        {},
      );

  _ida.Future<_ica8d09v.AccountInfo> getAccountInfo() =>
      caller.callServerEndpoint<_ica8d09v.AccountInfo>(
        'profile',
        'getAccountInfo',
        {},
      );

  /// Irreversibly deletes the account and all of its data. The caller must
  /// pass the literal text `DELETE` to confirm.
  _ida.Future<void> deleteMyAccount(String confirmation) =>
      caller.callServerEndpoint<void>(
        'profile',
        'deleteMyAccount',
        {'confirmation': confirmation},
      );
}

/// The question bank: browse, bookmark and read model answers. The management
/// methods re-check the admin role in the database on every call.
/// {@category Endpoint}
class EndpointQuestionBank extends _isc.EndpointRef {
  EndpointQuestionBank(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'questionBank';

  _ida.Future<_iy00cc54.QuestionBankPage> searchQuestions({
    String? text,
    _iyxlsyb0.QuestionCategory? category,
    _it870tt7.Difficulty? difficulty,
    String? subject,
    bool? bookmarkedOnly,
    int? offset,
    int? limit,
  }) => caller.callServerEndpoint<_iy00cc54.QuestionBankPage>(
    'questionBank',
    'searchQuestions',
    {
      'text': text,
      'category': category,
      'difficulty': difficulty,
      'subject': subject,
      'bookmarkedOnly': bookmarkedOnly,
      'offset': offset,
      'limit': limit,
    },
  );

  _ida.Future<_igf7uswz.QuestionBankItem> getQuestion(int questionId) =>
      caller.callServerEndpoint<_igf7uswz.QuestionBankItem>(
        'questionBank',
        'getQuestion',
        {'questionId': questionId},
      );

  /// Returns true when the question is now bookmarked.
  _ida.Future<bool> toggleBookmark(int questionId) =>
      caller.callServerEndpoint<bool>(
        'questionBank',
        'toggleBookmark',
        {'questionId': questionId},
      );

  _ida.Future<List<_iapg5egq.QuestionBank>> adminListQuestions({
    String? text,
    bool? includeInactive,
    int? offset,
    int? limit,
  }) => caller.callServerEndpoint<List<_iapg5egq.QuestionBank>>(
    'questionBank',
    'adminListQuestions',
    {
      'text': text,
      'includeInactive': includeInactive,
      'offset': offset,
      'limit': limit,
    },
  );

  _ida.Future<_iapg5egq.QuestionBank> adminSaveQuestion(
    _iapg5egq.QuestionBank question,
  ) => caller.callServerEndpoint<_iapg5egq.QuestionBank>(
    'questionBank',
    'adminSaveQuestion',
    {'question': question},
  );

  _ida.Future<void> adminDeleteQuestion(int questionId) =>
      caller.callServerEndpoint<void>(
        'questionBank',
        'adminDeleteQuestion',
        {'questionId': questionId},
      );
}

/// Answer evaluation and reports for the signed-in user's finished interviews.
/// The user id always comes from the session, never from a parameter.
/// {@category Endpoint}
class EndpointReport extends _isc.EndpointRef {
  EndpointReport(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'report';

  _ida.Future<_ih2hrnud.ReportView> getReport(int interviewId) =>
      caller.callServerEndpoint<_ih2hrnud.ReportView>(
        'report',
        'getReport',
        {'interviewId': interviewId},
      );

  /// Scores one answer. Safe to call again: a stored evaluation is returned
  /// as is, without another model call.
  _ida.Future<_inaxjncj.AnswerEvaluation> evaluateAnswer(
    int interviewId,
    int answerId,
  ) => caller.callServerEndpoint<_inaxjncj.AnswerEvaluation>(
    'report',
    'evaluateAnswer',
    {
      'interviewId': interviewId,
      'answerId': answerId,
    },
  );

  /// Builds the report from the evaluated answers (or returns the existing one).
  _ida.Future<_isfj20bx.InterviewReport> generateReport(int interviewId) =>
      caller.callServerEndpoint<_isfj20bx.InterviewReport>(
        'report',
        'generateReport',
        {'interviewId': interviewId},
      );
}

/// Resumes and job descriptions for the signed-in user. The user id always
/// comes from the session; a resume id that is not theirs behaves as missing.
/// {@category Endpoint}
class EndpointResume extends _isc.EndpointRef {
  EndpointResume(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'resume';

  /// Reads a PDF or DOCX (up to 2 MB), keeps only its text and analysis.
  _ida.Future<_i2laoxwu.ResumeView> uploadResume(
    String fileName,
    _idt.ByteData data,
  ) => caller.callServerEndpoint<_i2laoxwu.ResumeView>(
    'resume',
    'uploadResume',
    {
      'fileName': fileName,
      'data': data,
    },
  );

  _ida.Future<List<_i2laoxwu.ResumeView>> listResumes() =>
      caller.callServerEndpoint<List<_i2laoxwu.ResumeView>>(
        'resume',
        'listResumes',
        {},
      );

  _ida.Future<_i2laoxwu.ResumeView> getResume(int resumeId) =>
      caller.callServerEndpoint<_i2laoxwu.ResumeView>(
        'resume',
        'getResume',
        {'resumeId': resumeId},
      );

  /// Re-analyzes for a target role. [useAi] sends the resume text to the
  /// configured AI provider, so the app only sets it after the user agrees.
  _ida.Future<_i2laoxwu.ResumeView> analyzeResume({
    required int resumeId,
    String? targetRole,
    required bool useAi,
  }) => caller.callServerEndpoint<_i2laoxwu.ResumeView>(
    'resume',
    'analyzeResume',
    {
      'resumeId': resumeId,
      'targetRole': targetRole,
      'useAi': useAi,
    },
  );

  _ida.Future<void> deleteResume(int resumeId) =>
      caller.callServerEndpoint<void>(
        'resume',
        'deleteResume',
        {'resumeId': resumeId},
      );

  _ida.Future<_i2pwxlrg.JobDescriptionAnalysis> analyzeJobDescription({
    required String text,
    String? targetRole,
    int? resumeId,
  }) => caller.callServerEndpoint<_i2pwxlrg.JobDescriptionAnalysis>(
    'resume',
    'analyzeJobDescription',
    {
      'text': text,
      'targetRole': targetRole,
      'resumeId': resumeId,
    },
  );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointAdmin admin = EndpointAdmin(this);

  late final EndpointAi ai = EndpointAi(this);

  late final EndpointAnalytics analytics = EndpointAnalytics(this);

  late final EndpointCoach coach = EndpointCoach(this);

  late final EndpointCoding coding = EndpointCoding(this);

  late final EndpointDashboard dashboard = EndpointDashboard(this);

  late final EndpointDemo demo = EndpointDemo(this);

  late final EndpointHistory history = EndpointHistory(this);

  late final EndpointInterview interview = EndpointInterview(this);

  late final EndpointNotification notification = EndpointNotification(this);

  late final EndpointProfile profile = EndpointProfile(this);

  late final EndpointQuestionBank questionBank = EndpointQuestionBank(this);

  late final EndpointReport report = EndpointReport(this);

  late final EndpointResume resume = EndpointResume(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'admin': admin,
    'ai': ai,
    'analytics': analytics,
    'coach': coach,
    'coding': coding,
    'dashboard': dashboard,
    'demo': demo,
    'history': history,
    'interview': interview,
    'notification': notification,
    'profile': profile,
    'questionBank': questionBank,
    'report': report,
    'resume': resume,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
