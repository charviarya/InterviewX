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
import '../enums/content_source.dart' as _imhrmm1t;
import '../enums/experience_level.dart' as _irkltota;

/// What a pasted job description asks for, worked out by rules. Not stored.
abstract class JobDescriptionAnalysis
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  JobDescriptionAnalysis._({
    this.roleGuess,
    this.experienceLevelGuess,
    this.yearsRequired,
    required this.requiredSkills,
    required this.preferredSkills,
    required this.responsibilities,
    required this.suggestedSubjects,
    required this.suggestedQuestions,
    this.resumeName,
    required this.matchedSkills,
    required this.missingSkills,
    this.matchScore,
    required this.source,
    required this.notes,
  });

  factory JobDescriptionAnalysis({
    String? roleGuess,
    _irkltota.ExperienceLevel? experienceLevelGuess,
    int? yearsRequired,
    required List<String> requiredSkills,
    required List<String> preferredSkills,
    required List<String> responsibilities,
    required List<String> suggestedSubjects,
    required List<String> suggestedQuestions,
    String? resumeName,
    required List<String> matchedSkills,
    required List<String> missingSkills,
    int? matchScore,
    required _imhrmm1t.ContentSource source,
    required List<String> notes,
  }) = _JobDescriptionAnalysisImpl;

  factory JobDescriptionAnalysis.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return JobDescriptionAnalysis(
      roleGuess: jsonSerialization['roleGuess'] as String?,
      experienceLevelGuess: jsonSerialization['experienceLevelGuess'] == null
          ? null
          : _irkltota.ExperienceLevel.fromJson(
              (jsonSerialization['experienceLevelGuess'] as String),
            ),
      yearsRequired: jsonSerialization['yearsRequired'] as int?,
      requiredSkills: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['requiredSkills'],
      ),
      preferredSkills: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['preferredSkills'],
      ),
      responsibilities: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['responsibilities'],
      ),
      suggestedSubjects: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['suggestedSubjects'],
      ),
      suggestedQuestions: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['suggestedQuestions'],
      ),
      resumeName: jsonSerialization['resumeName'] as String?,
      matchedSkills: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['matchedSkills'],
      ),
      missingSkills: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['missingSkills'],
      ),
      matchScore: jsonSerialization['matchScore'] as int?,
      source: _imhrmm1t.ContentSource.fromJson(
        (jsonSerialization['source'] as String),
      ),
      notes: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['notes'],
      ),
    );
  }

  String? roleGuess;

  _irkltota.ExperienceLevel? experienceLevelGuess;

  int? yearsRequired;

  List<String> requiredSkills;

  List<String> preferredSkills;

  List<String> responsibilities;

  /// Question-bank subjects that match the skills asked for.
  List<String> suggestedSubjects;

  List<String> suggestedQuestions;

  /// Filled when a resume was chosen to compare against.
  String? resumeName;

  List<String> matchedSkills;

  List<String> missingSkills;

  /// Share of the required skills found on the resume, 0-100.
  int? matchScore;

  _imhrmm1t.ContentSource source;

  List<String> notes;

  /// Returns a shallow copy of this [JobDescriptionAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  JobDescriptionAnalysis copyWith({
    String? roleGuess,
    _irkltota.ExperienceLevel? experienceLevelGuess,
    int? yearsRequired,
    List<String>? requiredSkills,
    List<String>? preferredSkills,
    List<String>? responsibilities,
    List<String>? suggestedSubjects,
    List<String>? suggestedQuestions,
    String? resumeName,
    List<String>? matchedSkills,
    List<String>? missingSkills,
    int? matchScore,
    _imhrmm1t.ContentSource? source,
    List<String>? notes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JobDescriptionAnalysis',
      if (roleGuess != null) 'roleGuess': roleGuess,
      if (experienceLevelGuess != null)
        'experienceLevelGuess': experienceLevelGuess?.toJson(),
      if (yearsRequired != null) 'yearsRequired': yearsRequired,
      'requiredSkills': requiredSkills.toJson(),
      'preferredSkills': preferredSkills.toJson(),
      'responsibilities': responsibilities.toJson(),
      'suggestedSubjects': suggestedSubjects.toJson(),
      'suggestedQuestions': suggestedQuestions.toJson(),
      if (resumeName != null) 'resumeName': resumeName,
      'matchedSkills': matchedSkills.toJson(),
      'missingSkills': missingSkills.toJson(),
      if (matchScore != null) 'matchScore': matchScore,
      'source': source.toJson(),
      'notes': notes.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JobDescriptionAnalysis',
      if (roleGuess != null) 'roleGuess': roleGuess,
      if (experienceLevelGuess != null)
        'experienceLevelGuess': experienceLevelGuess?.toJson(),
      if (yearsRequired != null) 'yearsRequired': yearsRequired,
      'requiredSkills': requiredSkills.toJson(),
      'preferredSkills': preferredSkills.toJson(),
      'responsibilities': responsibilities.toJson(),
      'suggestedSubjects': suggestedSubjects.toJson(),
      'suggestedQuestions': suggestedQuestions.toJson(),
      if (resumeName != null) 'resumeName': resumeName,
      'matchedSkills': matchedSkills.toJson(),
      'missingSkills': missingSkills.toJson(),
      if (matchScore != null) 'matchScore': matchScore,
      'source': source.toJson(),
      'notes': notes.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _JobDescriptionAnalysisImpl extends JobDescriptionAnalysis {
  _JobDescriptionAnalysisImpl({
    String? roleGuess,
    _irkltota.ExperienceLevel? experienceLevelGuess,
    int? yearsRequired,
    required List<String> requiredSkills,
    required List<String> preferredSkills,
    required List<String> responsibilities,
    required List<String> suggestedSubjects,
    required List<String> suggestedQuestions,
    String? resumeName,
    required List<String> matchedSkills,
    required List<String> missingSkills,
    int? matchScore,
    required _imhrmm1t.ContentSource source,
    required List<String> notes,
  }) : super._(
         roleGuess: roleGuess,
         experienceLevelGuess: experienceLevelGuess,
         yearsRequired: yearsRequired,
         requiredSkills: requiredSkills,
         preferredSkills: preferredSkills,
         responsibilities: responsibilities,
         suggestedSubjects: suggestedSubjects,
         suggestedQuestions: suggestedQuestions,
         resumeName: resumeName,
         matchedSkills: matchedSkills,
         missingSkills: missingSkills,
         matchScore: matchScore,
         source: source,
         notes: notes,
       );

  /// Returns a shallow copy of this [JobDescriptionAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  JobDescriptionAnalysis copyWith({
    Object? roleGuess = _Undefined,
    Object? experienceLevelGuess = _Undefined,
    Object? yearsRequired = _Undefined,
    List<String>? requiredSkills,
    List<String>? preferredSkills,
    List<String>? responsibilities,
    List<String>? suggestedSubjects,
    List<String>? suggestedQuestions,
    Object? resumeName = _Undefined,
    List<String>? matchedSkills,
    List<String>? missingSkills,
    Object? matchScore = _Undefined,
    _imhrmm1t.ContentSource? source,
    List<String>? notes,
  }) {
    return JobDescriptionAnalysis(
      roleGuess: roleGuess is String? ? roleGuess : this.roleGuess,
      experienceLevelGuess: experienceLevelGuess is _irkltota.ExperienceLevel?
          ? experienceLevelGuess
          : this.experienceLevelGuess,
      yearsRequired: yearsRequired is int? ? yearsRequired : this.yearsRequired,
      requiredSkills:
          requiredSkills ?? this.requiredSkills.map((e0) => e0).toList(),
      preferredSkills:
          preferredSkills ?? this.preferredSkills.map((e0) => e0).toList(),
      responsibilities:
          responsibilities ?? this.responsibilities.map((e0) => e0).toList(),
      suggestedSubjects:
          suggestedSubjects ?? this.suggestedSubjects.map((e0) => e0).toList(),
      suggestedQuestions:
          suggestedQuestions ??
          this.suggestedQuestions.map((e0) => e0).toList(),
      resumeName: resumeName is String? ? resumeName : this.resumeName,
      matchedSkills:
          matchedSkills ?? this.matchedSkills.map((e0) => e0).toList(),
      missingSkills:
          missingSkills ?? this.missingSkills.map((e0) => e0).toList(),
      matchScore: matchScore is int? ? matchScore : this.matchScore,
      source: source ?? this.source,
      notes: notes ?? this.notes.map((e0) => e0).toList(),
    );
  }
}
