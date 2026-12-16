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
import 'enums/answer_mode.dart' as _icgym6xw;
import 'enums/content_source.dart' as _ivdjcbga;
import 'enums/difficulty.dart' as _itkyyl7m;
import 'enums/experience_level.dart' as _is783gn9;
import 'enums/interview_type.dart' as _i2cc49ku;
import 'enums/session_status.dart' as _itpjy78q;
import 'resume_record.dart' as _i4uu234l;

abstract class InterviewSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InterviewSession._({
    this.id,
    required this.authUserId,
    this.authUser,
    this.resumeId,
    this.resume,
    required this.title,
    required this.jobRole,
    required this.experienceLevel,
    required this.interviewType,
    required this.difficulty,
    required this.durationMinutes,
    required this.plannedQuestionCount,
    required this.answerMode,
    required this.subjects,
    this.jobDescription,
    bool? followUpsEnabled,
    bool? hintsEnabled,
    bool? timerEnabled,
    bool? readAloudEnabled,
    _itpjy78q.SessionStatus? status,
    required this.questionSource,
    int? elapsedSeconds,
    this.finalScore,
    bool? isDemo,
    DateTime? startedAt,
    this.completedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : followUpsEnabled = followUpsEnabled ?? true,
       hintsEnabled = hintsEnabled ?? false,
       timerEnabled = timerEnabled ?? true,
       readAloudEnabled = readAloudEnabled ?? false,
       status = status ?? _itpjy78q.SessionStatus.inProgress,
       elapsedSeconds = elapsedSeconds ?? 0,
       isDemo = isDemo ?? false,
       startedAt = startedAt ?? DateTime.now(),
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory InterviewSession({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    int? resumeId,
    _i4uu234l.ResumeRecord? resume,
    required String title,
    required String jobRole,
    required _is783gn9.ExperienceLevel experienceLevel,
    required _i2cc49ku.InterviewType interviewType,
    required _itkyyl7m.Difficulty difficulty,
    required int durationMinutes,
    required int plannedQuestionCount,
    required _icgym6xw.AnswerMode answerMode,
    required List<String> subjects,
    String? jobDescription,
    bool? followUpsEnabled,
    bool? hintsEnabled,
    bool? timerEnabled,
    bool? readAloudEnabled,
    _itpjy78q.SessionStatus? status,
    required _ivdjcbga.ContentSource questionSource,
    int? elapsedSeconds,
    double? finalScore,
    bool? isDemo,
    DateTime? startedAt,
    DateTime? completedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _InterviewSessionImpl;

  factory InterviewSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return InterviewSession(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      resumeId: jsonSerialization['resumeId'] as int?,
      resume: jsonSerialization['resume'] == null
          ? null
          : _i2oid16p.Protocol().deserialize<_i4uu234l.ResumeRecord>(
              jsonSerialization['resume'],
            ),
      title: jsonSerialization['title'] as String,
      jobRole: jsonSerialization['jobRole'] as String,
      experienceLevel: _is783gn9.ExperienceLevel.fromJson(
        (jsonSerialization['experienceLevel'] as String),
      ),
      interviewType: _i2cc49ku.InterviewType.fromJson(
        (jsonSerialization['interviewType'] as String),
      ),
      difficulty: _itkyyl7m.Difficulty.fromJson(
        (jsonSerialization['difficulty'] as String),
      ),
      durationMinutes: jsonSerialization['durationMinutes'] as int,
      plannedQuestionCount: jsonSerialization['plannedQuestionCount'] as int,
      answerMode: _icgym6xw.AnswerMode.fromJson(
        (jsonSerialization['answerMode'] as String),
      ),
      subjects: _i2oid16p.Protocol().deserialize<List<String>>(
        jsonSerialization['subjects'],
      ),
      jobDescription: jsonSerialization['jobDescription'] as String?,
      followUpsEnabled: jsonSerialization['followUpsEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['followUpsEnabled'],
            ),
      hintsEnabled: jsonSerialization['hintsEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['hintsEnabled']),
      timerEnabled: jsonSerialization['timerEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['timerEnabled']),
      readAloudEnabled: jsonSerialization['readAloudEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['readAloudEnabled'],
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _itpjy78q.SessionStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      questionSource: _ivdjcbga.ContentSource.fromJson(
        (jsonSerialization['questionSource'] as String),
      ),
      elapsedSeconds: jsonSerialization['elapsedSeconds'] as int?,
      finalScore: (jsonSerialization['finalScore'] as num?)?.toDouble(),
      isDemo: jsonSerialization['isDemo'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDemo']),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  _iacc.AuthUser? authUser;

  int? resumeId;

  _i4uu234l.ResumeRecord? resume;

  String title;

  String jobRole;

  _is783gn9.ExperienceLevel experienceLevel;

  _i2cc49ku.InterviewType interviewType;

  _itkyyl7m.Difficulty difficulty;

  int durationMinutes;

  int plannedQuestionCount;

  _icgym6xw.AnswerMode answerMode;

  List<String> subjects;

  String? jobDescription;

  bool followUpsEnabled;

  bool hintsEnabled;

  bool timerEnabled;

  bool readAloudEnabled;

  _itpjy78q.SessionStatus status;

  _ivdjcbga.ContentSource questionSource;

  int elapsedSeconds;

  double? finalScore;

  bool isDemo;

  DateTime startedAt;

  DateTime? completedAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [InterviewSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InterviewSession copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedInterviewSession$authUser(),
    int? resumeId,
    _i4uu234l.ResumeRecord? resume = const _UndefinedInterviewSession$resume(),
    String? title,
    String? jobRole,
    _is783gn9.ExperienceLevel? experienceLevel,
    _i2cc49ku.InterviewType? interviewType,
    _itkyyl7m.Difficulty? difficulty,
    int? durationMinutes,
    int? plannedQuestionCount,
    _icgym6xw.AnswerMode? answerMode,
    List<String>? subjects,
    String? jobDescription,
    bool? followUpsEnabled,
    bool? hintsEnabled,
    bool? timerEnabled,
    bool? readAloudEnabled,
    _itpjy78q.SessionStatus? status,
    _ivdjcbga.ContentSource? questionSource,
    int? elapsedSeconds,
    double? finalScore,
    bool? isDemo,
    DateTime? startedAt,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InterviewSession',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      if (resumeId != null) 'resumeId': resumeId,
      if (resume != null) 'resume': resume?.toJson(),
      'title': title,
      'jobRole': jobRole,
      'experienceLevel': experienceLevel.toJson(),
      'interviewType': interviewType.toJson(),
      'difficulty': difficulty.toJson(),
      'durationMinutes': durationMinutes,
      'plannedQuestionCount': plannedQuestionCount,
      'answerMode': answerMode.toJson(),
      'subjects': subjects.toJson(),
      if (jobDescription != null) 'jobDescription': jobDescription,
      'followUpsEnabled': followUpsEnabled,
      'hintsEnabled': hintsEnabled,
      'timerEnabled': timerEnabled,
      'readAloudEnabled': readAloudEnabled,
      'status': status.toJson(),
      'questionSource': questionSource.toJson(),
      'elapsedSeconds': elapsedSeconds,
      if (finalScore != null) 'finalScore': finalScore,
      'isDemo': isDemo,
      'startedAt': startedAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InterviewSession',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      if (resumeId != null) 'resumeId': resumeId,
      if (resume != null) 'resume': resume?.toJsonForProtocol(),
      'title': title,
      'jobRole': jobRole,
      'experienceLevel': experienceLevel.toJson(),
      'interviewType': interviewType.toJson(),
      'difficulty': difficulty.toJson(),
      'durationMinutes': durationMinutes,
      'plannedQuestionCount': plannedQuestionCount,
      'answerMode': answerMode.toJson(),
      'subjects': subjects.toJson(),
      if (jobDescription != null) 'jobDescription': jobDescription,
      'followUpsEnabled': followUpsEnabled,
      'hintsEnabled': hintsEnabled,
      'timerEnabled': timerEnabled,
      'readAloudEnabled': readAloudEnabled,
      'status': status.toJson(),
      'questionSource': questionSource.toJson(),
      'elapsedSeconds': elapsedSeconds,
      if (finalScore != null) 'finalScore': finalScore,
      'isDemo': isDemo,
      'startedAt': startedAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedInterviewSession$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedInterviewSession$authUser();
}

class _UndefinedInterviewSession$resume extends _isc.UndefinedSentinel
    implements _i4uu234l.ResumeRecord {
  const _UndefinedInterviewSession$resume();
}

class _InterviewSessionImpl extends InterviewSession {
  _InterviewSessionImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    int? resumeId,
    _i4uu234l.ResumeRecord? resume,
    required String title,
    required String jobRole,
    required _is783gn9.ExperienceLevel experienceLevel,
    required _i2cc49ku.InterviewType interviewType,
    required _itkyyl7m.Difficulty difficulty,
    required int durationMinutes,
    required int plannedQuestionCount,
    required _icgym6xw.AnswerMode answerMode,
    required List<String> subjects,
    String? jobDescription,
    bool? followUpsEnabled,
    bool? hintsEnabled,
    bool? timerEnabled,
    bool? readAloudEnabled,
    _itpjy78q.SessionStatus? status,
    required _ivdjcbga.ContentSource questionSource,
    int? elapsedSeconds,
    double? finalScore,
    bool? isDemo,
    DateTime? startedAt,
    DateTime? completedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         resumeId: resumeId,
         resume: resume,
         title: title,
         jobRole: jobRole,
         experienceLevel: experienceLevel,
         interviewType: interviewType,
         difficulty: difficulty,
         durationMinutes: durationMinutes,
         plannedQuestionCount: plannedQuestionCount,
         answerMode: answerMode,
         subjects: subjects,
         jobDescription: jobDescription,
         followUpsEnabled: followUpsEnabled,
         hintsEnabled: hintsEnabled,
         timerEnabled: timerEnabled,
         readAloudEnabled: readAloudEnabled,
         status: status,
         questionSource: questionSource,
         elapsedSeconds: elapsedSeconds,
         finalScore: finalScore,
         isDemo: isDemo,
         startedAt: startedAt,
         completedAt: completedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [InterviewSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InterviewSession copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedInterviewSession$authUser(),
    Object? resumeId = _Undefined,
    _i4uu234l.ResumeRecord? resume = const _UndefinedInterviewSession$resume(),
    String? title,
    String? jobRole,
    _is783gn9.ExperienceLevel? experienceLevel,
    _i2cc49ku.InterviewType? interviewType,
    _itkyyl7m.Difficulty? difficulty,
    int? durationMinutes,
    int? plannedQuestionCount,
    _icgym6xw.AnswerMode? answerMode,
    List<String>? subjects,
    Object? jobDescription = _Undefined,
    bool? followUpsEnabled,
    bool? hintsEnabled,
    bool? timerEnabled,
    bool? readAloudEnabled,
    _itpjy78q.SessionStatus? status,
    _ivdjcbga.ContentSource? questionSource,
    int? elapsedSeconds,
    Object? finalScore = _Undefined,
    bool? isDemo,
    DateTime? startedAt,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return InterviewSession(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      resumeId: resumeId is int? ? resumeId : this.resumeId,
      resume: resume is _isc.UndefinedSentinel
          ? this.resume?.copyWith()
          : resume,
      title: title ?? this.title,
      jobRole: jobRole ?? this.jobRole,
      experienceLevel: experienceLevel ?? this.experienceLevel,
      interviewType: interviewType ?? this.interviewType,
      difficulty: difficulty ?? this.difficulty,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      plannedQuestionCount: plannedQuestionCount ?? this.plannedQuestionCount,
      answerMode: answerMode ?? this.answerMode,
      subjects: subjects ?? this.subjects.map((e0) => e0).toList(),
      jobDescription: jobDescription is String?
          ? jobDescription
          : this.jobDescription,
      followUpsEnabled: followUpsEnabled ?? this.followUpsEnabled,
      hintsEnabled: hintsEnabled ?? this.hintsEnabled,
      timerEnabled: timerEnabled ?? this.timerEnabled,
      readAloudEnabled: readAloudEnabled ?? this.readAloudEnabled,
      status: status ?? this.status,
      questionSource: questionSource ?? this.questionSource,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      finalScore: finalScore is double? ? finalScore : this.finalScore,
      isDemo: isDemo ?? this.isDemo,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
