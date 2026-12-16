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
import 'enums/content_source.dart' as _ivdjcbga;
import 'resume_record.dart' as _i4uu234l;

abstract class ResumeAnalysis
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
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
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      resumeId: jsonSerialization['resumeId'] as int,
      resume: jsonSerialization['resume'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_i4uu234l.ResumeRecord>(
              jsonSerialization['resume'],
            ),
      targetRole: jsonSerialization['targetRole'] as String?,
      summary: jsonSerialization['summary'] as String,
      skills: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['skills'],
      ),
      education: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['education'],
      ),
      projects: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['projects'],
      ),
      experience: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['experience'],
      ),
      certifications: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['certifications'],
      ),
      strengths: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['strengths'],
      ),
      improvements: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['improvements'],
      ),
      missingSkills: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['missingSkills'],
      ),
      recommendedQuestions: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['recommendedQuestions'],
      ),
      roleRelevanceScore: jsonSerialization['roleRelevanceScore'] as int?,
      source: _ivdjcbga.ContentSource.fromJson(
        (jsonSerialization['source'] as String),
      ),
      model: jsonSerialization['model'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ResumeAnalysisTable();

  static const db = ResumeAnalysisRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ResumeAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ResumeAnalysis copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedResumeAnalysis$authUser(),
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

  static ResumeAnalysisInclude include({
    _iacs.AuthUserInclude? authUser,
    _i4uu234l.ResumeRecordInclude? resume,
  }) {
    return ResumeAnalysisInclude._(
      authUser: authUser,
      resume: resume,
    );
  }

  static ResumeAnalysisIncludeList includeList({
    _is.WhereExpressionBuilder<ResumeAnalysisTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResumeAnalysisTable>? orderBy,
    _is.OrderByListBuilder<ResumeAnalysisTable>? orderByList,
    ResumeAnalysisInclude? include,
  }) {
    return ResumeAnalysisIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ResumeAnalysis.t),
      orderByList: orderByList?.call(ResumeAnalysis.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedResumeAnalysis$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedResumeAnalysis$authUser();
}

class _UndefinedResumeAnalysis$resume extends _is.UndefinedSentinel
    implements _i4uu234l.ResumeRecord {
  const _UndefinedResumeAnalysis$resume();
}

class _ResumeAnalysisImpl extends ResumeAnalysis {
  _ResumeAnalysisImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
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
  @_is.useResult
  @override
  ResumeAnalysis copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedResumeAnalysis$authUser(),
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
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      resumeId: resumeId ?? this.resumeId,
      resume: resume is _is.UndefinedSentinel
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

class ResumeAnalysisUpdateTable extends _is.UpdateTable<ResumeAnalysisTable> {
  ResumeAnalysisUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<int, int> resumeId(int value) => _is.ColumnValue(
    table.resumeId,
    value,
  );

  _is.ColumnValue<String, String> targetRole(String? value) => _is.ColumnValue(
    table.targetRole,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> skills(List<String> value) =>
      _is.ColumnValue(
        table.skills,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> education(List<String> value) =>
      _is.ColumnValue(
        table.education,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> projects(List<String> value) =>
      _is.ColumnValue(
        table.projects,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> experience(List<String> value) =>
      _is.ColumnValue(
        table.experience,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> certifications(
    List<String> value,
  ) => _is.ColumnValue(
    table.certifications,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> strengths(List<String> value) =>
      _is.ColumnValue(
        table.strengths,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> improvements(
    List<String> value,
  ) => _is.ColumnValue(
    table.improvements,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> missingSkills(
    List<String> value,
  ) => _is.ColumnValue(
    table.missingSkills,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> recommendedQuestions(
    List<String> value,
  ) => _is.ColumnValue(
    table.recommendedQuestions,
    value,
  );

  _is.ColumnValue<int, int> roleRelevanceScore(int? value) => _is.ColumnValue(
    table.roleRelevanceScore,
    value,
  );

  _is.ColumnValue<_ivdjcbga.ContentSource, _ivdjcbga.ContentSource> source(
    _ivdjcbga.ContentSource value,
  ) => _is.ColumnValue(
    table.source,
    value,
  );

  _is.ColumnValue<String, String> model(String? value) => _is.ColumnValue(
    table.model,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ResumeAnalysisTable extends _is.Table<int?> {
  ResumeAnalysisTable({super.tableRelation})
    : super(tableName: 'resume_analysis') {
    updateTable = ResumeAnalysisUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    resumeId = _is.ColumnInt(
      'resumeId',
      this,
    );
    targetRole = _is.ColumnString(
      'targetRole',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    skills = _is.ColumnSerializable<List<String>>(
      'skills',
      this,
    );
    education = _is.ColumnSerializable<List<String>>(
      'education',
      this,
    );
    projects = _is.ColumnSerializable<List<String>>(
      'projects',
      this,
    );
    experience = _is.ColumnSerializable<List<String>>(
      'experience',
      this,
    );
    certifications = _is.ColumnSerializable<List<String>>(
      'certifications',
      this,
    );
    strengths = _is.ColumnSerializable<List<String>>(
      'strengths',
      this,
    );
    improvements = _is.ColumnSerializable<List<String>>(
      'improvements',
      this,
    );
    missingSkills = _is.ColumnSerializable<List<String>>(
      'missingSkills',
      this,
    );
    recommendedQuestions = _is.ColumnSerializable<List<String>>(
      'recommendedQuestions',
      this,
    );
    roleRelevanceScore = _is.ColumnInt(
      'roleRelevanceScore',
      this,
    );
    source = _is.ColumnEnum(
      'source',
      this,
      _is.EnumSerialization.byName,
    );
    model = _is.ColumnString(
      'model',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ResumeAnalysisUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnInt resumeId;

  _i4uu234l.ResumeRecordTable? _resume;

  late final _is.ColumnString targetRole;

  late final _is.ColumnString summary;

  late final _is.ColumnSerializable<List<String>> skills;

  late final _is.ColumnSerializable<List<String>> education;

  late final _is.ColumnSerializable<List<String>> projects;

  late final _is.ColumnSerializable<List<String>> experience;

  late final _is.ColumnSerializable<List<String>> certifications;

  late final _is.ColumnSerializable<List<String>> strengths;

  late final _is.ColumnSerializable<List<String>> improvements;

  late final _is.ColumnSerializable<List<String>> missingSkills;

  late final _is.ColumnSerializable<List<String>> recommendedQuestions;

  /// 0-100, or null when the role has no skill profile (for example a custom role).
  late final _is.ColumnInt roleRelevanceScore;

  late final _is.ColumnEnum<_ivdjcbga.ContentSource> source;

  late final _is.ColumnString model;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: ResumeAnalysis.t.authUserId,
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
      field: ResumeAnalysis.t.resumeId,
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
    targetRole,
    summary,
    skills,
    education,
    projects,
    experience,
    certifications,
    strengths,
    improvements,
    missingSkills,
    recommendedQuestions,
    roleRelevanceScore,
    source,
    model,
    createdAt,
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

class ResumeAnalysisInclude extends _is.IncludeObject {
  ResumeAnalysisInclude._({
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
  _is.Table<int?> get table => ResumeAnalysis.t;
}

class ResumeAnalysisIncludeList extends _is.IncludeList {
  ResumeAnalysisIncludeList._({
    _is.WhereExpressionBuilder<ResumeAnalysisTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ResumeAnalysis.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ResumeAnalysis.t;
}

class ResumeAnalysisRepository {
  const ResumeAnalysisRepository._();

  final attachRow = const ResumeAnalysisAttachRowRepository._();

  /// Returns a list of [ResumeAnalysis]s matching the given query parameters.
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
  Future<List<ResumeAnalysis>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResumeAnalysisTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResumeAnalysisTable>? orderBy,
    _is.OrderByListBuilder<ResumeAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    ResumeAnalysisInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ResumeAnalysis>(
      where: where?.call(ResumeAnalysis.t),
      orderBy: orderBy?.call(ResumeAnalysis.t),
      orderByList: orderByList?.call(ResumeAnalysis.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ResumeAnalysis]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ResumeAnalysis.t`.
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
  _ida.Stream<List<ResumeAnalysis>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResumeAnalysisTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResumeAnalysisTable>? orderBy,
    _is.OrderByListBuilder<ResumeAnalysisTable>? orderByList,
    ResumeAnalysisInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ResumeAnalysis>(
      where: where?.call(ResumeAnalysis.t),
      orderBy: orderBy?.call(ResumeAnalysis.t),
      orderByList: orderByList?.call(ResumeAnalysis.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ResumeAnalysis] matching the given query parameters.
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
  Future<ResumeAnalysis?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResumeAnalysisTable>? where,
    int? offset,
    _is.OrderByBuilder<ResumeAnalysisTable>? orderBy,
    _is.OrderByListBuilder<ResumeAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    ResumeAnalysisInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ResumeAnalysis>(
      where: where?.call(ResumeAnalysis.t),
      orderBy: orderBy?.call(ResumeAnalysis.t),
      orderByList: orderByList?.call(ResumeAnalysis.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ResumeAnalysis] by its [id] or null if no such row exists.
  Future<ResumeAnalysis?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ResumeAnalysisInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ResumeAnalysis>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ResumeAnalysis]s in the list and returns the inserted rows.
  ///
  /// The returned [ResumeAnalysis]s will have their `id` fields set.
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
  Future<List<ResumeAnalysis>> insert(
    _is.DatabaseSession session,
    List<ResumeAnalysis> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ResumeAnalysis>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ResumeAnalysis] and returns the inserted row.
  ///
  /// The returned [ResumeAnalysis] will have its `id` field set.
  Future<ResumeAnalysis> insertRow(
    _is.DatabaseSession session,
    ResumeAnalysis row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ResumeAnalysis>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ResumeAnalysis]s in the list and returns the resulting rows.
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
  /// The returned [ResumeAnalysis]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ResumeAnalysis>> upsert(
    _is.DatabaseSession session,
    List<ResumeAnalysis> rows, {
    required _is.ColumnSelections<ResumeAnalysisTable> conflictColumns,
    _is.ColumnSelections<ResumeAnalysisTable>? updateColumns,
    _is.WhereExpressionBuilder<ResumeAnalysisTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ResumeAnalysis>(
      rows,
      conflictColumns: conflictColumns(ResumeAnalysis.t),
      updateColumns: updateColumns?.call(ResumeAnalysis.t),
      updateWhere: updateWhere?.call(ResumeAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ResumeAnalysis] and returns the resulting row.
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
  /// The returned [ResumeAnalysis] will have its `id` field set.
  Future<ResumeAnalysis?> upsertRow(
    _is.DatabaseSession session,
    ResumeAnalysis row, {
    required _is.ColumnSelections<ResumeAnalysisTable> conflictColumns,
    _is.ColumnSelections<ResumeAnalysisTable>? updateColumns,
    _is.WhereExpressionBuilder<ResumeAnalysisTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ResumeAnalysis>(
      row,
      conflictColumns: conflictColumns(ResumeAnalysis.t),
      updateColumns: updateColumns?.call(ResumeAnalysis.t),
      updateWhere: updateWhere?.call(ResumeAnalysis.t),
      transaction: transaction,
    );
  }

  /// Updates all [ResumeAnalysis]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ResumeAnalysis>> update(
    _is.DatabaseSession session,
    List<ResumeAnalysis> rows, {
    _is.ColumnSelections<ResumeAnalysisTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ResumeAnalysis>(
      rows,
      columns: columns?.call(ResumeAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ResumeAnalysis]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ResumeAnalysis> updateRow(
    _is.DatabaseSession session,
    ResumeAnalysis row, {
    _is.ColumnSelections<ResumeAnalysisTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ResumeAnalysis>(
      row,
      columns: columns?.call(ResumeAnalysis.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ResumeAnalysis] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ResumeAnalysis?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ResumeAnalysisUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ResumeAnalysis>(
      id,
      columnValues: columnValues(ResumeAnalysis.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ResumeAnalysis]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ResumeAnalysis>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ResumeAnalysisUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ResumeAnalysisTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResumeAnalysisTable>? orderBy,
    _is.OrderByListBuilder<ResumeAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ResumeAnalysis>(
      columnValues: columnValues(ResumeAnalysis.t.updateTable),
      where: where(ResumeAnalysis.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ResumeAnalysis.t),
      orderByList: orderByList?.call(ResumeAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ResumeAnalysis]s in the list and returns the deleted rows.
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
  Future<List<ResumeAnalysis>> delete(
    _is.DatabaseSession session,
    List<ResumeAnalysis> rows, {
    _is.OrderByBuilder<ResumeAnalysisTable>? orderBy,
    _is.OrderByListBuilder<ResumeAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ResumeAnalysis>(
      rows,
      orderBy: orderBy?.call(ResumeAnalysis.t),
      orderByList: orderByList?.call(ResumeAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ResumeAnalysis].
  Future<ResumeAnalysis> deleteRow(
    _is.DatabaseSession session,
    ResumeAnalysis row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ResumeAnalysis>(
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
  Future<List<ResumeAnalysis>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ResumeAnalysisTable> where,
    _is.OrderByBuilder<ResumeAnalysisTable>? orderBy,
    _is.OrderByListBuilder<ResumeAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ResumeAnalysis>(
      where: where(ResumeAnalysis.t),
      orderBy: orderBy?.call(ResumeAnalysis.t),
      orderByList: orderByList?.call(ResumeAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResumeAnalysisTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ResumeAnalysis>(
      where: where?.call(ResumeAnalysis.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ResumeAnalysis] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ResumeAnalysisTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ResumeAnalysis>(
      where: where(ResumeAnalysis.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ResumeAnalysisAttachRowRepository {
  const ResumeAnalysisAttachRowRepository._();

  /// Creates a relation between the given [ResumeAnalysis] and [AuthUser]
  /// by setting the [ResumeAnalysis]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    ResumeAnalysis resumeAnalysis,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (resumeAnalysis.id == null) {
      throw ArgumentError.notNull('resumeAnalysis.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $resumeAnalysis = resumeAnalysis.copyWith(authUserId: authUser.id);
    await session.db.updateRow<ResumeAnalysis>(
      $resumeAnalysis,
      columns: [ResumeAnalysis.t.authUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ResumeAnalysis] and [ResumeRecord]
  /// by setting the [ResumeAnalysis]'s foreign key `resumeId` to refer to the [ResumeRecord].
  Future<void> resume(
    _is.DatabaseSession session,
    ResumeAnalysis resumeAnalysis,
    _i4uu234l.ResumeRecord resume, {
    _is.Transaction? transaction,
  }) async {
    if (resumeAnalysis.id == null) {
      throw ArgumentError.notNull('resumeAnalysis.id');
    }
    if (resume.id == null) {
      throw ArgumentError.notNull('resume.id');
    }

    var $resumeAnalysis = resumeAnalysis.copyWith(resumeId: resume.id);
    await session.db.updateRow<ResumeAnalysis>(
      $resumeAnalysis,
      columns: [ResumeAnalysis.t.resumeId],
      transaction: transaction,
    );
  }
}
