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
import '../enums/experience_level.dart' as _irkltota;

/// Fields a user may change on their own profile. Role and ids are never accepted.
abstract class ProfileUpdateRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProfileUpdateRequest._({
    required this.fullName,
    this.education,
    this.experienceLevel,
    this.targetRole,
    required this.careerInterests,
  });

  factory ProfileUpdateRequest({
    required String fullName,
    String? education,
    _irkltota.ExperienceLevel? experienceLevel,
    String? targetRole,
    required List<String> careerInterests,
  }) = _ProfileUpdateRequestImpl;

  factory ProfileUpdateRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ProfileUpdateRequest(
      fullName: jsonSerialization['fullName'] as String,
      education: jsonSerialization['education'] as String?,
      experienceLevel: jsonSerialization['experienceLevel'] == null
          ? null
          : _irkltota.ExperienceLevel.fromJson(
              (jsonSerialization['experienceLevel'] as String),
            ),
      targetRole: jsonSerialization['targetRole'] as String?,
      careerInterests: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['careerInterests'],
      ),
    );
  }

  String fullName;

  String? education;

  _irkltota.ExperienceLevel? experienceLevel;

  String? targetRole;

  List<String> careerInterests;

  /// Returns a shallow copy of this [ProfileUpdateRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProfileUpdateRequest copyWith({
    String? fullName,
    String? education,
    _irkltota.ExperienceLevel? experienceLevel,
    String? targetRole,
    List<String>? careerInterests,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfileUpdateRequest',
      'fullName': fullName,
      if (education != null) 'education': education,
      if (experienceLevel != null) 'experienceLevel': experienceLevel?.toJson(),
      if (targetRole != null) 'targetRole': targetRole,
      'careerInterests': careerInterests.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfileUpdateRequest',
      'fullName': fullName,
      if (education != null) 'education': education,
      if (experienceLevel != null) 'experienceLevel': experienceLevel?.toJson(),
      if (targetRole != null) 'targetRole': targetRole,
      'careerInterests': careerInterests.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProfileUpdateRequestImpl extends ProfileUpdateRequest {
  _ProfileUpdateRequestImpl({
    required String fullName,
    String? education,
    _irkltota.ExperienceLevel? experienceLevel,
    String? targetRole,
    required List<String> careerInterests,
  }) : super._(
         fullName: fullName,
         education: education,
         experienceLevel: experienceLevel,
         targetRole: targetRole,
         careerInterests: careerInterests,
       );

  /// Returns a shallow copy of this [ProfileUpdateRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProfileUpdateRequest copyWith({
    String? fullName,
    Object? education = _Undefined,
    Object? experienceLevel = _Undefined,
    Object? targetRole = _Undefined,
    List<String>? careerInterests,
  }) {
    return ProfileUpdateRequest(
      fullName: fullName ?? this.fullName,
      education: education is String? ? education : this.education,
      experienceLevel: experienceLevel is _irkltota.ExperienceLevel?
          ? experienceLevel
          : this.experienceLevel,
      targetRole: targetRole is String? ? targetRole : this.targetRole,
      careerInterests:
          careerInterests ?? this.careerInterests.map((e0) => e0).toList(),
    );
  }
}
