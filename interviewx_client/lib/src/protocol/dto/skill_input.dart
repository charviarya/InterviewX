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
import '../enums/difficulty.dart' as _ih34gqji;

abstract class SkillInput
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SkillInput._({
    required this.name,
    required this.level,
  });

  factory SkillInput({
    required String name,
    required _ih34gqji.Difficulty level,
  }) = _SkillInputImpl;

  factory SkillInput.fromJson(Map<String, dynamic> jsonSerialization) {
    return SkillInput(
      name: jsonSerialization['name'] as String,
      level: _ih34gqji.Difficulty.fromJson(
        (jsonSerialization['level'] as String),
      ),
    );
  }

  String name;

  _ih34gqji.Difficulty level;

  /// Returns a shallow copy of this [SkillInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SkillInput copyWith({
    String? name,
    _ih34gqji.Difficulty? level,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SkillInput',
      'name': name,
      'level': level.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SkillInput',
      'name': name,
      'level': level.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SkillInputImpl extends SkillInput {
  _SkillInputImpl({
    required String name,
    required _ih34gqji.Difficulty level,
  }) : super._(
         name: name,
         level: level,
       );

  /// Returns a shallow copy of this [SkillInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SkillInput copyWith({
    String? name,
    _ih34gqji.Difficulty? level,
  }) {
    return SkillInput(
      name: name ?? this.name,
      level: level ?? this.level,
    );
  }
}
