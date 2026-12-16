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
import 'coding_test_case.dart' as _ioauwl34;
import 'enums/difficulty.dart' as _itkyyl7m;

abstract class CodingChallenge
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CodingChallenge._({
    this.id,
    required this.slug,
    required this.title,
    required this.statement,
    required this.difficulty,
    required this.tags,
    required this.starterCode,
    required this.sampleTests,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
  }) : isDemo = isDemo ?? false,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory CodingChallenge({
    int? id,
    required String slug,
    required String title,
    required String statement,
    required _itkyyl7m.Difficulty difficulty,
    required List<String> tags,
    required Map<String, String> starterCode,
    required List<_ioauwl34.CodingTestCase> sampleTests,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
  }) = _CodingChallengeImpl;

  factory CodingChallenge.fromJson(Map<String, dynamic> jsonSerialization) {
    return CodingChallenge(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      title: jsonSerialization['title'] as String,
      statement: jsonSerialization['statement'] as String,
      difficulty: _itkyyl7m.Difficulty.fromJson(
        (jsonSerialization['difficulty'] as String),
      ),
      tags: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['tags'],
      ),
      starterCode: _i2oid16p.Protocol().deserialize<Map<String, String>>(
        jsonSerialization['starterCode'],
      ),
      sampleTests: _i2oid16p.Protocol()
          .deserialize<List<_ioauwl34.CodingTestCase>>(
            jsonSerialization['sampleTests'],
          ),
      isDemo: jsonSerialization['isDemo'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDemo']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String slug;

  String title;

  String statement;

  _itkyyl7m.Difficulty difficulty;

  List<String> tags;

  Map<String, String> starterCode;

  List<_ioauwl34.CodingTestCase> sampleTests;

  bool isDemo;

  bool isActive;

  DateTime createdAt;

  /// Returns a shallow copy of this [CodingChallenge]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CodingChallenge copyWith({
    int? id,
    String? slug,
    String? title,
    String? statement,
    _itkyyl7m.Difficulty? difficulty,
    List<String>? tags,
    Map<String, String>? starterCode,
    List<_ioauwl34.CodingTestCase>? sampleTests,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CodingChallenge',
      if (id != null) 'id': id,
      'slug': slug,
      'title': title,
      'statement': statement,
      'difficulty': difficulty.toJson(),
      'tags': tags.toJson(),
      'starterCode': starterCode.toJson(),
      'sampleTests': sampleTests.toJson(valueToJson: (v) => v.toJson()),
      'isDemo': isDemo,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CodingChallenge',
      if (id != null) 'id': id,
      'slug': slug,
      'title': title,
      'statement': statement,
      'difficulty': difficulty.toJson(),
      'tags': tags.toJson(),
      'starterCode': starterCode.toJson(),
      'sampleTests': sampleTests.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'isDemo': isDemo,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CodingChallengeImpl extends CodingChallenge {
  _CodingChallengeImpl({
    int? id,
    required String slug,
    required String title,
    required String statement,
    required _itkyyl7m.Difficulty difficulty,
    required List<String> tags,
    required Map<String, String> starterCode,
    required List<_ioauwl34.CodingTestCase> sampleTests,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
  }) : super._(
         id: id,
         slug: slug,
         title: title,
         statement: statement,
         difficulty: difficulty,
         tags: tags,
         starterCode: starterCode,
         sampleTests: sampleTests,
         isDemo: isDemo,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CodingChallenge]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CodingChallenge copyWith({
    Object? id = _Undefined,
    String? slug,
    String? title,
    String? statement,
    _itkyyl7m.Difficulty? difficulty,
    List<String>? tags,
    Map<String, String>? starterCode,
    List<_ioauwl34.CodingTestCase>? sampleTests,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return CodingChallenge(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      title: title ?? this.title,
      statement: statement ?? this.statement,
      difficulty: difficulty ?? this.difficulty,
      tags: tags ?? this.tags.map((e0) => e0).toList(),
      starterCode:
          starterCode ??
          this.starterCode.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      sampleTests:
          sampleTests ?? this.sampleTests.map((e0) => e0.copyWith()).toList(),
      isDemo: isDemo ?? this.isDemo,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
