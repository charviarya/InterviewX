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

/// Read-only account/session information for the Security settings page.
abstract class AccountInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AccountInfo._({
    required this.email,
    required this.role,
    required this.memberSince,
    required this.signInMethod,
    required this.tokenType,
    required this.hasProfilePicture,
  });

  factory AccountInfo({
    required String email,
    required _ifev4lwy.UserRole role,
    required DateTime memberSince,
    required String signInMethod,
    required String tokenType,
    required bool hasProfilePicture,
  }) = _AccountInfoImpl;

  factory AccountInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return AccountInfo(
      email: jsonSerialization['email'] as String,
      role: _ifev4lwy.UserRole.fromJson((jsonSerialization['role'] as String)),
      memberSince: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['memberSince'],
      ),
      signInMethod: jsonSerialization['signInMethod'] as String,
      tokenType: jsonSerialization['tokenType'] as String,
      hasProfilePicture: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasProfilePicture'],
      ),
    );
  }

  String email;

  _ifev4lwy.UserRole role;

  DateTime memberSince;

  String signInMethod;

  String tokenType;

  bool hasProfilePicture;

  /// Returns a shallow copy of this [AccountInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AccountInfo copyWith({
    String? email,
    _ifev4lwy.UserRole? role,
    DateTime? memberSince,
    String? signInMethod,
    String? tokenType,
    bool? hasProfilePicture,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AccountInfo',
      'email': email,
      'role': role.toJson(),
      'memberSince': memberSince.toJson(),
      'signInMethod': signInMethod,
      'tokenType': tokenType,
      'hasProfilePicture': hasProfilePicture,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AccountInfo',
      'email': email,
      'role': role.toJson(),
      'memberSince': memberSince.toJson(),
      'signInMethod': signInMethod,
      'tokenType': tokenType,
      'hasProfilePicture': hasProfilePicture,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AccountInfoImpl extends AccountInfo {
  _AccountInfoImpl({
    required String email,
    required _ifev4lwy.UserRole role,
    required DateTime memberSince,
    required String signInMethod,
    required String tokenType,
    required bool hasProfilePicture,
  }) : super._(
         email: email,
         role: role,
         memberSince: memberSince,
         signInMethod: signInMethod,
         tokenType: tokenType,
         hasProfilePicture: hasProfilePicture,
       );

  /// Returns a shallow copy of this [AccountInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AccountInfo copyWith({
    String? email,
    _ifev4lwy.UserRole? role,
    DateTime? memberSince,
    String? signInMethod,
    String? tokenType,
    bool? hasProfilePicture,
  }) {
    return AccountInfo(
      email: email ?? this.email,
      role: role ?? this.role,
      memberSince: memberSince ?? this.memberSince,
      signInMethod: signInMethod ?? this.signInMethod,
      tokenType: tokenType ?? this.tokenType,
      hasProfilePicture: hasProfilePicture ?? this.hasProfilePicture,
    );
  }
}
