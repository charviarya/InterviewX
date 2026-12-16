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
import 'package:interviewx_client/src/protocol/protocol.dart' as _i2oid16p;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Platform-wide figures for administrators. Counts and names of things only:
/// no answers, resume text, tokens or keys.
abstract class AdminOverview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AdminOverview._({
    required this.totalUsers,
    required this.newUsers7d,
    required this.adminCount,
    required this.activeUsers7d,
    required this.totalInterviews,
    required this.completedInterviews,
    required this.inProgressInterviews,
    required this.reportsCount,
    required this.answersEvaluated,
    required this.codingSubmissions,
    required this.aiRequests30d,
    required this.aiFailures30d,
    required this.aiPromptTokens30d,
    required this.aiCompletionTokens30d,
    this.aiAverageLatencyMs,
    required this.aiRequestsByTask,
    required this.activityByAction7d,
    required this.databaseOk,
    required this.databaseLatencyMs,
    required this.aiConfigured,
    this.aiProviderHost,
    this.aiModel,
    required this.codeExecutionConfigured,
    this.codeExecutionHost,
    required this.questionBankTotal,
    required this.questionBankActive,
    required this.serverTime,
  });

  factory AdminOverview({
    required int totalUsers,
    required int newUsers7d,
    required int adminCount,
    required int activeUsers7d,
    required int totalInterviews,
    required int completedInterviews,
    required int inProgressInterviews,
    required int reportsCount,
    required int answersEvaluated,
    required int codingSubmissions,
    required int aiRequests30d,
    required int aiFailures30d,
    required int aiPromptTokens30d,
    required int aiCompletionTokens30d,
    int? aiAverageLatencyMs,
    required Map<String, int> aiRequestsByTask,
    required Map<String, int> activityByAction7d,
    required bool databaseOk,
    required int databaseLatencyMs,
    required bool aiConfigured,
    String? aiProviderHost,
    String? aiModel,
    required bool codeExecutionConfigured,
    String? codeExecutionHost,
    required int questionBankTotal,
    required int questionBankActive,
    required DateTime serverTime,
  }) = _AdminOverviewImpl;

  factory AdminOverview.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminOverview(
      totalUsers: jsonSerialization['totalUsers'] as int,
      newUsers7d: jsonSerialization['newUsers7d'] as int,
      adminCount: jsonSerialization['adminCount'] as int,
      activeUsers7d: jsonSerialization['activeUsers7d'] as int,
      totalInterviews: jsonSerialization['totalInterviews'] as int,
      completedInterviews: jsonSerialization['completedInterviews'] as int,
      inProgressInterviews: jsonSerialization['inProgressInterviews'] as int,
      reportsCount: jsonSerialization['reportsCount'] as int,
      answersEvaluated: jsonSerialization['answersEvaluated'] as int,
      codingSubmissions: jsonSerialization['codingSubmissions'] as int,
      aiRequests30d: jsonSerialization['aiRequests30d'] as int,
      aiFailures30d: jsonSerialization['aiFailures30d'] as int,
      aiPromptTokens30d: jsonSerialization['aiPromptTokens30d'] as int,
      aiCompletionTokens30d: jsonSerialization['aiCompletionTokens30d'] as int,
      aiAverageLatencyMs: jsonSerialization['aiAverageLatencyMs'] as int?,
      aiRequestsByTask: _i2oid16p.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['aiRequestsByTask'],
      ),
      activityByAction7d: _i2oid16p.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['activityByAction7d'],
      ),
      databaseOk: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['databaseOk'],
      ),
      databaseLatencyMs: jsonSerialization['databaseLatencyMs'] as int,
      aiConfigured: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['aiConfigured'],
      ),
      aiProviderHost: jsonSerialization['aiProviderHost'] as String?,
      aiModel: jsonSerialization['aiModel'] as String?,
      codeExecutionConfigured: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['codeExecutionConfigured'],
      ),
      codeExecutionHost: jsonSerialization['codeExecutionHost'] as String?,
      questionBankTotal: jsonSerialization['questionBankTotal'] as int,
      questionBankActive: jsonSerialization['questionBankActive'] as int,
      serverTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['serverTime'],
      ),
    );
  }

  int totalUsers;

  int newUsers7d;

  int adminCount;

  int activeUsers7d;

  int totalInterviews;

  int completedInterviews;

  int inProgressInterviews;

  int reportsCount;

  int answersEvaluated;

  int codingSubmissions;

  int aiRequests30d;

  int aiFailures30d;

  int aiPromptTokens30d;

  int aiCompletionTokens30d;

  int? aiAverageLatencyMs;

  Map<String, int> aiRequestsByTask;

  Map<String, int> activityByAction7d;

  bool databaseOk;

  int databaseLatencyMs;

  bool aiConfigured;

  String? aiProviderHost;

  String? aiModel;

  bool codeExecutionConfigured;

  String? codeExecutionHost;

  int questionBankTotal;

  int questionBankActive;

  DateTime serverTime;

  /// Returns a shallow copy of this [AdminOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AdminOverview copyWith({
    int? totalUsers,
    int? newUsers7d,
    int? adminCount,
    int? activeUsers7d,
    int? totalInterviews,
    int? completedInterviews,
    int? inProgressInterviews,
    int? reportsCount,
    int? answersEvaluated,
    int? codingSubmissions,
    int? aiRequests30d,
    int? aiFailures30d,
    int? aiPromptTokens30d,
    int? aiCompletionTokens30d,
    int? aiAverageLatencyMs,
    Map<String, int>? aiRequestsByTask,
    Map<String, int>? activityByAction7d,
    bool? databaseOk,
    int? databaseLatencyMs,
    bool? aiConfigured,
    String? aiProviderHost,
    String? aiModel,
    bool? codeExecutionConfigured,
    String? codeExecutionHost,
    int? questionBankTotal,
    int? questionBankActive,
    DateTime? serverTime,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminOverview',
      'totalUsers': totalUsers,
      'newUsers7d': newUsers7d,
      'adminCount': adminCount,
      'activeUsers7d': activeUsers7d,
      'totalInterviews': totalInterviews,
      'completedInterviews': completedInterviews,
      'inProgressInterviews': inProgressInterviews,
      'reportsCount': reportsCount,
      'answersEvaluated': answersEvaluated,
      'codingSubmissions': codingSubmissions,
      'aiRequests30d': aiRequests30d,
      'aiFailures30d': aiFailures30d,
      'aiPromptTokens30d': aiPromptTokens30d,
      'aiCompletionTokens30d': aiCompletionTokens30d,
      if (aiAverageLatencyMs != null) 'aiAverageLatencyMs': aiAverageLatencyMs,
      'aiRequestsByTask': aiRequestsByTask.toJson(),
      'activityByAction7d': activityByAction7d.toJson(),
      'databaseOk': databaseOk,
      'databaseLatencyMs': databaseLatencyMs,
      'aiConfigured': aiConfigured,
      if (aiProviderHost != null) 'aiProviderHost': aiProviderHost,
      if (aiModel != null) 'aiModel': aiModel,
      'codeExecutionConfigured': codeExecutionConfigured,
      if (codeExecutionHost != null) 'codeExecutionHost': codeExecutionHost,
      'questionBankTotal': questionBankTotal,
      'questionBankActive': questionBankActive,
      'serverTime': serverTime.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminOverview',
      'totalUsers': totalUsers,
      'newUsers7d': newUsers7d,
      'adminCount': adminCount,
      'activeUsers7d': activeUsers7d,
      'totalInterviews': totalInterviews,
      'completedInterviews': completedInterviews,
      'inProgressInterviews': inProgressInterviews,
      'reportsCount': reportsCount,
      'answersEvaluated': answersEvaluated,
      'codingSubmissions': codingSubmissions,
      'aiRequests30d': aiRequests30d,
      'aiFailures30d': aiFailures30d,
      'aiPromptTokens30d': aiPromptTokens30d,
      'aiCompletionTokens30d': aiCompletionTokens30d,
      if (aiAverageLatencyMs != null) 'aiAverageLatencyMs': aiAverageLatencyMs,
      'aiRequestsByTask': aiRequestsByTask.toJson(),
      'activityByAction7d': activityByAction7d.toJson(),
      'databaseOk': databaseOk,
      'databaseLatencyMs': databaseLatencyMs,
      'aiConfigured': aiConfigured,
      if (aiProviderHost != null) 'aiProviderHost': aiProviderHost,
      if (aiModel != null) 'aiModel': aiModel,
      'codeExecutionConfigured': codeExecutionConfigured,
      if (codeExecutionHost != null) 'codeExecutionHost': codeExecutionHost,
      'questionBankTotal': questionBankTotal,
      'questionBankActive': questionBankActive,
      'serverTime': serverTime.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AdminOverviewImpl extends AdminOverview {
  _AdminOverviewImpl({
    required int totalUsers,
    required int newUsers7d,
    required int adminCount,
    required int activeUsers7d,
    required int totalInterviews,
    required int completedInterviews,
    required int inProgressInterviews,
    required int reportsCount,
    required int answersEvaluated,
    required int codingSubmissions,
    required int aiRequests30d,
    required int aiFailures30d,
    required int aiPromptTokens30d,
    required int aiCompletionTokens30d,
    int? aiAverageLatencyMs,
    required Map<String, int> aiRequestsByTask,
    required Map<String, int> activityByAction7d,
    required bool databaseOk,
    required int databaseLatencyMs,
    required bool aiConfigured,
    String? aiProviderHost,
    String? aiModel,
    required bool codeExecutionConfigured,
    String? codeExecutionHost,
    required int questionBankTotal,
    required int questionBankActive,
    required DateTime serverTime,
  }) : super._(
         totalUsers: totalUsers,
         newUsers7d: newUsers7d,
         adminCount: adminCount,
         activeUsers7d: activeUsers7d,
         totalInterviews: totalInterviews,
         completedInterviews: completedInterviews,
         inProgressInterviews: inProgressInterviews,
         reportsCount: reportsCount,
         answersEvaluated: answersEvaluated,
         codingSubmissions: codingSubmissions,
         aiRequests30d: aiRequests30d,
         aiFailures30d: aiFailures30d,
         aiPromptTokens30d: aiPromptTokens30d,
         aiCompletionTokens30d: aiCompletionTokens30d,
         aiAverageLatencyMs: aiAverageLatencyMs,
         aiRequestsByTask: aiRequestsByTask,
         activityByAction7d: activityByAction7d,
         databaseOk: databaseOk,
         databaseLatencyMs: databaseLatencyMs,
         aiConfigured: aiConfigured,
         aiProviderHost: aiProviderHost,
         aiModel: aiModel,
         codeExecutionConfigured: codeExecutionConfigured,
         codeExecutionHost: codeExecutionHost,
         questionBankTotal: questionBankTotal,
         questionBankActive: questionBankActive,
         serverTime: serverTime,
       );

  /// Returns a shallow copy of this [AdminOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AdminOverview copyWith({
    int? totalUsers,
    int? newUsers7d,
    int? adminCount,
    int? activeUsers7d,
    int? totalInterviews,
    int? completedInterviews,
    int? inProgressInterviews,
    int? reportsCount,
    int? answersEvaluated,
    int? codingSubmissions,
    int? aiRequests30d,
    int? aiFailures30d,
    int? aiPromptTokens30d,
    int? aiCompletionTokens30d,
    Object? aiAverageLatencyMs = _Undefined,
    Map<String, int>? aiRequestsByTask,
    Map<String, int>? activityByAction7d,
    bool? databaseOk,
    int? databaseLatencyMs,
    bool? aiConfigured,
    Object? aiProviderHost = _Undefined,
    Object? aiModel = _Undefined,
    bool? codeExecutionConfigured,
    Object? codeExecutionHost = _Undefined,
    int? questionBankTotal,
    int? questionBankActive,
    DateTime? serverTime,
  }) {
    return AdminOverview(
      totalUsers: totalUsers ?? this.totalUsers,
      newUsers7d: newUsers7d ?? this.newUsers7d,
      adminCount: adminCount ?? this.adminCount,
      activeUsers7d: activeUsers7d ?? this.activeUsers7d,
      totalInterviews: totalInterviews ?? this.totalInterviews,
      completedInterviews: completedInterviews ?? this.completedInterviews,
      inProgressInterviews: inProgressInterviews ?? this.inProgressInterviews,
      reportsCount: reportsCount ?? this.reportsCount,
      answersEvaluated: answersEvaluated ?? this.answersEvaluated,
      codingSubmissions: codingSubmissions ?? this.codingSubmissions,
      aiRequests30d: aiRequests30d ?? this.aiRequests30d,
      aiFailures30d: aiFailures30d ?? this.aiFailures30d,
      aiPromptTokens30d: aiPromptTokens30d ?? this.aiPromptTokens30d,
      aiCompletionTokens30d:
          aiCompletionTokens30d ?? this.aiCompletionTokens30d,
      aiAverageLatencyMs: aiAverageLatencyMs is int?
          ? aiAverageLatencyMs
          : this.aiAverageLatencyMs,
      aiRequestsByTask:
          aiRequestsByTask ??
          this.aiRequestsByTask.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      activityByAction7d:
          activityByAction7d ??
          this.activityByAction7d.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      databaseOk: databaseOk ?? this.databaseOk,
      databaseLatencyMs: databaseLatencyMs ?? this.databaseLatencyMs,
      aiConfigured: aiConfigured ?? this.aiConfigured,
      aiProviderHost: aiProviderHost is String?
          ? aiProviderHost
          : this.aiProviderHost,
      aiModel: aiModel is String? ? aiModel : this.aiModel,
      codeExecutionConfigured:
          codeExecutionConfigured ?? this.codeExecutionConfigured,
      codeExecutionHost: codeExecutionHost is String?
          ? codeExecutionHost
          : this.codeExecutionHost,
      questionBankTotal: questionBankTotal ?? this.questionBankTotal,
      questionBankActive: questionBankActive ?? this.questionBankActive,
      serverTime: serverTime ?? this.serverTime,
    );
  }
}
