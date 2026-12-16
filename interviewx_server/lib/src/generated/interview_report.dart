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
import 'interview_session.dart' as _i9n1b78p;

abstract class InterviewReport
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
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
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      interviewId: jsonSerialization['interviewId'] as int,
      interview: jsonSerialization['interview'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_i9n1b78p.InterviewSession>(
              jsonSerialization['interview'],
            ),
      overallScore: (jsonSerialization['overallScore'] as num).toDouble(),
      technicalScore: (jsonSerialization['technicalScore'] as num?)?.toDouble(),
      hrScore: (jsonSerialization['hrScore'] as num?)?.toDouble(),
      communicationScore: (jsonSerialization['communicationScore'] as num?)
          ?.toDouble(),
      topicScores: _iip2l6mm.Protocol().deserialize<Map<String, double>>(
        jsonSerialization['topicScores'],
      ),
      summary: jsonSerialization['summary'] as String,
      strengths: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['strengths'],
      ),
      weaknesses: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['weaknesses'],
      ),
      recommendations: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['recommendations'],
      ),
      source: _ivdjcbga.ContentSource.fromJson(
        (jsonSerialization['source'] as String),
      ),
      model: jsonSerialization['model'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = InterviewReportTable();

  static const db = InterviewReportRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [InterviewReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  InterviewReport copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedInterviewReport$authUser(),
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

  static InterviewReportInclude include({
    _iacs.AuthUserInclude? authUser,
    _i9n1b78p.InterviewSessionInclude? interview,
  }) {
    return InterviewReportInclude._(
      authUser: authUser,
      interview: interview,
    );
  }

  static InterviewReportIncludeList includeList({
    _is.WhereExpressionBuilder<InterviewReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewReportTable>? orderBy,
    _is.OrderByListBuilder<InterviewReportTable>? orderByList,
    InterviewReportInclude? include,
  }) {
    return InterviewReportIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InterviewReport.t),
      orderByList: orderByList?.call(InterviewReport.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedInterviewReport$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedInterviewReport$authUser();
}

class _UndefinedInterviewReport$interview extends _is.UndefinedSentinel
    implements _i9n1b78p.InterviewSession {
  const _UndefinedInterviewReport$interview();
}

class _InterviewReportImpl extends InterviewReport {
  _InterviewReportImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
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
  @_is.useResult
  @override
  InterviewReport copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedInterviewReport$authUser(),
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
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      interviewId: interviewId ?? this.interviewId,
      interview: interview is _is.UndefinedSentinel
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

class InterviewReportUpdateTable extends _is.UpdateTable<InterviewReportTable> {
  InterviewReportUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<int, int> interviewId(int value) => _is.ColumnValue(
    table.interviewId,
    value,
  );

  _is.ColumnValue<double, double> overallScore(double value) => _is.ColumnValue(
    table.overallScore,
    value,
  );

  _is.ColumnValue<double, double> technicalScore(double? value) =>
      _is.ColumnValue(
        table.technicalScore,
        value,
      );

  _is.ColumnValue<double, double> hrScore(double? value) => _is.ColumnValue(
    table.hrScore,
    value,
  );

  _is.ColumnValue<double, double> communicationScore(double? value) =>
      _is.ColumnValue(
        table.communicationScore,
        value,
      );

  _is.ColumnValue<Map<String, double>, Map<String, double>> topicScores(
    Map<String, double> value,
  ) => _is.ColumnValue(
    table.topicScores,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> strengths(List<String> value) =>
      _is.ColumnValue(
        table.strengths,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> weaknesses(List<String> value) =>
      _is.ColumnValue(
        table.weaknesses,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> recommendations(
    List<String> value,
  ) => _is.ColumnValue(
    table.recommendations,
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

class InterviewReportTable extends _is.Table<int?> {
  InterviewReportTable({super.tableRelation})
    : super(tableName: 'interview_report') {
    updateTable = InterviewReportUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    interviewId = _is.ColumnInt(
      'interviewId',
      this,
    );
    overallScore = _is.ColumnDouble(
      'overallScore',
      this,
    );
    technicalScore = _is.ColumnDouble(
      'technicalScore',
      this,
    );
    hrScore = _is.ColumnDouble(
      'hrScore',
      this,
    );
    communicationScore = _is.ColumnDouble(
      'communicationScore',
      this,
    );
    topicScores = _is.ColumnSerializable<Map<String, double>>(
      'topicScores',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    strengths = _is.ColumnSerializable<List<String>>(
      'strengths',
      this,
    );
    weaknesses = _is.ColumnSerializable<List<String>>(
      'weaknesses',
      this,
    );
    recommendations = _is.ColumnSerializable<List<String>>(
      'recommendations',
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

  late final InterviewReportUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnInt interviewId;

  _i9n1b78p.InterviewSessionTable? _interview;

  late final _is.ColumnDouble overallScore;

  late final _is.ColumnDouble technicalScore;

  late final _is.ColumnDouble hrScore;

  late final _is.ColumnDouble communicationScore;

  late final _is.ColumnSerializable<Map<String, double>> topicScores;

  late final _is.ColumnString summary;

  late final _is.ColumnSerializable<List<String>> strengths;

  late final _is.ColumnSerializable<List<String>> weaknesses;

  late final _is.ColumnSerializable<List<String>> recommendations;

  late final _is.ColumnEnum<_ivdjcbga.ContentSource> source;

  late final _is.ColumnString model;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: InterviewReport.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  _i9n1b78p.InterviewSessionTable get interview {
    if (_interview != null) return _interview!;
    _interview = _is.createRelationTable(
      relationFieldName: 'interview',
      field: InterviewReport.t.interviewId,
      foreignField: _i9n1b78p.InterviewSession.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i9n1b78p.InterviewSessionTable(tableRelation: foreignTableRelation),
    );
    return _interview!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    interviewId,
    overallScore,
    technicalScore,
    hrScore,
    communicationScore,
    topicScores,
    summary,
    strengths,
    weaknesses,
    recommendations,
    source,
    model,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    if (relationField == 'interview') {
      return interview;
    }
    return null;
  }
}

class InterviewReportInclude extends _is.IncludeObject {
  InterviewReportInclude._({
    _iacs.AuthUserInclude? authUser,
    _i9n1b78p.InterviewSessionInclude? interview,
  }) {
    _authUser = authUser;
    _interview = interview;
  }

  _iacs.AuthUserInclude? _authUser;

  _i9n1b78p.InterviewSessionInclude? _interview;

  @override
  Map<String, _is.Include?> get includes => {
    'authUser': _authUser,
    'interview': _interview,
  };

  @override
  _is.Table<int?> get table => InterviewReport.t;
}

class InterviewReportIncludeList extends _is.IncludeList {
  InterviewReportIncludeList._({
    _is.WhereExpressionBuilder<InterviewReportTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(InterviewReport.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => InterviewReport.t;
}

class InterviewReportRepository {
  const InterviewReportRepository._();

  final attachRow = const InterviewReportAttachRowRepository._();

  /// Returns a list of [InterviewReport]s matching the given query parameters.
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
  Future<List<InterviewReport>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewReportTable>? orderBy,
    _is.OrderByListBuilder<InterviewReportTable>? orderByList,
    _is.Transaction? transaction,
    InterviewReportInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<InterviewReport>(
      where: where?.call(InterviewReport.t),
      orderBy: orderBy?.call(InterviewReport.t),
      orderByList: orderByList?.call(InterviewReport.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [InterviewReport]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `InterviewReport.t`.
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
  _ida.Stream<List<InterviewReport>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewReportTable>? orderBy,
    _is.OrderByListBuilder<InterviewReportTable>? orderByList,
    InterviewReportInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<InterviewReport>(
      where: where?.call(InterviewReport.t),
      orderBy: orderBy?.call(InterviewReport.t),
      orderByList: orderByList?.call(InterviewReport.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [InterviewReport] matching the given query parameters.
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
  Future<InterviewReport?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewReportTable>? where,
    int? offset,
    _is.OrderByBuilder<InterviewReportTable>? orderBy,
    _is.OrderByListBuilder<InterviewReportTable>? orderByList,
    _is.Transaction? transaction,
    InterviewReportInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<InterviewReport>(
      where: where?.call(InterviewReport.t),
      orderBy: orderBy?.call(InterviewReport.t),
      orderByList: orderByList?.call(InterviewReport.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [InterviewReport] by its [id] or null if no such row exists.
  Future<InterviewReport?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    InterviewReportInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<InterviewReport>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [InterviewReport]s in the list and returns the inserted rows.
  ///
  /// The returned [InterviewReport]s will have their `id` fields set.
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
  Future<List<InterviewReport>> insert(
    _is.DatabaseSession session,
    List<InterviewReport> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<InterviewReport>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [InterviewReport] and returns the inserted row.
  ///
  /// The returned [InterviewReport] will have its `id` field set.
  Future<InterviewReport> insertRow(
    _is.DatabaseSession session,
    InterviewReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<InterviewReport>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [InterviewReport]s in the list and returns the resulting rows.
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
  /// The returned [InterviewReport]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewReport>> upsert(
    _is.DatabaseSession session,
    List<InterviewReport> rows, {
    required _is.ColumnSelections<InterviewReportTable> conflictColumns,
    _is.ColumnSelections<InterviewReportTable>? updateColumns,
    _is.WhereExpressionBuilder<InterviewReportTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<InterviewReport>(
      rows,
      conflictColumns: conflictColumns(InterviewReport.t),
      updateColumns: updateColumns?.call(InterviewReport.t),
      updateWhere: updateWhere?.call(InterviewReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [InterviewReport] and returns the resulting row.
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
  /// The returned [InterviewReport] will have its `id` field set.
  Future<InterviewReport?> upsertRow(
    _is.DatabaseSession session,
    InterviewReport row, {
    required _is.ColumnSelections<InterviewReportTable> conflictColumns,
    _is.ColumnSelections<InterviewReportTable>? updateColumns,
    _is.WhereExpressionBuilder<InterviewReportTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<InterviewReport>(
      row,
      conflictColumns: conflictColumns(InterviewReport.t),
      updateColumns: updateColumns?.call(InterviewReport.t),
      updateWhere: updateWhere?.call(InterviewReport.t),
      transaction: transaction,
    );
  }

  /// Updates all [InterviewReport]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewReport>> update(
    _is.DatabaseSession session,
    List<InterviewReport> rows, {
    _is.ColumnSelections<InterviewReportTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<InterviewReport>(
      rows,
      columns: columns?.call(InterviewReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [InterviewReport]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<InterviewReport> updateRow(
    _is.DatabaseSession session,
    InterviewReport row, {
    _is.ColumnSelections<InterviewReportTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<InterviewReport>(
      row,
      columns: columns?.call(InterviewReport.t),
      transaction: transaction,
    );
  }

  /// Updates a single [InterviewReport] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<InterviewReport?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<InterviewReportUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<InterviewReport>(
      id,
      columnValues: columnValues(InterviewReport.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [InterviewReport]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewReport>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<InterviewReportUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<InterviewReportTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewReportTable>? orderBy,
    _is.OrderByListBuilder<InterviewReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<InterviewReport>(
      columnValues: columnValues(InterviewReport.t.updateTable),
      where: where(InterviewReport.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InterviewReport.t),
      orderByList: orderByList?.call(InterviewReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [InterviewReport]s in the list and returns the deleted rows.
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
  Future<List<InterviewReport>> delete(
    _is.DatabaseSession session,
    List<InterviewReport> rows, {
    _is.OrderByBuilder<InterviewReportTable>? orderBy,
    _is.OrderByListBuilder<InterviewReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<InterviewReport>(
      rows,
      orderBy: orderBy?.call(InterviewReport.t),
      orderByList: orderByList?.call(InterviewReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [InterviewReport].
  Future<InterviewReport> deleteRow(
    _is.DatabaseSession session,
    InterviewReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<InterviewReport>(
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
  Future<List<InterviewReport>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InterviewReportTable> where,
    _is.OrderByBuilder<InterviewReportTable>? orderBy,
    _is.OrderByListBuilder<InterviewReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<InterviewReport>(
      where: where(InterviewReport.t),
      orderBy: orderBy?.call(InterviewReport.t),
      orderByList: orderByList?.call(InterviewReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewReportTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<InterviewReport>(
      where: where?.call(InterviewReport.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [InterviewReport] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InterviewReportTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<InterviewReport>(
      where: where(InterviewReport.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class InterviewReportAttachRowRepository {
  const InterviewReportAttachRowRepository._();

  /// Creates a relation between the given [InterviewReport] and [AuthUser]
  /// by setting the [InterviewReport]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    InterviewReport interviewReport,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (interviewReport.id == null) {
      throw ArgumentError.notNull('interviewReport.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $interviewReport = interviewReport.copyWith(authUserId: authUser.id);
    await session.db.updateRow<InterviewReport>(
      $interviewReport,
      columns: [InterviewReport.t.authUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [InterviewReport] and [InterviewSession]
  /// by setting the [InterviewReport]'s foreign key `interviewId` to refer to the [InterviewSession].
  Future<void> interview(
    _is.DatabaseSession session,
    InterviewReport interviewReport,
    _i9n1b78p.InterviewSession interview, {
    _is.Transaction? transaction,
  }) async {
    if (interviewReport.id == null) {
      throw ArgumentError.notNull('interviewReport.id');
    }
    if (interview.id == null) {
      throw ArgumentError.notNull('interview.id');
    }

    var $interviewReport = interviewReport.copyWith(interviewId: interview.id);
    await session.db.updateRow<InterviewReport>(
      $interviewReport,
      columns: [InterviewReport.t.interviewId],
      transaction: transaction,
    );
  }
}
