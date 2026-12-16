/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:interviewx_server/src/generated/protocol.dart' as _iip2l6mm;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'enums/answer_mode.dart' as _icgym6xw;
import 'enums/content_source.dart' as _ivdjcbga;
import 'enums/difficulty.dart' as _itkyyl7m;
import 'enums/experience_level.dart' as _is783gn9;
import 'enums/interview_type.dart' as _i2cc49ku;
import 'enums/session_status.dart' as _itpjy78q;
import 'resume_record.dart' as _i4uu234l;

abstract class InterviewSession
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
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
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      resumeId: jsonSerialization['resumeId'] as int?,
      resume: jsonSerialization['resume'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_i4uu234l.ResumeRecord>(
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
      subjects: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['subjects'],
      ),
      jobDescription: jsonSerialization['jobDescription'] as String?,
      followUpsEnabled: jsonSerialization['followUpsEnabled'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['followUpsEnabled'],
            ),
      hintsEnabled: jsonSerialization['hintsEnabled'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['hintsEnabled']),
      timerEnabled: jsonSerialization['timerEnabled'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['timerEnabled']),
      readAloudEnabled: jsonSerialization['readAloudEnabled'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDemo']),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = InterviewSessionTable();

  static const db = InterviewSessionRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [InterviewSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  InterviewSession copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedInterviewSession$authUser(),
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
    DateTime? completedAt = const _is.$UndefinedDateTime(),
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

  static InterviewSessionInclude include({
    _iacs.AuthUserInclude? authUser,
    _i4uu234l.ResumeRecordInclude? resume,
  }) {
    return InterviewSessionInclude._(
      authUser: authUser,
      resume: resume,
    );
  }

  static InterviewSessionIncludeList includeList({
    _is.WhereExpressionBuilder<InterviewSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewSessionTable>? orderBy,
    _is.OrderByListBuilder<InterviewSessionTable>? orderByList,
    InterviewSessionInclude? include,
  }) {
    return InterviewSessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InterviewSession.t),
      orderByList: orderByList?.call(InterviewSession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedInterviewSession$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedInterviewSession$authUser();
}

class _UndefinedInterviewSession$resume extends _is.UndefinedSentinel
    implements _i4uu234l.ResumeRecord {
  const _UndefinedInterviewSession$resume();
}

class _InterviewSessionImpl extends InterviewSession {
  _InterviewSessionImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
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
  @_is.useResult
  @override
  InterviewSession copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedInterviewSession$authUser(),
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
    DateTime? completedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return InterviewSession(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      resumeId: resumeId is int? ? resumeId : this.resumeId,
      resume: resume is _is.UndefinedSentinel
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
      completedAt: completedAt is _is.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class InterviewSessionUpdateTable
    extends _is.UpdateTable<InterviewSessionTable> {
  InterviewSessionUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<int, int> resumeId(int? value) => _is.ColumnValue(
    table.resumeId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> jobRole(String value) => _is.ColumnValue(
    table.jobRole,
    value,
  );

  _is.ColumnValue<_is783gn9.ExperienceLevel, _is783gn9.ExperienceLevel>
  experienceLevel(_is783gn9.ExperienceLevel value) => _is.ColumnValue(
    table.experienceLevel,
    value,
  );

  _is.ColumnValue<_i2cc49ku.InterviewType, _i2cc49ku.InterviewType>
  interviewType(_i2cc49ku.InterviewType value) => _is.ColumnValue(
    table.interviewType,
    value,
  );

  _is.ColumnValue<_itkyyl7m.Difficulty, _itkyyl7m.Difficulty> difficulty(
    _itkyyl7m.Difficulty value,
  ) => _is.ColumnValue(
    table.difficulty,
    value,
  );

  _is.ColumnValue<int, int> durationMinutes(int value) => _is.ColumnValue(
    table.durationMinutes,
    value,
  );

  _is.ColumnValue<int, int> plannedQuestionCount(int value) => _is.ColumnValue(
    table.plannedQuestionCount,
    value,
  );

  _is.ColumnValue<_icgym6xw.AnswerMode, _icgym6xw.AnswerMode> answerMode(
    _icgym6xw.AnswerMode value,
  ) => _is.ColumnValue(
    table.answerMode,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> subjects(List<String> value) =>
      _is.ColumnValue(
        table.subjects,
        value,
      );

  _is.ColumnValue<String, String> jobDescription(String? value) =>
      _is.ColumnValue(
        table.jobDescription,
        value,
      );

  _is.ColumnValue<bool, bool> followUpsEnabled(bool value) => _is.ColumnValue(
    table.followUpsEnabled,
    value,
  );

  _is.ColumnValue<bool, bool> hintsEnabled(bool value) => _is.ColumnValue(
    table.hintsEnabled,
    value,
  );

  _is.ColumnValue<bool, bool> timerEnabled(bool value) => _is.ColumnValue(
    table.timerEnabled,
    value,
  );

  _is.ColumnValue<bool, bool> readAloudEnabled(bool value) => _is.ColumnValue(
    table.readAloudEnabled,
    value,
  );

  _is.ColumnValue<_itpjy78q.SessionStatus, _itpjy78q.SessionStatus> status(
    _itpjy78q.SessionStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<_ivdjcbga.ContentSource, _ivdjcbga.ContentSource>
  questionSource(_ivdjcbga.ContentSource value) => _is.ColumnValue(
    table.questionSource,
    value,
  );

  _is.ColumnValue<int, int> elapsedSeconds(int value) => _is.ColumnValue(
    table.elapsedSeconds,
    value,
  );

  _is.ColumnValue<double, double> finalScore(double? value) => _is.ColumnValue(
    table.finalScore,
    value,
  );

  _is.ColumnValue<bool, bool> isDemo(bool value) => _is.ColumnValue(
    table.isDemo,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime value) =>
      _is.ColumnValue(
        table.startedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class InterviewSessionTable extends _is.Table<int?> {
  InterviewSessionTable({super.tableRelation})
    : super(tableName: 'interview_session') {
    updateTable = InterviewSessionUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    resumeId = _is.ColumnInt(
      'resumeId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    jobRole = _is.ColumnString(
      'jobRole',
      this,
    );
    experienceLevel = _is.ColumnEnum(
      'experienceLevel',
      this,
      _is.EnumSerialization.byName,
    );
    interviewType = _is.ColumnEnum(
      'interviewType',
      this,
      _is.EnumSerialization.byName,
    );
    difficulty = _is.ColumnEnum(
      'difficulty',
      this,
      _is.EnumSerialization.byName,
    );
    durationMinutes = _is.ColumnInt(
      'durationMinutes',
      this,
    );
    plannedQuestionCount = _is.ColumnInt(
      'plannedQuestionCount',
      this,
    );
    answerMode = _is.ColumnEnum(
      'answerMode',
      this,
      _is.EnumSerialization.byName,
    );
    subjects = _is.ColumnSerializable<List<String>>(
      'subjects',
      this,
    );
    jobDescription = _is.ColumnString(
      'jobDescription',
      this,
    );
    followUpsEnabled = _is.ColumnBool(
      'followUpsEnabled',
      this,
      hasDefault: true,
    );
    hintsEnabled = _is.ColumnBool(
      'hintsEnabled',
      this,
      hasDefault: true,
    );
    timerEnabled = _is.ColumnBool(
      'timerEnabled',
      this,
      hasDefault: true,
    );
    readAloudEnabled = _is.ColumnBool(
      'readAloudEnabled',
      this,
      hasDefault: true,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    questionSource = _is.ColumnEnum(
      'questionSource',
      this,
      _is.EnumSerialization.byName,
    );
    elapsedSeconds = _is.ColumnInt(
      'elapsedSeconds',
      this,
      hasDefault: true,
    );
    finalScore = _is.ColumnDouble(
      'finalScore',
      this,
    );
    isDemo = _is.ColumnBool(
      'isDemo',
      this,
      hasDefault: true,
    );
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
      hasDefault: true,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final InterviewSessionUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnInt resumeId;

  _i4uu234l.ResumeRecordTable? _resume;

  late final _is.ColumnString title;

  late final _is.ColumnString jobRole;

  late final _is.ColumnEnum<_is783gn9.ExperienceLevel> experienceLevel;

  late final _is.ColumnEnum<_i2cc49ku.InterviewType> interviewType;

  late final _is.ColumnEnum<_itkyyl7m.Difficulty> difficulty;

  late final _is.ColumnInt durationMinutes;

  late final _is.ColumnInt plannedQuestionCount;

  late final _is.ColumnEnum<_icgym6xw.AnswerMode> answerMode;

  late final _is.ColumnSerializable<List<String>> subjects;

  late final _is.ColumnString jobDescription;

  late final _is.ColumnBool followUpsEnabled;

  late final _is.ColumnBool hintsEnabled;

  late final _is.ColumnBool timerEnabled;

  late final _is.ColumnBool readAloudEnabled;

  late final _is.ColumnEnum<_itpjy78q.SessionStatus> status;

  late final _is.ColumnEnum<_ivdjcbga.ContentSource> questionSource;

  late final _is.ColumnInt elapsedSeconds;

  late final _is.ColumnDouble finalScore;

  late final _is.ColumnBool isDemo;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime completedAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: InterviewSession.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  _i4uu234l.ResumeRecordTable get resume {
    if (_resume != null) return _resume!;
    _resume = _is.createRelationTable(
      relationFieldName: 'resume',
      field: InterviewSession.t.resumeId,
      foreignField: _i4uu234l.ResumeRecord.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i4uu234l.ResumeRecordTable(tableRelation: foreignTableRelation),
    );
    return _resume!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    resumeId,
    title,
    jobRole,
    experienceLevel,
    interviewType,
    difficulty,
    durationMinutes,
    plannedQuestionCount,
    answerMode,
    subjects,
    jobDescription,
    followUpsEnabled,
    hintsEnabled,
    timerEnabled,
    readAloudEnabled,
    status,
    questionSource,
    elapsedSeconds,
    finalScore,
    isDemo,
    startedAt,
    completedAt,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    if (relationField == 'resume') {
      return resume;
    }
    return null;
  }
}

class InterviewSessionInclude extends _is.IncludeObject {
  InterviewSessionInclude._({
    _iacs.AuthUserInclude? authUser,
    _i4uu234l.ResumeRecordInclude? resume,
  }) {
    _authUser = authUser;
    _resume = resume;
  }

  _iacs.AuthUserInclude? _authUser;

  _i4uu234l.ResumeRecordInclude? _resume;

  @override
  Map<String, _is.Include?> get includes => {
    'authUser': _authUser,
    'resume': _resume,
  };

  @override
  _is.Table<int?> get table => InterviewSession.t;
}

class InterviewSessionIncludeList extends _is.IncludeList {
  InterviewSessionIncludeList._({
    _is.WhereExpressionBuilder<InterviewSessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(InterviewSession.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => InterviewSession.t;
}

class InterviewSessionRepository {
  const InterviewSessionRepository._();

  final attachRow = const InterviewSessionAttachRowRepository._();

  final detachRow = const InterviewSessionDetachRowRepository._();

  /// Returns a list of [InterviewSession]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<InterviewSession>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewSessionTable>? orderBy,
    _is.OrderByListBuilder<InterviewSessionTable>? orderByList,
    _is.Transaction? transaction,
    InterviewSessionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<InterviewSession>(
      where: where?.call(InterviewSession.t),
      orderBy: orderBy?.call(InterviewSession.t),
      orderByList: orderByList?.call(InterviewSession.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [InterviewSession]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `InterviewSession.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<InterviewSession>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewSessionTable>? orderBy,
    _is.OrderByListBuilder<InterviewSessionTable>? orderByList,
    InterviewSessionInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<InterviewSession>(
      where: where?.call(InterviewSession.t),
      orderBy: orderBy?.call(InterviewSession.t),
      orderByList: orderByList?.call(InterviewSession.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [InterviewSession] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<InterviewSession?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewSessionTable>? where,
    int? offset,
    _is.OrderByBuilder<InterviewSessionTable>? orderBy,
    _is.OrderByListBuilder<InterviewSessionTable>? orderByList,
    _is.Transaction? transaction,
    InterviewSessionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<InterviewSession>(
      where: where?.call(InterviewSession.t),
      orderBy: orderBy?.call(InterviewSession.t),
      orderByList: orderByList?.call(InterviewSession.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [InterviewSession] by its [id] or null if no such row exists.
  Future<InterviewSession?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    InterviewSessionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<InterviewSession>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [InterviewSession]s in the list and returns the inserted rows.
  ///
  /// The returned [InterviewSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewSession>> insert(
    _is.DatabaseSession session,
    List<InterviewSession> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<InterviewSession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [InterviewSession] and returns the inserted row.
  ///
  /// The returned [InterviewSession] will have its `id` field set.
  Future<InterviewSession> insertRow(
    _is.DatabaseSession session,
    InterviewSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<InterviewSession>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [InterviewSession]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [InterviewSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewSession>> upsert(
    _is.DatabaseSession session,
    List<InterviewSession> rows, {
    required _is.ColumnSelections<InterviewSessionTable> conflictColumns,
    _is.ColumnSelections<InterviewSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<InterviewSessionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<InterviewSession>(
      rows,
      conflictColumns: conflictColumns(InterviewSession.t),
      updateColumns: updateColumns?.call(InterviewSession.t),
      updateWhere: updateWhere?.call(InterviewSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [InterviewSession] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [InterviewSession] will have its `id` field set.
  Future<InterviewSession?> upsertRow(
    _is.DatabaseSession session,
    InterviewSession row, {
    required _is.ColumnSelections<InterviewSessionTable> conflictColumns,
    _is.ColumnSelections<InterviewSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<InterviewSessionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<InterviewSession>(
      row,
      conflictColumns: conflictColumns(InterviewSession.t),
      updateColumns: updateColumns?.call(InterviewSession.t),
      updateWhere: updateWhere?.call(InterviewSession.t),
      transaction: transaction,
    );
  }

  /// Updates all [InterviewSession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewSession>> update(
    _is.DatabaseSession session,
    List<InterviewSession> rows, {
    _is.ColumnSelections<InterviewSessionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<InterviewSession>(
      rows,
      columns: columns?.call(InterviewSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [InterviewSession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<InterviewSession> updateRow(
    _is.DatabaseSession session,
    InterviewSession row, {
    _is.ColumnSelections<InterviewSessionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<InterviewSession>(
      row,
      columns: columns?.call(InterviewSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [InterviewSession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<InterviewSession?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<InterviewSessionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<InterviewSession>(
      id,
      columnValues: columnValues(InterviewSession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [InterviewSession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewSession>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<InterviewSessionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<InterviewSessionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewSessionTable>? orderBy,
    _is.OrderByListBuilder<InterviewSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<InterviewSession>(
      columnValues: columnValues(InterviewSession.t.updateTable),
      where: where(InterviewSession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InterviewSession.t),
      orderByList: orderByList?.call(InterviewSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [InterviewSession]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewSession>> delete(
    _is.DatabaseSession session,
    List<InterviewSession> rows, {
    _is.OrderByBuilder<InterviewSessionTable>? orderBy,
    _is.OrderByListBuilder<InterviewSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<InterviewSession>(
      rows,
      orderBy: orderBy?.call(InterviewSession.t),
      orderByList: orderByList?.call(InterviewSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [InterviewSession].
  Future<InterviewSession> deleteRow(
    _is.DatabaseSession session,
    InterviewSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<InterviewSession>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewSession>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InterviewSessionTable> where,
    _is.OrderByBuilder<InterviewSessionTable>? orderBy,
    _is.OrderByListBuilder<InterviewSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<InterviewSession>(
      where: where(InterviewSession.t),
      orderBy: orderBy?.call(InterviewSession.t),
      orderByList: orderByList?.call(InterviewSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewSessionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<InterviewSession>(
      where: where?.call(InterviewSession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [InterviewSession] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InterviewSessionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<InterviewSession>(
      where: where(InterviewSession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class InterviewSessionAttachRowRepository {
  const InterviewSessionAttachRowRepository._();

  /// Creates a relation between the given [InterviewSession] and [AuthUser]
  /// by setting the [InterviewSession]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    InterviewSession interviewSession,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (interviewSession.id == null) {
      throw ArgumentError.notNull('interviewSession.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $interviewSession = interviewSession.copyWith(authUserId: authUser.id);
    await session.db.updateRow<InterviewSession>(
      $interviewSession,
      columns: [InterviewSession.t.authUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [InterviewSession] and [ResumeRecord]
  /// by setting the [InterviewSession]'s foreign key `resumeId` to refer to the [ResumeRecord].
  Future<void> resume(
    _is.DatabaseSession session,
    InterviewSession interviewSession,
    _i4uu234l.ResumeRecord resume, {
    _is.Transaction? transaction,
  }) async {
    if (interviewSession.id == null) {
      throw ArgumentError.notNull('interviewSession.id');
    }
    if (resume.id == null) {
      throw ArgumentError.notNull('resume.id');
    }

    var $interviewSession = interviewSession.copyWith(resumeId: resume.id);
    await session.db.updateRow<InterviewSession>(
      $interviewSession,
      columns: [InterviewSession.t.resumeId],
      transaction: transaction,
    );
  }
}

class InterviewSessionDetachRowRepository {
  const InterviewSessionDetachRowRepository._();

  /// Detaches the relation between this [InterviewSession] and the [ResumeRecord] set in `resume`
  /// by setting the [InterviewSession]'s foreign key `resumeId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> resume(
    _is.DatabaseSession session,
    InterviewSession interviewSession, {
    _is.Transaction? transaction,
  }) async {
    if (interviewSession.id == null) {
      throw ArgumentError.notNull('interviewSession.id');
    }

    var $interviewSession = interviewSession.copyWith(resumeId: null);
    await session.db.updateRow<InterviewSession>(
      $interviewSession,
      columns: [InterviewSession.t.resumeId],
      transaction: transaction,
    );
  }
}
