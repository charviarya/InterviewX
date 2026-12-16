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
import '../enums/interview_type.dart' as _i2uyv2vo;
import '../enums/session_status.dart' as _i48qbwgn;

abstract class HistoryItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HistoryItem._({
    required this.id,
    required this.title,
    required this.jobRole,
    required this.interviewType,
    required this.difficulty,
    required this.startedAt,
    required this.durationSeconds,
    this.score,
    required this.status,
    required this.answeredCount,
    required this.questionCount,
    required this.hasReport,
  });

  factory HistoryItem({
    required int id,
    required String title,
    required String jobRole,
    required _i2uyv2vo.InterviewType interviewType,
    required _ih34gqji.Difficulty difficulty,
    required DateTime startedAt,
    required int durationSeconds,
    double? score,
    required _i48qbwgn.SessionStatus status,
    required int answeredCount,
    required int questionCount,
    required bool hasReport,
  }) = _HistoryItemImpl;

  factory HistoryItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return HistoryItem(
      id: jsonSerialization['id'] as int,
      title: jsonSerialization['title'] as String,
      jobRole: jsonSerialization['jobRole'] as String,
      interviewType: _i2uyv2vo.InterviewType.fromJson(
        (jsonSerialization['interviewType'] as String),
      ),
      difficulty: _ih34gqji.Difficulty.fromJson(
        (jsonSerialization['difficulty'] as String),
      ),
      startedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startedAt'],
      ),
      durationSeconds: jsonSerialization['durationSeconds'] as int,
      score: (jsonSerialization['score'] as num?)?.toDouble(),
      status: _i48qbwgn.SessionStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      answeredCount: jsonSerialization['answeredCount'] as int,
      questionCount: jsonSerialization['questionCount'] as int,
      hasReport: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasReport'],
      ),
    );
  }

  int id;

  String title;

  String jobRole;

  _i2uyv2vo.InterviewType interviewType;

  _ih34gqji.Difficulty difficulty;

  DateTime startedAt;

  int durationSeconds;

  double? score;

  _i48qbwgn.SessionStatus status;

  int answeredCount;

  int questionCount;

  bool hasReport;

  /// Returns a shallow copy of this [HistoryItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HistoryItem copyWith({
    int? id,
    String? title,
    String? jobRole,
    _i2uyv2vo.InterviewType? interviewType,
    _ih34gqji.Difficulty? difficulty,
    DateTime? startedAt,
    int? durationSeconds,
    double? score,
    _i48qbwgn.SessionStatus? status,
    int? answeredCount,
    int? questionCount,
    bool? hasReport,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HistoryItem',
      'id': id,
      'title': title,
      'jobRole': jobRole,
      'interviewType': interviewType.toJson(),
      'difficulty': difficulty.toJson(),
      'startedAt': startedAt.toJson(),
      'durationSeconds': durationSeconds,
      if (score != null) 'score': score,
      'status': status.toJson(),
      'answeredCount': answeredCount,
      'questionCount': questionCount,
      'hasReport': hasReport,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HistoryItem',
      'id': id,
      'title': title,
      'jobRole': jobRole,
      'interviewType': interviewType.toJson(),
      'difficulty': difficulty.toJson(),
      'startedAt': startedAt.toJson(),
      'durationSeconds': durationSeconds,
      if (score != null) 'score': score,
      'status': status.toJson(),
      'answeredCount': answeredCount,
      'questionCount': questionCount,
      'hasReport': hasReport,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HistoryItemImpl extends HistoryItem {
  _HistoryItemImpl({
    required int id,
    required String title,
    required String jobRole,
    required _i2uyv2vo.InterviewType interviewType,
    required _ih34gqji.Difficulty difficulty,
    required DateTime startedAt,
    required int durationSeconds,
    double? score,
    required _i48qbwgn.SessionStatus status,
    required int answeredCount,
    required int questionCount,
    required bool hasReport,
  }) : super._(
         id: id,
         title: title,
         jobRole: jobRole,
         interviewType: interviewType,
         difficulty: difficulty,
         startedAt: startedAt,
         durationSeconds: durationSeconds,
         score: score,
         status: status,
         answeredCount: answeredCount,
         questionCount: questionCount,
         hasReport: hasReport,
       );

  /// Returns a shallow copy of this [HistoryItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HistoryItem copyWith({
    int? id,
    String? title,
    String? jobRole,
    _i2uyv2vo.InterviewType? interviewType,
    _ih34gqji.Difficulty? difficulty,
    DateTime? startedAt,
    int? durationSeconds,
    Object? score = _Undefined,
    _i48qbwgn.SessionStatus? status,
    int? answeredCount,
    int? questionCount,
    bool? hasReport,
  }) {
    return HistoryItem(
      id: id ?? this.id,
      title: title ?? this.title,
      jobRole: jobRole ?? this.jobRole,
      interviewType: interviewType ?? this.interviewType,
      difficulty: difficulty ?? this.difficulty,
      startedAt: startedAt ?? this.startedAt,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      score: score is double? ? score : this.score,
      status: status ?? this.status,
      answeredCount: answeredCount ?? this.answeredCount,
      questionCount: questionCount ?? this.questionCount,
      hasReport: hasReport ?? this.hasReport,
    );
  }
}
