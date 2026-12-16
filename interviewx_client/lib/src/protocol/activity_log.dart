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

/// Audit trail. Never stores passwords, tokens, API keys or resume text.
abstract class ActivityLog
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ActivityLog._({
    this.id,
    this.authUserId,
    this.authUser,
    required this.action,
    this.entityType,
    this.entityId,
    this.details,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ActivityLog({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser,
    required String action,
    String? entityType,
    int? entityId,
    String? details,
    DateTime? createdAt,
  }) = _ActivityLogImpl;

  factory ActivityLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActivityLog(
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
      action: jsonSerialization['action'] as String,
      entityType: jsonSerialization['entityType'] as String?,
      entityId: jsonSerialization['entityId'] as int?,
      details: jsonSerialization['details'] as String?,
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

  String action;

  String? entityType;

  int? entityId;

  String? details;

  DateTime createdAt;

  /// Returns a shallow copy of this [ActivityLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ActivityLog copyWith({
    int? id,
    _isc.UuidValue? authUserId = const _isc.$UndefinedUuidValue(),
    _iacc.AuthUser? authUser = const _UndefinedActivityLog$authUser(),
    String? action,
    String? entityType,
    int? entityId,
    String? details,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActivityLog',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'action': action,
      if (entityType != null) 'entityType': entityType,
      if (entityId != null) 'entityId': entityId,
      if (details != null) 'details': details,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActivityLog',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'action': action,
      if (entityType != null) 'entityType': entityType,
      if (entityId != null) 'entityId': entityId,
      if (details != null) 'details': details,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedActivityLog$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedActivityLog$authUser();
}

class _ActivityLogImpl extends ActivityLog {
  _ActivityLogImpl({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser,
    required String action,
    String? entityType,
    int? entityId,
    String? details,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         action: action,
         entityType: entityType,
         entityId: entityId,
         details: details,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ActivityLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ActivityLog copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId = const _isc.$UndefinedUuidValue(),
    _iacc.AuthUser? authUser = const _UndefinedActivityLog$authUser(),
    String? action,
    Object? entityType = _Undefined,
    Object? entityId = _Undefined,
    Object? details = _Undefined,
    DateTime? createdAt,
  }) {
    return ActivityLog(
      id: id is int? ? id : this.id,
      authUserId: authUserId is _isc.UndefinedSentinel
          ? this.authUserId
          : authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      action: action ?? this.action,
      entityType: entityType is String? ? entityType : this.entityType,
      entityId: entityId is int? ? entityId : this.entityId,
      details: details is String? ? details : this.details,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
