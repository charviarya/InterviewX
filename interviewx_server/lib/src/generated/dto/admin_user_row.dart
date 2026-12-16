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
import 'package:serverpod/serverpod.dart' as _is;
import '../enums/user_role.dart' as _ifev4lwy;

/// One account as an administrator sees it: profile basics and counts only.
abstract class AdminUserRow
    implements _is.SerializableModel, _is.ProtocolSerialization {
  AdminUserRow._({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.role,
    required this.createdAt,
    required this.interviewCount,
    this.lastInterviewAt,
  });

  factory AdminUserRow({
    required _is.UuidValue userId,
    required String fullName,
    required String email,
    required _ifev4lwy.UserRole role,
    required DateTime createdAt,
    required int interviewCount,
    DateTime? lastInterviewAt,
  }) = _AdminUserRowImpl;

  factory AdminUserRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminUserRow(
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      role: _ifev4lwy.UserRole.fromJson((jsonSerialization['role'] as String)),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      interviewCount: jsonSerialization['interviewCount'] as int,
      lastInterviewAt: jsonSerialization['lastInterviewAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastInterviewAt'],
            ),
    );
  }

  _is.UuidValue userId;

  String fullName;

  String email;

  _ifev4lwy.UserRole role;

  DateTime createdAt;

  int interviewCount;

  DateTime? lastInterviewAt;

  /// Returns a shallow copy of this [AdminUserRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AdminUserRow copyWith({
    _is.UuidValue? userId,
    String? fullName,
    String? email,
    _ifev4lwy.UserRole? role,
    DateTime? createdAt,
    int? interviewCount,
    DateTime? lastInterviewAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminUserRow',
      'userId': userId.toJson(),
      'fullName': fullName,
      'email': email,
      'role': role.toJson(),
      'createdAt': createdAt.toJson(),
      'interviewCount': interviewCount,
      if (lastInterviewAt != null) 'lastInterviewAt': lastInterviewAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminUserRow',
      'userId': userId.toJson(),
      'fullName': fullName,
      'email': email,
      'role': role.toJson(),
      'createdAt': createdAt.toJson(),
      'interviewCount': interviewCount,
      if (lastInterviewAt != null) 'lastInterviewAt': lastInterviewAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _AdminUserRowImpl extends AdminUserRow {
  _AdminUserRowImpl({
    required _is.UuidValue userId,
    required String fullName,
    required String email,
    required _ifev4lwy.UserRole role,
    required DateTime createdAt,
    required int interviewCount,
    DateTime? lastInterviewAt,
  }) : super._(
         userId: userId,
         fullName: fullName,
         email: email,
         role: role,
         createdAt: createdAt,
         interviewCount: interviewCount,
         lastInterviewAt: lastInterviewAt,
       );

  /// Returns a shallow copy of this [AdminUserRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AdminUserRow copyWith({
    _is.UuidValue? userId,
    String? fullName,
    String? email,
    _ifev4lwy.UserRole? role,
    DateTime? createdAt,
    int? interviewCount,
    DateTime? lastInterviewAt = const _is.$UndefinedDateTime(),
  }) {
    return AdminUserRow(
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      interviewCount: interviewCount ?? this.interviewCount,
      lastInterviewAt: lastInterviewAt is _is.UndefinedSentinel
          ? this.lastInterviewAt
          : lastInterviewAt,
    );
  }
}
