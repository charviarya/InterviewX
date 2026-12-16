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
import 'interview_session.dart' as _i9n1b78p;

abstract class InterviewReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InterviewReport._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.interviewId,
    this.interview,
    required this.overallScore,
    this.technicalScore,
    this.hrScore,
    this.communicationScore,
    required this.topicScores,
    required this.summary,
    required this.strengths,
    required this.weaknesses,
    required this.recommendations,
    required this.source,
    this.model,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory InterviewReport({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int interviewId,
    _i9n1b78p.InterviewSession? interview,
    required double overallScore,
    double? technicalScore,
    double? hrScore,
    double? communicationScore,
    required Map<String, double> topicScores,
    required String summary,
    required List<String> strengths,
    required List<String> weaknesses,
    required List<String> recommendations,
    required _ivdjcbga.ContentSource source,
    String? model,
    DateTime? createdAt,
  }) = _InterviewReportImpl;

  factory InterviewReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return InterviewReport(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      interviewId: jsonSerialization['interviewId'] as int,
      interview: jsonSerialization['interview'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_i9n1b78p.InterviewSession>(
              jsonSerialization['interview'],
            ),
      overallScore: (jsonSerialization['overallScore'] as num).toDouble(),
      technicalScore: (jsonSerialization['technicalScore'] as num?)?.toDouble(),
      hrScore: (jsonSerialization['hrScore'] as num?)?.toDouble(),
      communicationScore: (jsonSerialization['communicationScore'] as num?)
          ?.toDouble(),
      topicScores: _i2oid16p.Protocol().deserialize<Map<String, double>>(
        jsonSerialization['topicScores'],
      ),
      summary: jsonSerialization['summary'] as String,
      strengths: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['strengths'],
      ),
      weaknesses: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['weaknesses'],
      ),
      recommendations: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['recommendations'],
      ),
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

  int interviewId;

  _i9n1b78p.InterviewSession? interview;

  double overallScore;

  double? technicalScore;

  double? hrScore;

  double? communicationScore;

  Map<String, double> topicScores;

  String summary;

  List<String> strengths;

  List<String> weaknesses;

  List<String> recommendations;

  _ivdjcbga.ContentSource source;

  String? model;

  DateTime createdAt;

  /// Returns a shallow copy of this [InterviewReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InterviewReport copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedInterviewReport$authUser(),
    int? interviewId,
    _i9n1b78p.InterviewSession? interview =
        const _UndefinedInterviewReport$interview(),
    double? overallScore,
    double? technicalScore,
    double? hrScore,
    double? communicationScore,
    Map<String, double>? topicScores,
    String? summary,
    List<String>? strengths,
    List<String>? weaknesses,
    List<String>? recommendations,
    _ivdjcbga.ContentSource? source,
    String? model,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InterviewReport',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'interviewId': interviewId,
      if (interview != null) 'interview': interview?.toJson(),
      'overallScore': overallScore,
      if (technicalScore != null) 'technicalScore': technicalScore,
      if (hrScore != null) 'hrScore': hrScore,
      if (communicationScore != null) 'communicationScore': communicationScore,
      'topicScores': topicScores.toJson(),
      'summary': summary,
      'strengths': strengths.toJson(),
      'weaknesses': weaknesses.toJson(),
      'recommendations': recommendations.toJson(),
      'source': source.toJson(),
      if (model != null) 'model': model,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InterviewReport',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'interviewId': interviewId,
      if (interview != null) 'interview': interview?.toJsonForProtocol(),
      'overallScore': overallScore,
      if (technicalScore != null) 'technicalScore': technicalScore,
      if (hrScore != null) 'hrScore': hrScore,
      if (communicationScore != null) 'communicationScore': communicationScore,
      'topicScores': topicScores.toJson(),
      'summary': summary,
      'strengths': strengths.toJson(),
      'weaknesses': weaknesses.toJson(),
      'recommendations': recommendations.toJson(),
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

class _UndefinedInterviewReport$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedInterviewReport$authUser();
}

class _UndefinedInterviewReport$interview extends _isc.UndefinedSentinel
    implements _i9n1b78p.InterviewSession {
  const _UndefinedInterviewReport$interview();
}

class _InterviewReportImpl extends InterviewReport {
  _InterviewReportImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int interviewId,
    _i9n1b78p.InterviewSession? interview,
    required double overallScore,
    double? technicalScore,
    double? hrScore,
    double? communicationScore,
    required Map<String, double> topicScores,
    required String summary,
    required List<String> strengths,
    required List<String> weaknesses,
    required List<String> recommendations,
    required _ivdjcbga.ContentSource source,
    String? model,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         interviewId: interviewId,
         interview: interview,
         overallScore: overallScore,
         technicalScore: technicalScore,
         hrScore: hrScore,
         communicationScore: communicationScore,
         topicScores: topicScores,
         summary: summary,
         strengths: strengths,
         weaknesses: weaknesses,
         recommendations: recommendations,
         source: source,
         model: model,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [InterviewReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InterviewReport copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedInterviewReport$authUser(),
    int? interviewId,
    _i9n1b78p.InterviewSession? interview =
        const _UndefinedInterviewReport$interview(),
    double? overallScore,
    Object? technicalScore = _Undefined,
    Object? hrScore = _Undefined,
    Object? communicationScore = _Undefined,
    Map<String, double>? topicScores,
    String? summary,
    List<String>? strengths,
    List<String>? weaknesses,
    List<String>? recommendations,
    _ivdjcbga.ContentSource? source,
    Object? model = _Undefined,
    DateTime? createdAt,
  }) {
    return InterviewReport(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      interviewId: interviewId ?? this.interviewId,
      interview: interview is _isc.UndefinedSentinel
          ? this.interview?.copyWith()
          : interview,
      overallScore: overallScore ?? this.overallScore,
      technicalScore: technicalScore is double?
          ? technicalScore
          : this.technicalScore,
      hrScore: hrScore is double? ? hrScore : this.hrScore,
      communicationScore: communicationScore is double?
          ? communicationScore
          : this.communicationScore,
      topicScores:
          topicScores ??
          this.topicScores.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      summary: summary ?? this.summary,
      strengths: strengths ?? this.strengths.map((e0) => e0).toList(),
      weaknesses: weaknesses ?? this.weaknesses.map((e0) => e0).toList(),
      recommendations:
          recommendations ?? this.recommendations.map((e0) => e0).toList(),
      source: source ?? this.source,
      model: model is String? ? model : this.model,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
