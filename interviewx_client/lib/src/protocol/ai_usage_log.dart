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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'enums/ai_task.dart' as _icvu4qwl;

abstract class AiUsageLog
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AiUsageLog._({
    this.id,
    this.authUserId,
    this.authUser,
    required this.task,
    required this.model,
    int? promptTokens,
    int? completionTokens,
    int? latencyMs,
    required this.success,
    this.errorCode,
    DateTime? createdAt,
  }) : promptTokens = promptTokens ?? 0,
       completionTokens = completionTokens ?? 0,
       latencyMs = latencyMs ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory AiUsageLog({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser,
    required _icvu4qwl.AiTask task,
    required String model,
    int? promptTokens,
    int? completionTokens,
    int? latencyMs,
    required bool success,
    String? errorCode,
    DateTime? createdAt,
  }) = _AiUsageLogImpl;

  factory AiUsageLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return AiUsageLog(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['authUserId'],
            ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      task: _icvu4qwl.AiTask.fromJson((jsonSerialization['task'] as String)),
      model: jsonSerialization['model'] as String,
      promptTokens: jsonSerialization['promptTokens'] as int?,
      completionTokens: jsonSerialization['completionTokens'] as int?,
      latencyMs: jsonSerialization['latencyMs'] as int?,
      success: _isc.BoolJsonExtension.fromJson(jsonSerialization['success']),
      errorCode: jsonSerialization['errorCode'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue? authUserId;

  _iacc.AuthUser? authUser;

  _icvu4qwl.AiTask task;

  String model;

  int promptTokens;

  int completionTokens;

  int latencyMs;

  bool success;

  String? errorCode;

  DateTime createdAt;

  /// Returns a shallow copy of this [AiUsageLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AiUsageLog copyWith({
    int? id,
    _isc.UuidValue? authUserId = const _isc.$UndefinedUuidValue(),
    _iacc.AuthUser? authUser = const _UndefinedAiUsageLog$authUser(),
    _icvu4qwl.AiTask? task,
    String? model,
    int? promptTokens,
    int? completionTokens,
    int? latencyMs,
    bool? success,
    String? errorCode,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AiUsageLog',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'task': task.toJson(),
      'model': model,
      'promptTokens': promptTokens,
      'completionTokens': completionTokens,
      'latencyMs': latencyMs,
      'success': success,
      if (errorCode != null) 'errorCode': errorCode,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AiUsageLog',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'task': task.toJson(),
      'model': model,
      'promptTokens': promptTokens,
      'completionTokens': completionTokens,
      'latencyMs': latencyMs,
      'success': success,
      if (errorCode != null) 'errorCode': errorCode,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedAiUsageLog$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedAiUsageLog$authUser();
}

class _AiUsageLogImpl extends AiUsageLog {
  _AiUsageLogImpl({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser,
    required _icvu4qwl.AiTask task,
    required String model,
    int? promptTokens,
    int? completionTokens,
    int? latencyMs,
    required bool success,
    String? errorCode,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         task: task,
         model: model,
         promptTokens: promptTokens,
         completionTokens: completionTokens,
         latencyMs: latencyMs,
         success: success,
         errorCode: errorCode,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AiUsageLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AiUsageLog copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId = const _isc.$UndefinedUuidValue(),
    _iacc.AuthUser? authUser = const _UndefinedAiUsageLog$authUser(),
    _icvu4qwl.AiTask? task,
    String? model,
    int? promptTokens,
    int? completionTokens,
    int? latencyMs,
    bool? success,
    Object? errorCode = _Undefined,
    DateTime? createdAt,
  }) {
    return AiUsageLog(
      id: id is int? ? id : this.id,
      authUserId: authUserId is _isc.UndefinedSentinel
          ? this.authUserId
          : authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      task: task ?? this.task,
      model: model ?? this.model,
      promptTokens: promptTokens ?? this.promptTokens,
      completionTokens: completionTokens ?? this.completionTokens,
      latencyMs: latencyMs ?? this.latencyMs,
      success: success ?? this.success,
      errorCode: errorCode is String? ? errorCode : this.errorCode,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
