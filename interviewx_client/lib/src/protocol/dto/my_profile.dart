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
import '../app_user_profile.dart' as _i82al6jr;
import '../user_settings.dart' as _igcg3xph;
import '../user_skill.dart' as _ib8pit85;

/// Everything the app needs about the signed-in user in one call.
abstract class MyProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MyProfile._({
    required this.profile,
    required this.settings,
    required this.skills,
  });

  factory MyProfile({
    required _i82al6jr.AppUserProfile profile,
    required _igcg3xph.UserSettings settings,
    required List<_ib8pit85.UserSkill> skills,
  }) = _MyProfileImpl;

  factory MyProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return MyProfile(
      profile: _i2oid16p.Protocol().deserialize<_i82al6jr.AppUserProfile>(
        jsonSerialization['profile'],
      ),
      settings: _i2oid16p.Protocol().deserialize<_igcg3xph.UserSettings>(
        jsonSerialization['settings'],
      ),
      skills: _i2oid16p.Protocol().deserialize<List<_ib8pit85.UserSkill>>(
        jsonSerialization['skills'],
      ),
    );
  }

  _i82al6jr.AppUserProfile profile;

  _igcg3xph.UserSettings settings;

  List<_ib8pit85.UserSkill> skills;

  /// Returns a shallow copy of this [MyProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MyProfile copyWith({
    _i82al6jr.AppUserProfile? profile,
    _igcg3xph.UserSettings? settings,
    List<_ib8pit85.UserSkill>? skills,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MyProfile',
      'profile': profile.toJson(),
      'settings': settings.toJson(),
      'skills': skills.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MyProfile',
      'profile': profile.toJsonForProtocol(),
      'settings': settings.toJsonForProtocol(),
      'skills': skills.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MyProfileImpl extends MyProfile {
  _MyProfileImpl({
    required _i82al6jr.AppUserProfile profile,
    required _igcg3xph.UserSettings settings,
    required List<_ib8pit85.UserSkill> skills,
  }) : super._(
         profile: profile,
         settings: settings,
         skills: skills,
       );

  /// Returns a shallow copy of this [MyProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MyProfile copyWith({
    _i82al6jr.AppUserProfile? profile,
    _igcg3xph.UserSettings? settings,
    List<_ib8pit85.UserSkill>? skills,
  }) {
    return MyProfile(
      profile: profile ?? this.profile.copyWith(),
      settings: settings ?? this.settings.copyWith(),
      skills: skills ?? this.skills.map((e0) => e0.copyWith()).toList(),
    );
  }
}
