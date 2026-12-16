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
import 'coding_challenge.dart' as _iwux8vo8;
import 'enums/execution_mode.dart' as _iowv47ym;
import 'enums/submission_status.dart' as _iw6m0r5b;

abstract class CodingSubmission
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CodingSubmission._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.challengeId,
    this.challenge,
    required this.language,
    required this.code,
    required this.status,
    required this.executionMode,
    int? passedCount,
    int? totalCount,
    this.runtimeMs,
    this.output,
    this.errorMessage,
    DateTime? createdAt,
  }) : passedCount = passedCount ?? 0,
       totalCount = totalCount ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory CodingSubmission({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int challengeId,
    _iwux8vo8.CodingChallenge? challenge,
    required String language,
    required String code,
    required _iw6m0r5b.SubmissionStatus status,
    required _iowv47ym.ExecutionMode executionMode,
    int? passedCount,
    int? totalCount,
    int? runtimeMs,
    String? output,
    String? errorMessage,
    DateTime? createdAt,
  }) = _CodingSubmissionImpl;

  factory CodingSubmission.fromJson(Map<String, dynamic> jsonSerialization) {
    return CodingSubmission(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      challengeId: jsonSerialization['challengeId'] as int,
      challenge: jsonSerialization['challenge'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_iwux8vo8.CodingChallenge>(
              jsonSerialization['challenge'],
            ),
      language: jsonSerialization['language'] as String,
      code: jsonSerialization['code'] as String,
      status: _iw6m0r5b.SubmissionStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      executionMode: _iowv47ym.ExecutionMode.fromJson(
        (jsonSerialization['executionMode'] as String),
      ),
      passedCount: jsonSerialization['passedCount'] as int?,
      totalCount: jsonSerialization['totalCount'] as int?,
      runtimeMs: jsonSerialization['runtimeMs'] as int?,
      output: jsonSerialization['output'] as String?,
      errorMessage: jsonSerialization['errorMessage'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  _iacc.AuthUser? authUser;

  int challengeId;

  _iwux8vo8.CodingChallenge? challenge;

  String language;

  String code;

  _iw6m0r5b.SubmissionStatus status;

  _iowv47ym.ExecutionMode executionMode;

  int passedCount;

  int totalCount;

  int? runtimeMs;

  String? output;

  String? errorMessage;

  DateTime createdAt;

  /// Returns a shallow copy of this [CodingSubmission]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CodingSubmission copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedCodingSubmission$authUser(),
    int? challengeId,
    _iwux8vo8.CodingChallenge? challenge =
        const _UndefinedCodingSubmission$challenge(),
    String? language,
    String? code,
    _iw6m0r5b.SubmissionStatus? status,
    _iowv47ym.ExecutionMode? executionMode,
    int? passedCount,
    int? totalCount,
    int? runtimeMs,
    String? output,
    String? errorMessage,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CodingSubmission',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'challengeId': challengeId,
      if (challenge != null) 'challenge': challenge?.toJson(),
      'language': language,
      'code': code,
      'status': status.toJson(),
      'executionMode': executionMode.toJson(),
      'passedCount': passedCount,
      'totalCount': totalCount,
      if (runtimeMs != null) 'runtimeMs': runtimeMs,
      if (output != null) 'output': output,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CodingSubmission',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'challengeId': challengeId,
      if (challenge != null) 'challenge': challenge?.toJsonForProtocol(),
      'language': language,
      'code': code,
      'status': status.toJson(),
      'executionMode': executionMode.toJson(),
      'passedCount': passedCount,
      'totalCount': totalCount,
      if (runtimeMs != null) 'runtimeMs': runtimeMs,
      if (output != null) 'output': output,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedCodingSubmission$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedCodingSubmission$authUser();
}

class _UndefinedCodingSubmission$challenge extends _isc.UndefinedSentinel
    implements _iwux8vo8.CodingChallenge {
  const _UndefinedCodingSubmission$challenge();
}

class _CodingSubmissionImpl extends CodingSubmission {
  _CodingSubmissionImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int challengeId,
    _iwux8vo8.CodingChallenge? challenge,
    required String language,
    required String code,
    required _iw6m0r5b.SubmissionStatus status,
    required _iowv47ym.ExecutionMode executionMode,
    int? passedCount,
    int? totalCount,
    int? runtimeMs,
    String? output,
    String? errorMessage,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         challengeId: challengeId,
         challenge: challenge,
         language: language,
         code: code,
         status: status,
         executionMode: executionMode,
         passedCount: passedCount,
         totalCount: totalCount,
         runtimeMs: runtimeMs,
         output: output,
         errorMessage: errorMessage,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CodingSubmission]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CodingSubmission copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedCodingSubmission$authUser(),
    int? challengeId,
    _iwux8vo8.CodingChallenge? challenge =
        const _UndefinedCodingSubmission$challenge(),
    String? language,
    String? code,
    _iw6m0r5b.SubmissionStatus? status,
    _iowv47ym.ExecutionMode? executionMode,
    int? passedCount,
    int? totalCount,
    Object? runtimeMs = _Undefined,
    Object? output = _Undefined,
    Object? errorMessage = _Undefined,
    DateTime? createdAt,
  }) {
    return CodingSubmission(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      challengeId: challengeId ?? this.challengeId,
      challenge: challenge is _isc.UndefinedSentinel
          ? this.challenge?.copyWith()
          : challenge,
      language: language ?? this.language,
      code: code ?? this.code,
      status: status ?? this.status,
      executionMode: executionMode ?? this.executionMode,
      passedCount: passedCount ?? this.passedCount,
      totalCount: totalCount ?? this.totalCount,
      runtimeMs: runtimeMs is int? ? runtimeMs : this.runtimeMs,
      output: output is String? ? output : this.output,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
