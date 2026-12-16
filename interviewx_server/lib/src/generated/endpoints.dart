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
import 'dart:typed_data' as _idt;
import 'package:interviewx_server/src/generated/dto/interview_config.dart'
    as _imwyy30f;
import 'package:interviewx_server/src/generated/dto/profile_update_request.dart'
    as _ihjp8ef8;
import 'package:interviewx_server/src/generated/dto/settings_update_request.dart'
    as _i7art207;
import 'package:interviewx_server/src/generated/dto/skill_input.dart'
    as _id67s48p;
import 'package:interviewx_server/src/generated/enums/analytics_range.dart'
    as _i1g06m4t;
import 'package:interviewx_server/src/generated/enums/answer_input_mode.dart'
    as _is50h1it;
import 'package:interviewx_server/src/generated/enums/difficulty.dart'
    as _id4hqwdl;
import 'package:interviewx_server/src/generated/enums/history_sort.dart'
    as _igoykncj;
import 'package:interviewx_server/src/generated/enums/interview_type.dart'
    as _i63oynf2;
import 'package:interviewx_server/src/generated/enums/question_category.dart'
    as _i9x8d4fc;
import 'package:interviewx_server/src/generated/enums/session_status.dart'
    as _iw1ko89m;
import 'package:interviewx_server/src/generated/enums/user_role.dart'
    as _i97t138e;
import 'package:interviewx_server/src/generated/question_bank.dart'
    as _i00rhbns;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/admin_endpoint.dart' as _i5t1w2d2;
import '../endpoints/ai_endpoint.dart' as _igsjf4zh;
import '../endpoints/analytics_endpoint.dart' as _ibbhv9ku;
import '../endpoints/coach_endpoint.dart' as _ibrdr59a;
import '../endpoints/coding_endpoint.dart' as _ihs9snk3;
import '../endpoints/dashboard_endpoint.dart' as _ibmx856o;
import '../endpoints/demo_endpoint.dart' as _irow5ity;
import '../endpoints/history_endpoint.dart' as _inbipg11;
import '../endpoints/interview_endpoint.dart' as _ij6t2dmr;
import '../endpoints/notification_endpoint.dart' as _ihb11yhk;
import '../endpoints/profile_endpoint.dart' as _i2cx2pww;
import '../endpoints/question_bank_endpoint.dart' as _ibm6v8gu;
import '../endpoints/report_endpoint.dart' as _i90z2r7i;
import '../endpoints/resume_endpoint.dart' as _iqmuidee;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'admin': _i5t1w2d2.AdminEndpoint()
        ..initialize(
          server,
          'admin',
          null,
        ),
      'ai': _igsjf4zh.AiEndpoint()
        ..initialize(
          server,
          'ai',
          null,
        ),
      'analytics': _ibbhv9ku.AnalyticsEndpoint()
        ..initialize(
          server,
          'analytics',
          null,
        ),
      'coach': _ibrdr59a.CoachEndpoint()
        ..initialize(
          server,
          'coach',
          null,
        ),
      'coding': _ihs9snk3.CodingEndpoint()
        ..initialize(
          server,
          'coding',
          null,
        ),
      'dashboard': _ibmx856o.DashboardEndpoint()
        ..initialize(
          server,
          'dashboard',
          null,
        ),
      'demo': _irow5ity.DemoEndpoint()
        ..initialize(
          server,
          'demo',
          null,
        ),
      'history': _inbipg11.HistoryEndpoint()
        ..initialize(
          server,
          'history',
          null,
        ),
      'interview': _ij6t2dmr.InterviewEndpoint()
        ..initialize(
          server,
          'interview',
          null,
        ),
      'notification': _ihb11yhk.NotificationEndpoint()
        ..initialize(
          server,
          'notification',
          null,
        ),
      'profile': _i2cx2pww.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'questionBank': _ibm6v8gu.QuestionBankEndpoint()
        ..initialize(
          server,
          'questionBank',
          null,
        ),
      'report': _i90z2r7i.ReportEndpoint()
        ..initialize(
          server,
          'report',
          null,
        ),
      'resume': _iqmuidee.ResumeEndpoint()
        ..initialize(
          server,
          'resume',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['admin'] = _is.EndpointConnector(
      name: 'admin',
      endpoint: endpoints['admin']!,
      methodConnectors: {
        'countUsers': _is.MethodConnector(
          name: 'countUsers',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .countUsers(session),
        ),
        'getOverview': _is.MethodConnector(
          name: 'getOverview',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i5t1w2d2.AdminEndpoint)
                  .getOverview(session),
        ),
        'listUsers': _is.MethodConnector(
          name: 'listUsers',
          params: {
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).listUsers(
                    session,
                    search: params['search'],
                    offset: params['offset'],
                    limit: params['limit'],
                  ),
        ),
        'setUserRole': _is.MethodConnector(
          name: 'setUserRole',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<_i97t138e.UserRole>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).setUserRole(
                    session,
                    params['userId'],
                    params['role'],
                  ),
        ),
        'listReports': _is.MethodConnector(
          name: 'listReports',
          params: {
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).listReports(
                    session,
                    offset: params['offset'],
                    limit: params['limit'],
                  ),
        ),
        'deleteReport': _is.MethodConnector(
          name: 'deleteReport',
          params: {
            'interviewId': _is.ParameterDescription(
              name: 'interviewId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i5t1w2d2.AdminEndpoint).deleteReport(
                    session,
                    params['interviewId'],
                  ),
        ),
      },
    );
    connectors['ai'] = _is.EndpointConnector(
      name: 'ai',
      endpoint: endpoints['ai']!,
      methodConnectors: {
        'getStatus': _is.MethodConnector(
          name: 'getStatus',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ai'] as _igsjf4zh.AiEndpoint).getStatus(session),
        ),
      },
    );
    connectors['analytics'] = _is.EndpointConnector(
      name: 'analytics',
      endpoint: endpoints['analytics']!,
      methodConnectors: {
        'getAnalytics': _is.MethodConnector(
          name: 'getAnalytics',
          params: {
            'range': _is.ParameterDescription(
              name: 'range',
              type: _is.getType<_i1g06m4t.AnalyticsRange>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['analytics'] as _ibbhv9ku.AnalyticsEndpoint)
                  .getAnalytics(
                    session,
                    params['range'],
                  ),
        ),
      },
    );
    connectors['coach'] = _is.EndpointConnector(
      name: 'coach',
      endpoint: endpoints['coach']!,
      methodConnectors: {
        'getPlan': _is.MethodConnector(
          name: 'getPlan',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['coach'] as _ibrdr59a.CoachEndpoint)
                  .getPlan(session),
        ),
        'generateAiPlan': _is.MethodConnector(
          name: 'generateAiPlan',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['coach'] as _ibrdr59a.CoachEndpoint)
                  .generateAiPlan(session),
        ),
        'dismissRecommendation': _is.MethodConnector(
          name: 'dismissRecommendation',
          params: {
            'recommendationId': _is.ParameterDescription(
              name: 'recommendationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['coach'] as _ibrdr59a.CoachEndpoint)
                  .dismissRecommendation(
                    session,
                    params['recommendationId'],
                  ),
        ),
      },
    );
    connectors['coding'] = _is.EndpointConnector(
      name: 'coding',
      endpoint: endpoints['coding']!,
      methodConnectors: {
        'getStatus': _is.MethodConnector(
          name: 'getStatus',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['coding'] as _ihs9snk3.CodingEndpoint)
                  .getStatus(session),
        ),
        'listChallenges': _is.MethodConnector(
          name: 'listChallenges',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['coding'] as _ihs9snk3.CodingEndpoint)
                  .listChallenges(session),
        ),
        'getChallenge': _is.MethodConnector(
          name: 'getChallenge',
          params: {
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['coding'] as _ihs9snk3.CodingEndpoint)
                  .getChallenge(
                    session,
                    params['challengeId'],
                  ),
        ),
        'runCode': _is.MethodConnector(
          name: 'runCode',
          params: {
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'language': _is.ParameterDescription(
              name: 'language',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['coding'] as _ihs9snk3.CodingEndpoint).runCode(
                    session,
                    challengeId: params['challengeId'],
                    language: params['language'],
                    code: params['code'],
                  ),
        ),
        'submitCode': _is.MethodConnector(
          name: 'submitCode',
          params: {
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'language': _is.ParameterDescription(
              name: 'language',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['coding'] as _ihs9snk3.CodingEndpoint).submitCode(
                    session,
                    challengeId: params['challengeId'],
                    language: params['language'],
                    code: params['code'],
                  ),
        ),
        'getSubmissions': _is.MethodConnector(
          name: 'getSubmissions',
          params: {
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['coding'] as _ihs9snk3.CodingEndpoint)
                  .getSubmissions(
                    session,
                    params['challengeId'],
                  ),
        ),
      },
    );
    connectors['dashboard'] = _is.EndpointConnector(
      name: 'dashboard',
      endpoint: endpoints['dashboard']!,
      methodConnectors: {
        'getDashboard': _is.MethodConnector(
          name: 'getDashboard',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _ibmx856o.DashboardEndpoint)
                  .getDashboard(session),
        ),
      },
    );
    connectors['demo'] = _is.EndpointConnector(
      name: 'demo',
      endpoint: endpoints['demo']!,
      methodConnectors: {
        'isLoaded': _is.MethodConnector(
          name: 'isLoaded',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['demo'] as _irow5ity.DemoEndpoint).isLoaded(
                session,
              ),
        ),
        'loadDemoData': _is.MethodConnector(
          name: 'loadDemoData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['demo'] as _irow5ity.DemoEndpoint)
                  .loadDemoData(session),
        ),
        'removeDemoData': _is.MethodConnector(
          name: 'removeDemoData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['demo'] as _irow5ity.DemoEndpoint)
                  .removeDemoData(session),
        ),
      },
    );
    connectors['history'] = _is.EndpointConnector(
      name: 'history',
      endpoint: endpoints['history']!,
      methodConnectors: {
        'listInterviews': _is.MethodConnector(
          name: 'listInterviews',
          params: {
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<_i63oynf2.InterviewType?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_iw1ko89m.SessionStatus?>(),
              nullable: true,
            ),
            'difficulty': _is.ParameterDescription(
              name: 'difficulty',
              type: _is.getType<_id4hqwdl.Difficulty?>(),
              nullable: true,
            ),
            'sort': _is.ParameterDescription(
              name: 'sort',
              type: _is.getType<_igoykncj.HistorySort?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['history'] as _inbipg11.HistoryEndpoint)
                  .listInterviews(
                    session,
                    search: params['search'],
                    type: params['type'],
                    status: params['status'],
                    difficulty: params['difficulty'],
                    sort: params['sort'],
                    offset: params['offset'],
                    limit: params['limit'],
                  ),
        ),
        'deleteInterview': _is.MethodConnector(
          name: 'deleteInterview',
          params: {
            'interviewId': _is.ParameterDescription(
              name: 'interviewId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['history'] as _inbipg11.HistoryEndpoint)
                  .deleteInterview(
                    session,
                    params['interviewId'],
                  ),
        ),
      },
    );
    connectors['interview'] = _is.EndpointConnector(
      name: 'interview',
      endpoint: endpoints['interview']!,
      methodConnectors: {
        'createInterview': _is.MethodConnector(
          name: 'createInterview',
          params: {
            'config': _is.ParameterDescription(
              name: 'config',
              type: _is.getType<_imwyy30f.InterviewConfig>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['interview'] as _ij6t2dmr.InterviewEndpoint)
                  .createInterview(
                    session,
                    params['config'],
                  ),
        ),
        'getInterview': _is.MethodConnector(
          name: 'getInterview',
          params: {
            'interviewId': _is.ParameterDescription(
              name: 'interviewId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['interview'] as _ij6t2dmr.InterviewEndpoint)
                  .getInterview(
                    session,
                    params['interviewId'],
                  ),
        ),
        'getActiveInterview': _is.MethodConnector(
          name: 'getActiveInterview',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['interview'] as _ij6t2dmr.InterviewEndpoint)
                  .getActiveInterview(session),
        ),
        'submitAnswer': _is.MethodConnector(
          name: 'submitAnswer',
          params: {
            'interviewId': _is.ParameterDescription(
              name: 'interviewId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'questionId': _is.ParameterDescription(
              name: 'questionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'inputMode': _is.ParameterDescription(
              name: 'inputMode',
              type: _is.getType<_is50h1it.AnswerInputMode>(),
              nullable: false,
            ),
            'timeSpentSeconds': _is.ParameterDescription(
              name: 'timeSpentSeconds',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'elapsedSeconds': _is.ParameterDescription(
              name: 'elapsedSeconds',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['interview'] as _ij6t2dmr.InterviewEndpoint)
                  .submitAnswer(
                    session,
                    interviewId: params['interviewId'],
                    questionId: params['questionId'],
                    text: params['text'],
                    inputMode: params['inputMode'],
                    timeSpentSeconds: params['timeSpentSeconds'],
                    elapsedSeconds: params['elapsedSeconds'],
                  ),
        ),
        'skipQuestion': _is.MethodConnector(
          name: 'skipQuestion',
          params: {
            'interviewId': _is.ParameterDescription(
              name: 'interviewId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'questionId': _is.ParameterDescription(
              name: 'questionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'timeSpentSeconds': _is.ParameterDescription(
              name: 'timeSpentSeconds',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'elapsedSeconds': _is.ParameterDescription(
              name: 'elapsedSeconds',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['interview'] as _ij6t2dmr.InterviewEndpoint)
                  .skipQuestion(
                    session,
                    interviewId: params['interviewId'],
                    questionId: params['questionId'],
                    timeSpentSeconds: params['timeSpentSeconds'],
                    elapsedSeconds: params['elapsedSeconds'],
                  ),
        ),
        'saveProgress': _is.MethodConnector(
          name: 'saveProgress',
          params: {
            'interviewId': _is.ParameterDescription(
              name: 'interviewId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'elapsedSeconds': _is.ParameterDescription(
              name: 'elapsedSeconds',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['interview'] as _ij6t2dmr.InterviewEndpoint)
                  .saveProgress(
                    session,
                    params['interviewId'],
                    params['elapsedSeconds'],
                  ),
        ),
        'pauseInterview': _is.MethodConnector(
          name: 'pauseInterview',
          params: {
            'interviewId': _is.ParameterDescription(
              name: 'interviewId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'elapsedSeconds': _is.ParameterDescription(
              name: 'elapsedSeconds',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['interview'] as _ij6t2dmr.InterviewEndpoint)
                  .pauseInterview(
                    session,
                    params['interviewId'],
                    params['elapsedSeconds'],
                  ),
        ),
        'resumeInterview': _is.MethodConnector(
          name: 'resumeInterview',
          params: {
            'interviewId': _is.ParameterDescription(
              name: 'interviewId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['interview'] as _ij6t2dmr.InterviewEndpoint)
                  .resumeInterview(
                    session,
                    params['interviewId'],
                  ),
        ),
        'endInterview': _is.MethodConnector(
          name: 'endInterview',
          params: {
            'interviewId': _is.ParameterDescription(
              name: 'interviewId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'elapsedSeconds': _is.ParameterDescription(
              name: 'elapsedSeconds',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['interview'] as _ij6t2dmr.InterviewEndpoint)
                  .endInterview(
                    session,
                    params['interviewId'],
                    params['elapsedSeconds'],
                  ),
        ),
      },
    );
    connectors['notification'] = _is.EndpointConnector(
      name: 'notification',
      endpoint: endpoints['notification']!,
      methodConnectors: {
        'getUnreadCount': _is.MethodConnector(
          name: 'getUnreadCount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                      .getUnreadCount(session),
        ),
        'listNotifications': _is.MethodConnector(
          name: 'listNotifications',
          params: {
            'unreadOnly': _is.ParameterDescription(
              name: 'unreadOnly',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                      .listNotifications(
                        session,
                        unreadOnly: params['unreadOnly'],
                        offset: params['offset'],
                        limit: params['limit'],
                      ),
        ),
        'markRead': _is.MethodConnector(
          name: 'markRead',
          params: {
            'notificationId': _is.ParameterDescription(
              name: 'notificationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                      .markRead(
                        session,
                        params['notificationId'],
                      ),
        ),
        'markAllRead': _is.MethodConnector(
          name: 'markAllRead',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                      .markAllRead(session),
        ),
        'deleteNotification': _is.MethodConnector(
          name: 'deleteNotification',
          params: {
            'notificationId': _is.ParameterDescription(
              name: 'notificationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                      .deleteNotification(
                        session,
                        params['notificationId'],
                      ),
        ),
      },
    );
    connectors['profile'] = _is.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'getMyProfile': _is.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .getMyProfile(session),
        ),
        'updateProfile': _is.MethodConnector(
          name: 'updateProfile',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ihjp8ef8.ProfileUpdateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .updateProfile(
                    session,
                    params['request'],
                  ),
        ),
        'setSkills': _is.MethodConnector(
          name: 'setSkills',
          params: {
            'skills': _is.ParameterDescription(
              name: 'skills',
              type: _is.getType<List<_id67s48p.SkillInput>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['profile'] as _i2cx2pww.ProfileEndpoint).setSkills(
                    session,
                    params['skills'],
                  ),
        ),
        'updateSettings': _is.MethodConnector(
          name: 'updateSettings',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i7art207.SettingsUpdateRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .updateSettings(
                    session,
                    params['request'],
                  ),
        ),
        'uploadProfilePicture': _is.MethodConnector(
          name: 'uploadProfilePicture',
          params: {
            'imageData': _is.ParameterDescription(
              name: 'imageData',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .uploadProfilePicture(
                    session,
                    params['imageData'],
                  ),
        ),
        'removeProfilePicture': _is.MethodConnector(
          name: 'removeProfilePicture',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .removeProfilePicture(session),
        ),
        'getAccountInfo': _is.MethodConnector(
          name: 'getAccountInfo',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .getAccountInfo(session),
        ),
        'deleteMyAccount': _is.MethodConnector(
          name: 'deleteMyAccount',
          params: {
            'confirmation': _is.ParameterDescription(
              name: 'confirmation',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .deleteMyAccount(
                    session,
                    params['confirmation'],
                  ),
        ),
      },
    );
    connectors['questionBank'] = _is.EndpointConnector(
      name: 'questionBank',
      endpoint: endpoints['questionBank']!,
      methodConnectors: {
        'searchQuestions': _is.MethodConnector(
          name: 'searchQuestions',
          params: {
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_i9x8d4fc.QuestionCategory?>(),
              nullable: true,
            ),
            'difficulty': _is.ParameterDescription(
              name: 'difficulty',
              type: _is.getType<_id4hqwdl.Difficulty?>(),
              nullable: true,
            ),
            'subject': _is.ParameterDescription(
              name: 'subject',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'bookmarkedOnly': _is.ParameterDescription(
              name: 'bookmarkedOnly',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['questionBank'] as _ibm6v8gu.QuestionBankEndpoint)
                      .searchQuestions(
                        session,
                        text: params['text'],
                        category: params['category'],
                        difficulty: params['difficulty'],
                        subject: params['subject'],
                        bookmarkedOnly: params['bookmarkedOnly'],
                        offset: params['offset'],
                        limit: params['limit'],
                      ),
        ),
        'getQuestion': _is.MethodConnector(
          name: 'getQuestion',
          params: {
            'questionId': _is.ParameterDescription(
              name: 'questionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['questionBank'] as _ibm6v8gu.QuestionBankEndpoint)
                      .getQuestion(
                        session,
                        params['questionId'],
                      ),
        ),
        'toggleBookmark': _is.MethodConnector(
          name: 'toggleBookmark',
          params: {
            'questionId': _is.ParameterDescription(
              name: 'questionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['questionBank'] as _ibm6v8gu.QuestionBankEndpoint)
                      .toggleBookmark(
                        session,
                        params['questionId'],
                      ),
        ),
        'adminListQuestions': _is.MethodConnector(
          name: 'adminListQuestions',
          params: {
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'includeInactive': _is.ParameterDescription(
              name: 'includeInactive',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['questionBank'] as _ibm6v8gu.QuestionBankEndpoint)
                      .adminListQuestions(
                        session,
                        text: params['text'],
                        includeInactive: params['includeInactive'],
                        offset: params['offset'],
                        limit: params['limit'],
                      ),
        ),
        'adminSaveQuestion': _is.MethodConnector(
          name: 'adminSaveQuestion',
          params: {
            'question': _is.ParameterDescription(
              name: 'question',
              type: _is.getType<_i00rhbns.QuestionBank>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['questionBank'] as _ibm6v8gu.QuestionBankEndpoint)
                      .adminSaveQuestion(
                        session,
                        params['question'],
                      ),
        ),
        'adminDeleteQuestion': _is.MethodConnector(
          name: 'adminDeleteQuestion',
          params: {
            'questionId': _is.ParameterDescription(
              name: 'questionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['questionBank'] as _ibm6v8gu.QuestionBankEndpoint)
                      .adminDeleteQuestion(
                        session,
                        params['questionId'],
                      ),
        ),
      },
    );
    connectors['report'] = _is.EndpointConnector(
      name: 'report',
      endpoint: endpoints['report']!,
      methodConnectors: {
        'getReport': _is.MethodConnector(
          name: 'getReport',
          params: {
            'interviewId': _is.ParameterDescription(
              name: 'interviewId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['report'] as _i90z2r7i.ReportEndpoint).getReport(
                    session,
                    params['interviewId'],
                  ),
        ),
        'evaluateAnswer': _is.MethodConnector(
          name: 'evaluateAnswer',
          params: {
            'interviewId': _is.ParameterDescription(
              name: 'interviewId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'answerId': _is.ParameterDescription(
              name: 'answerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .evaluateAnswer(
                    session,
                    params['interviewId'],
                    params['answerId'],
                  ),
        ),
        'generateReport': _is.MethodConnector(
          name: 'generateReport',
          params: {
            'interviewId': _is.ParameterDescription(
              name: 'interviewId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .generateReport(
                    session,
                    params['interviewId'],
                  ),
        ),
      },
    );
    connectors['resume'] = _is.EndpointConnector(
      name: 'resume',
      endpoint: endpoints['resume']!,
      methodConnectors: {
        'uploadResume': _is.MethodConnector(
          name: 'uploadResume',
          params: {
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'data': _is.ParameterDescription(
              name: 'data',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['resume'] as _iqmuidee.ResumeEndpoint)
                  .uploadResume(
                    session,
                    params['fileName'],
                    params['data'],
                  ),
        ),
        'listResumes': _is.MethodConnector(
          name: 'listResumes',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['resume'] as _iqmuidee.ResumeEndpoint)
                  .listResumes(session),
        ),
        'getResume': _is.MethodConnector(
          name: 'getResume',
          params: {
            'resumeId': _is.ParameterDescription(
              name: 'resumeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['resume'] as _iqmuidee.ResumeEndpoint).getResume(
                    session,
                    params['resumeId'],
                  ),
        ),
        'analyzeResume': _is.MethodConnector(
          name: 'analyzeResume',
          params: {
            'resumeId': _is.ParameterDescription(
              name: 'resumeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'targetRole': _is.ParameterDescription(
              name: 'targetRole',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'useAi': _is.ParameterDescription(
              name: 'useAi',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['resume'] as _iqmuidee.ResumeEndpoint)
                  .analyzeResume(
                    session,
                    resumeId: params['resumeId'],
                    targetRole: params['targetRole'],
                    useAi: params['useAi'],
                  ),
        ),
        'deleteResume': _is.MethodConnector(
          name: 'deleteResume',
          params: {
            'resumeId': _is.ParameterDescription(
              name: 'resumeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['resume'] as _iqmuidee.ResumeEndpoint)
                  .deleteResume(
                    session,
                    params['resumeId'],
                  ),
        ),
        'analyzeJobDescription': _is.MethodConnector(
          name: 'analyzeJobDescription',
          params: {
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'targetRole': _is.ParameterDescription(
              name: 'targetRole',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'resumeId': _is.ParameterDescription(
              name: 'resumeId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['resume'] as _iqmuidee.ResumeEndpoint)
                  .analyzeJobDescription(
                    session,
                    text: params['text'],
                    targetRole: params['targetRole'],
                    resumeId: params['resumeId'],
                  ),
        ),
      },
    );
  }
}
