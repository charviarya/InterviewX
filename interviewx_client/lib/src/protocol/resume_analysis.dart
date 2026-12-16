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
import 'enums/content_source.dart' as _ivdjcbga;
import 'resume_record.dart' as _i4uu234l;

abstract class ResumeAnalysis
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ResumeAnalysis._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.resumeId,
    this.resume,
    this.targetRole,
    required this.summary,
    required this.skills,
    required this.education,
    required this.projects,
    required this.experience,
    required this.certifications,
    required this.strengths,
    required this.improvements,
    required this.missingSkills,
    required this.recommendedQuestions,
    this.roleRelevanceScore,
    required this.source,
    this.model,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ResumeAnalysis({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int resumeId,
    _i4uu234l.ResumeRecord? resume,
    String? targetRole,
    required String summary,
    required List<String> skills,
    required List<String> education,
    required List<String> projects,
    required List<String> experience,
    required List<String> certifications,
    required List<String> strengths,
    required List<String> improvements,
    required List<String> missingSkills,
    required List<String> recommendedQuestions,
    int? roleRelevanceScore,
    required _ivdjcbga.ContentSource source,
    String? model,
    DateTime? createdAt,
  }) = _ResumeAnalysisImpl;

  factory ResumeAnalysis.fromJson(Map<String, dynamic> jsonSerialization) {
    return ResumeAnalysis(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      resumeId: jsonSerialization['resumeId'] as int,
      resume: jsonSerialization['resume'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_i4uu234l.ResumeRecord>(
              jsonSerialization['resume'],
            ),
      targetRole: jsonSerialization['targetRole'] as String?,
      summary: jsonSerialization['summary'] as String,
      skills: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['skills'],
      ),
      education: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['education'],
      ),
      projects: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['projects'],
      ),
      experience: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['experience'],
      ),
      certifications: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['certifications'],
      ),
      strengths: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['strengths'],
      ),
      improvements: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['improvements'],
      ),
      missingSkills: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['missingSkills'],
      ),
      recommendedQuestions: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['recommendedQuestions'],
      ),
      roleRelevanceScore: jsonSerialization['roleRelevanceScore'] as int?,
      source: _ivdjcbga.ContentSource.fromJson(
        (jsonSerialization['source'] as String),
      ),
      model: jsonSerialization['model'] as String?,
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

  int resumeId;

  _i4uu234l.ResumeRecord? resume;

  String? targetRole;

  String summary;

  List<String> skills;

  List<String> education;

  List<String> projects;

  List<String> experience;

  List<String> certifications;

  List<String> strengths;

  List<String> improvements;

  List<String> missingSkills;

  List<String> recommendedQuestions;

  /// 0-100, or null when the role has no skill profile (for example a custom role).
  int? roleRelevanceScore;

  _ivdjcbga.ContentSource source;

  String? model;

  DateTime createdAt;

  /// Returns a shallow copy of this [ResumeAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ResumeAnalysis copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedResumeAnalysis$authUser(),
    int? resumeId,
    _i4uu234l.ResumeRecord? resume = const _UndefinedResumeAnalysis$resume(),
    String? targetRole,
    String? summary,
    List<String>? skills,
    List<String>? education,
    List<String>? projects,
    List<String>? experience,
    List<String>? certifications,
    List<String>? strengths,
    List<String>? improvements,
    List<String>? missingSkills,
    List<String>? recommendedQuestions,
    int? roleRelevanceScore,
    _ivdjcbga.ContentSource? source,
    String? model,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ResumeAnalysis',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'resumeId': resumeId,
      if (resume != null) 'resume': resume?.toJson(),
      if (targetRole != null) 'targetRole': targetRole,
      'summary': summary,
      'skills': skills.toJson(),
      'education': education.toJson(),
      'projects': projects.toJson(),
      'experience': experience.toJson(),
      'certifications': certifications.toJson(),
      'strengths': strengths.toJson(),
      'improvements': improvements.toJson(),
      'missingSkills': missingSkills.toJson(),
      'recommendedQuestions': recommendedQuestions.toJson(),
      if (roleRelevanceScore != null) 'roleRelevanceScore': roleRelevanceScore,
      'source': source.toJson(),
      if (model != null) 'model': model,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ResumeAnalysis',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'resumeId': resumeId,
      if (resume != null) 'resume': resume?.toJsonForProtocol(),
      if (targetRole != null) 'targetRole': targetRole,
      'summary': summary,
      'skills': skills.toJson(),
      'education': education.toJson(),
      'projects': projects.toJson(),
      'experience': experience.toJson(),
      'certifications': certifications.toJson(),
      'strengths': strengths.toJson(),
      'improvements': improvements.toJson(),
      'missingSkills': missingSkills.toJson(),
      'recommendedQuestions': recommendedQuestions.toJson(),
      if (roleRelevanceScore != null) 'roleRelevanceScore': roleRelevanceScore,
      'source': source.toJson(),
      if (model != null) 'model': model,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedResumeAnalysis$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedResumeAnalysis$authUser();
}

class _UndefinedResumeAnalysis$resume extends _isc.UndefinedSentinel
    implements _i4uu234l.ResumeRecord {
  const _UndefinedResumeAnalysis$resume();
}

class _ResumeAnalysisImpl extends ResumeAnalysis {
  _ResumeAnalysisImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int resumeId,
    _i4uu234l.ResumeRecord? resume,
    String? targetRole,
    required String summary,
    required List<String> skills,
    required List<String> education,
    required List<String> projects,
    required List<String> experience,
    required List<String> certifications,
    required List<String> strengths,
    required List<String> improvements,
    required List<String> missingSkills,
    required List<String> recommendedQuestions,
    int? roleRelevanceScore,
    required _ivdjcbga.ContentSource source,
    String? model,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         resumeId: resumeId,
         resume: resume,
         targetRole: targetRole,
         summary: summary,
         skills: skills,
         education: education,
         projects: projects,
         experience: experience,
         certifications: certifications,
         strengths: strengths,
         improvements: improvements,
         missingSkills: missingSkills,
         recommendedQuestions: recommendedQuestions,
         roleRelevanceScore: roleRelevanceScore,
         source: source,
         model: model,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ResumeAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ResumeAnalysis copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedResumeAnalysis$authUser(),
    int? resumeId,
    _i4uu234l.ResumeRecord? resume = const _UndefinedResumeAnalysis$resume(),
    Object? targetRole = _Undefined,
    String? summary,
    List<String>? skills,
    List<String>? education,
    List<String>? projects,
    List<String>? experience,
    List<String>? certifications,
    List<String>? strengths,
    List<String>? improvements,
    List<String>? missingSkills,
    List<String>? recommendedQuestions,
    Object? roleRelevanceScore = _Undefined,
    _ivdjcbga.ContentSource? source,
    Object? model = _Undefined,
    DateTime? createdAt,
  }) {
    return ResumeAnalysis(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      resumeId: resumeId ?? this.resumeId,
      resume: resume is _isc.UndefinedSentinel
          ? this.resume?.copyWith()
          : resume,
      targetRole: targetRole is String? ? targetRole : this.targetRole,
      summary: summary ?? this.summary,
      skills: skills ?? this.skills.map((e0) => e0).toList(),
      education: education ?? this.education.map((e0) => e0).toList(),
      projects: projects ?? this.projects.map((e0) => e0).toList(),
      experience: experience ?? this.experience.map((e0) => e0).toList(),
      certifications:
          certifications ?? this.certifications.map((e0) => e0).toList(),
      strengths: strengths ?? this.strengths.map((e0) => e0).toList(),
      improvements: improvements ?? this.improvements.map((e0) => e0).toList(),
      missingSkills:
          missingSkills ?? this.missingSkills.map((e0) => e0).toList(),
      recommendedQuestions:
          recommendedQuestions ??
          this.recommendedQuestions.map((e0) => e0).toList(),
      roleRelevanceScore: roleRelevanceScore is int?
          ? roleRelevanceScore
          : this.roleRelevanceScore,
      source: source ?? this.source,
      model: model is String? ? model : this.model,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
