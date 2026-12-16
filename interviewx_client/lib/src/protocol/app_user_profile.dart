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
import 'enums/experience_level.dart' as _is783gn9;
import 'enums/user_role.dart' as _iez5w9yk;

/// Application profile of a signed-in user (separate from Serverpod's auth profile).
abstract class AppUserProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppUserProfile._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.fullName,
    required this.email,
    this.imageUrl,
    this.education,
    this.experienceLevel,
    this.targetRole,
    required this.careerInterests,
    _iez5w9yk.UserRole? role,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : role = role ?? _iez5w9yk.UserRole.user,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory AppUserProfile({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String fullName,
    required String email,
    String? imageUrl,
    String? education,
    _is783gn9.ExperienceLevel? experienceLevel,
    String? targetRole,
    required List<String> careerInterests,
    _iez5w9yk.UserRole? role,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _AppUserProfileImpl;

  factory AppUserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppUserProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      education: jsonSerialization['education'] as String?,
      experienceLevel: jsonSerialization['experienceLevel'] == null
          ? null
          : _is783gn9.ExperienceLevel.fromJson(
              (jsonSerialization['experienceLevel'] as String),
            ),
      targetRole: jsonSerialization['targetRole'] as String?,
      careerInterests: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['careerInterests'],
      ),
      role: jsonSerialization['role'] == null
          ? null
          : _iez5w9yk.UserRole.fromJson((jsonSerialization['role'] as String)),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  _iacc.AuthUser? authUser;

  String fullName;

  String email;

  String? imageUrl;

  String? education;

  _is783gn9.ExperienceLevel? experienceLevel;

  String? targetRole;

  List<String> careerInterests;

  _iez5w9yk.UserRole role;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [AppUserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppUserProfile copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedAppUserProfile$authUser(),
    String? fullName,
    String? email,
    String? imageUrl,
    String? education,
    _is783gn9.ExperienceLevel? experienceLevel,
    String? targetRole,
    List<String>? careerInterests,
    _iez5w9yk.UserRole? role,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppUserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'email': email,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (education != null) 'education': education,
      if (experienceLevel != null) 'experienceLevel': experienceLevel?.toJson(),
      if (targetRole != null) 'targetRole': targetRole,
      'careerInterests': careerInterests.toJson(),
      'role': role.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppUserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'email': email,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (education != null) 'education': education,
      if (experienceLevel != null) 'experienceLevel': experienceLevel?.toJson(),
      if (targetRole != null) 'targetRole': targetRole,
      'careerInterests': careerInterests.toJson(),
      'role': role.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedAppUserProfile$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedAppUserProfile$authUser();
}

class _AppUserProfileImpl extends AppUserProfile {
  _AppUserProfileImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String fullName,
    required String email,
    String? imageUrl,
    String? education,
    _is783gn9.ExperienceLevel? experienceLevel,
    String? targetRole,
    required List<String> careerInterests,
    _iez5w9yk.UserRole? role,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         fullName: fullName,
         email: email,
         imageUrl: imageUrl,
         education: education,
         experienceLevel: experienceLevel,
         targetRole: targetRole,
         careerInterests: careerInterests,
         role: role,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [AppUserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppUserProfile copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedAppUserProfile$authUser(),
    String? fullName,
    String? email,
    Object? imageUrl = _Undefined,
    Object? education = _Undefined,
    Object? experienceLevel = _Undefined,
    Object? targetRole = _Undefined,
    List<String>? careerInterests,
    _iez5w9yk.UserRole? role,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AppUserProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      education: education is String? ? education : this.education,
      experienceLevel: experienceLevel is _is783gn9.ExperienceLevel?
          ? experienceLevel
          : this.experienceLevel,
      targetRole: targetRole is String? ? targetRole : this.targetRole,
      careerInterests:
          careerInterests ?? this.careerInterests.map((e0) => e0).toList(),
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
