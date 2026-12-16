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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../enums/user_role.dart' as _ifev4lwy;

/// One account as an administrator sees it: profile basics and counts only.
abstract class AdminUserRow
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue userId,
    required String fullName,
    required String email,
    required _ifev4lwy.UserRole role,
    required DateTime createdAt,
    required int interviewCount,
    DateTime? lastInterviewAt,
  }) = _AdminUserRowImpl;

  factory AdminUserRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminUserRow(
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      role: _ifev4lwy.UserRole.fromJson((jsonSerialization['role'] as String)),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      interviewCount: jsonSerialization['interviewCount'] as int,
      lastInterviewAt: jsonSerialization['lastInterviewAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastInterviewAt'],
            ),
    );
  }

  _isc.UuidValue userId;

  String fullName;

  String email;

  _ifev4lwy.UserRole role;

  DateTime createdAt;

  int interviewCount;

  DateTime? lastInterviewAt;

  /// Returns a shallow copy of this [AdminUserRow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AdminUserRow copyWith({
    _isc.UuidValue? userId,
    String? fullName,
    String? email,
    _ifev4lwy.UserRole? role,
    DateTime? createdAt,
    int? interviewCount,
    DateTime? lastInterviewAt = const _isc.$UndefinedDateTime(),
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
    return _isc.SerializationManager.encode(this);
  }
}

class _AdminUserRowImpl extends AdminUserRow {
  _AdminUserRowImpl({
    required _isc.UuidValue userId,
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
  @_isc.useResult
  @override
  AdminUserRow copyWith({
    _isc.UuidValue? userId,
    String? fullName,
    String? email,
    _ifev4lwy.UserRole? role,
    DateTime? createdAt,
    int? interviewCount,
    DateTime? lastInterviewAt = const _isc.$UndefinedDateTime(),
  }) {
    return AdminUserRow(
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      interviewCount: interviewCount ?? this.interviewCount,
      lastInterviewAt: lastInterviewAt is _isc.UndefinedSentinel
          ? this.lastInterviewAt
          : lastInterviewAt,
    );
  }
}
