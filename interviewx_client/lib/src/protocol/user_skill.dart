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
import 'enums/difficulty.dart' as _itkyyl7m;

abstract class UserSkill
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserSkill._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.name,
    _itkyyl7m.Difficulty? level,
    DateTime? createdAt,
  }) : level = level ?? _itkyyl7m.Difficulty.beginner,
       createdAt = createdAt ?? DateTime.now();

  factory UserSkill({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String name,
    _itkyyl7m.Difficulty? level,
    DateTime? createdAt,
  }) = _UserSkillImpl;

  factory UserSkill.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserSkill(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      name: jsonSerialization['name'] as String,
      level: jsonSerialization['level'] == null
          ? null
          : _itkyyl7m.Difficulty.fromJson(
              (jsonSerialization['level'] as String),
            ),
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

  String name;

  _itkyyl7m.Difficulty level;

  DateTime createdAt;

  /// Returns a shallow copy of this [UserSkill]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserSkill copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedUserSkill$authUser(),
    String? name,
    _itkyyl7m.Difficulty? level,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserSkill',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'name': name,
      'level': level.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserSkill',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'name': name,
      'level': level.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedUserSkill$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedUserSkill$authUser();
}

class _UserSkillImpl extends UserSkill {
  _UserSkillImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String name,
    _itkyyl7m.Difficulty? level,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         name: name,
         level: level,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [UserSkill]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserSkill copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedUserSkill$authUser(),
    String? name,
    _itkyyl7m.Difficulty? level,
    DateTime? createdAt,
  }) {
    return UserSkill(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      name: name ?? this.name,
      level: level ?? this.level,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
