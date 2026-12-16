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
import '../enums/interview_type.dart' as _i2uyv2vo;
import '../enums/session_status.dart' as _i48qbwgn;

abstract class InterviewSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InterviewSummary._({
    required this.id,
    required this.title,
    required this.jobRole,
    required this.interviewType,
    required this.startedAt,
    required this.durationSeconds,
    this.score,
    required this.status,
  });

  factory InterviewSummary({
    required int id,
    required String title,
    required String jobRole,
    required _i2uyv2vo.InterviewType interviewType,
    required DateTime startedAt,
    required int durationSeconds,
    double? score,
    required _i48qbwgn.SessionStatus status,
  }) = _InterviewSummaryImpl;

  factory InterviewSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return InterviewSummary(
      id: jsonSerialization['id'] as int,
      title: jsonSerialization['title'] as String,
      jobRole: jsonSerialization['jobRole'] as String,
      interviewType: _i2uyv2vo.InterviewType.fromJson(
        (jsonSerialization['interviewType'] as String),
      ),
      startedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startedAt'],
      ),
      durationSeconds: jsonSerialization['durationSeconds'] as int,
      score: (jsonSerialization['score'] as num?)?.toDouble(),
      status: _i48qbwgn.SessionStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
    );
  }

  int id;

  String title;

  String jobRole;

  _i2uyv2vo.InterviewType interviewType;

  DateTime startedAt;

  int durationSeconds;

  double? score;

  _i48qbwgn.SessionStatus status;

  /// Returns a shallow copy of this [InterviewSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InterviewSummary copyWith({
    int? id,
    String? title,
    String? jobRole,
    _i2uyv2vo.InterviewType? interviewType,
    DateTime? startedAt,
    int? durationSeconds,
    double? score,
    _i48qbwgn.SessionStatus? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InterviewSummary',
      'id': id,
      'title': title,
      'jobRole': jobRole,
      'interviewType': interviewType.toJson(),
      'startedAt': startedAt.toJson(),
      'durationSeconds': durationSeconds,
      if (score != null) 'score': score,
      'status': status.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InterviewSummary',
      'id': id,
      'title': title,
      'jobRole': jobRole,
      'interviewType': interviewType.toJson(),
      'startedAt': startedAt.toJson(),
      'durationSeconds': durationSeconds,
      if (score != null) 'score': score,
      'status': status.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InterviewSummaryImpl extends InterviewSummary {
  _InterviewSummaryImpl({
    required int id,
    required String title,
    required String jobRole,
    required _i2uyv2vo.InterviewType interviewType,
    required DateTime startedAt,
    required int durationSeconds,
    double? score,
    required _i48qbwgn.SessionStatus status,
  }) : super._(
         id: id,
         title: title,
         jobRole: jobRole,
         interviewType: interviewType,
         startedAt: startedAt,
         durationSeconds: durationSeconds,
         score: score,
         status: status,
       );

  /// Returns a shallow copy of this [InterviewSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InterviewSummary copyWith({
    int? id,
    String? title,
    String? jobRole,
    _i2uyv2vo.InterviewType? interviewType,
    DateTime? startedAt,
    int? durationSeconds,
    Object? score = _Undefined,
    _i48qbwgn.SessionStatus? status,
  }) {
    return InterviewSummary(
      id: id ?? this.id,
      title: title ?? this.title,
      jobRole: jobRole ?? this.jobRole,
      interviewType: interviewType ?? this.interviewType,
      startedAt: startedAt ?? this.startedAt,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      score: score is double? ? score : this.score,
      status: status ?? this.status,
    );
  }
}
