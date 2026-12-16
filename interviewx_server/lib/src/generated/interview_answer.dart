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
import 'enums/answer_input_mode.dart' as _ibll8m77;
import 'interview_question.dart' as _i8k6iyqo;
import 'interview_session.dart' as _i9n1b78p;

abstract class InterviewAnswer
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  InterviewAnswer._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.interviewId,
    this.interview,
    required this.questionId,
    this.question,
    required this.text,
    _ibll8m77.AnswerInputMode? inputMode,
    bool? skipped,
    int? timeSpentSeconds,
    DateTime? submittedAt,
  }) : inputMode = inputMode ?? _ibll8m77.AnswerInputMode.text,
       skipped = skipped ?? false,
       timeSpentSeconds = timeSpentSeconds ?? 0,
       submittedAt = submittedAt ?? DateTime.now();

  factory InterviewAnswer({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required int interviewId,
    _i9n1b78p.InterviewSession? interview,
    required int questionId,
    _i8k6iyqo.InterviewQuestion? question,
    required String text,
    _ibll8m77.AnswerInputMode? inputMode,
    bool? skipped,
    int? timeSpentSeconds,
    DateTime? submittedAt,
  }) = _InterviewAnswerImpl;

  factory InterviewAnswer.fromJson(Map<String, dynamic> jsonSerialization) {
    return InterviewAnswer(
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
      questionId: jsonSerialization['questionId'] as int,
      question: jsonSerialization['question'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_i8k6iyqo.InterviewQuestion>(
              jsonSerialization['question'],
            ),
      text: jsonSerialization['text'] as String,
      inputMode: jsonSerialization['inputMode'] == null
          ? null
          : _ibll8m77.AnswerInputMode.fromJson(
              (jsonSerialization['inputMode'] as String),
            ),
      skipped: jsonSerialization['skipped'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['skipped']),
      timeSpentSeconds: jsonSerialization['timeSpentSeconds'] as int?,
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
    );
  }

  static final t = InterviewAnswerTable();

  static const db = InterviewAnswerRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

  int interviewId;

  _i9n1b78p.InterviewSession? interview;

  int questionId;

  _i8k6iyqo.InterviewQuestion? question;

  String text;

  _ibll8m77.AnswerInputMode inputMode;

  bool skipped;

  int timeSpentSeconds;

  DateTime submittedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [InterviewAnswer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  InterviewAnswer copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedInterviewAnswer$authUser(),
    int? interviewId,
    _i9n1b78p.InterviewSession? interview =
        const _UndefinedInterviewAnswer$interview(),
    int? questionId,
    _i8k6iyqo.InterviewQuestion? question =
        const _UndefinedInterviewAnswer$question(),
    String? text,
    _ibll8m77.AnswerInputMode? inputMode,
    bool? skipped,
    int? timeSpentSeconds,
    DateTime? submittedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InterviewAnswer',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'interviewId': interviewId,
      if (interview != null) 'interview': interview?.toJson(),
      'questionId': questionId,
      if (question != null) 'question': question?.toJson(),
      'text': text,
      'inputMode': inputMode.toJson(),
      'skipped': skipped,
      'timeSpentSeconds': timeSpentSeconds,
      'submittedAt': submittedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InterviewAnswer',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'interviewId': interviewId,
      if (interview != null) 'interview': interview?.toJsonForProtocol(),
      'questionId': questionId,
      if (question != null) 'question': question?.toJsonForProtocol(),
      'text': text,
      'inputMode': inputMode.toJson(),
      'skipped': skipped,
      'timeSpentSeconds': timeSpentSeconds,
      'submittedAt': submittedAt.toJson(),
    };
  }

  static InterviewAnswerInclude include({
    _iacs.AuthUserInclude? authUser,
    _i9n1b78p.InterviewSessionInclude? interview,
    _i8k6iyqo.InterviewQuestionInclude? question,
  }) {
    return InterviewAnswerInclude._(
      authUser: authUser,
      interview: interview,
      question: question,
    );
  }

  static InterviewAnswerIncludeList includeList({
    _is.WhereExpressionBuilder<InterviewAnswerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewAnswerTable>? orderBy,
    _is.OrderByListBuilder<InterviewAnswerTable>? orderByList,
    InterviewAnswerInclude? include,
  }) {
    return InterviewAnswerIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InterviewAnswer.t),
      orderByList: orderByList?.call(InterviewAnswer.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedInterviewAnswer$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedInterviewAnswer$authUser();
}

class _UndefinedInterviewAnswer$interview extends _is.UndefinedSentinel
    implements _i9n1b78p.InterviewSession {
  const _UndefinedInterviewAnswer$interview();
}

class _UndefinedInterviewAnswer$question extends _is.UndefinedSentinel
    implements _i8k6iyqo.InterviewQuestion {
  const _UndefinedInterviewAnswer$question();
}

class _InterviewAnswerImpl extends InterviewAnswer {
  _InterviewAnswerImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required int interviewId,
    _i9n1b78p.InterviewSession? interview,
    required int questionId,
    _i8k6iyqo.InterviewQuestion? question,
    required String text,
    _ibll8m77.AnswerInputMode? inputMode,
    bool? skipped,
    int? timeSpentSeconds,
    DateTime? submittedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         interviewId: interviewId,
         interview: interview,
         questionId: questionId,
         question: question,
         text: text,
         inputMode: inputMode,
         skipped: skipped,
         timeSpentSeconds: timeSpentSeconds,
         submittedAt: submittedAt,
       );

  /// Returns a shallow copy of this [InterviewAnswer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  InterviewAnswer copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedInterviewAnswer$authUser(),
    int? interviewId,
    _i9n1b78p.InterviewSession? interview =
        const _UndefinedInterviewAnswer$interview(),
    int? questionId,
    _i8k6iyqo.InterviewQuestion? question =
        const _UndefinedInterviewAnswer$question(),
    String? text,
    _ibll8m77.AnswerInputMode? inputMode,
    bool? skipped,
    int? timeSpentSeconds,
    DateTime? submittedAt,
  }) {
    return InterviewAnswer(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      interviewId: interviewId ?? this.interviewId,
      interview: interview is _is.UndefinedSentinel
          ? this.interview?.copyWith()
          : interview,
      questionId: questionId ?? this.questionId,
      question: question is _is.UndefinedSentinel
          ? this.question?.copyWith()
          : question,
      text: text ?? this.text,
      inputMode: inputMode ?? this.inputMode,
      skipped: skipped ?? this.skipped,
      timeSpentSeconds: timeSpentSeconds ?? this.timeSpentSeconds,
      submittedAt: submittedAt ?? this.submittedAt,
    );
  }
}

class InterviewAnswerUpdateTable extends _is.UpdateTable<InterviewAnswerTable> {
  InterviewAnswerUpdateTable(super.table);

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

  _is.ColumnValue<int, int> questionId(int value) => _is.ColumnValue(
    table.questionId,
    value,
  );

  _is.ColumnValue<String, String> text(String value) => _is.ColumnValue(
    table.text,
    value,
  );

  _is.ColumnValue<_ibll8m77.AnswerInputMode, _ibll8m77.AnswerInputMode>
  inputMode(_ibll8m77.AnswerInputMode value) => _is.ColumnValue(
    table.inputMode,
    value,
  );

  _is.ColumnValue<bool, bool> skipped(bool value) => _is.ColumnValue(
    table.skipped,
    value,
  );

  _is.ColumnValue<int, int> timeSpentSeconds(int value) => _is.ColumnValue(
    table.timeSpentSeconds,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> submittedAt(DateTime value) =>
      _is.ColumnValue(
        table.submittedAt,
        value,
      );
}

class InterviewAnswerTable extends _is.Table<int?> {
  InterviewAnswerTable({super.tableRelation})
    : super(tableName: 'interview_answer') {
    updateTable = InterviewAnswerUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    interviewId = _is.ColumnInt(
      'interviewId',
      this,
    );
    questionId = _is.ColumnInt(
      'questionId',
      this,
    );
    text = _is.ColumnString(
      'text',
      this,
    );
    inputMode = _is.ColumnEnum(
      'inputMode',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    skipped = _is.ColumnBool(
      'skipped',
      this,
      hasDefault: true,
    );
    timeSpentSeconds = _is.ColumnInt(
      'timeSpentSeconds',
      this,
      hasDefault: true,
    );
    submittedAt = _is.ColumnDateTime(
      'submittedAt',
      this,
      hasDefault: true,
    );
  }

  late final InterviewAnswerUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnInt interviewId;

  _i9n1b78p.InterviewSessionTable? _interview;

  late final _is.ColumnInt questionId;

  _i8k6iyqo.InterviewQuestionTable? _question;

  late final _is.ColumnString text;

  late final _is.ColumnEnum<_ibll8m77.AnswerInputMode> inputMode;

  late final _is.ColumnBool skipped;

  late final _is.ColumnInt timeSpentSeconds;

  late final _is.ColumnDateTime submittedAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: InterviewAnswer.t.authUserId,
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
      field: InterviewAnswer.t.interviewId,
      foreignField: _i9n1b78p.InterviewSession.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i9n1b78p.InterviewSessionTable(tableRelation: foreignTableRelation),
    );
    return _interview!;
  }

  _i8k6iyqo.InterviewQuestionTable get question {
    if (_question != null) return _question!;
    _question = _is.createRelationTable(
      relationFieldName: 'question',
      field: InterviewAnswer.t.questionId,
      foreignField: _i8k6iyqo.InterviewQuestion.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i8k6iyqo.InterviewQuestionTable(tableRelation: foreignTableRelation),
    );
    return _question!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    interviewId,
    questionId,
    text,
    inputMode,
    skipped,
    timeSpentSeconds,
    submittedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    if (relationField == 'interview') {
      return interview;
    }
    if (relationField == 'question') {
      return question;
    }
    return null;
  }
}

class InterviewAnswerInclude extends _is.IncludeObject {
  InterviewAnswerInclude._({
    _iacs.AuthUserInclude? authUser,
    _i9n1b78p.InterviewSessionInclude? interview,
    _i8k6iyqo.InterviewQuestionInclude? question,
  }) {
    _authUser = authUser;
    _interview = interview;
    _question = question;
  }

  _iacs.AuthUserInclude? _authUser;

  _i9n1b78p.InterviewSessionInclude? _interview;

  _i8k6iyqo.InterviewQuestionInclude? _question;

  @override
  Map<String, _is.Include?> get includes => {
    'authUser': _authUser,
    'interview': _interview,
    'question': _question,
  };

  @override
  _is.Table<int?> get table => InterviewAnswer.t;
}

class InterviewAnswerIncludeList extends _is.IncludeList {
  InterviewAnswerIncludeList._({
    _is.WhereExpressionBuilder<InterviewAnswerTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(InterviewAnswer.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => InterviewAnswer.t;
}

class InterviewAnswerRepository {
  const InterviewAnswerRepository._();

  final attachRow = const InterviewAnswerAttachRowRepository._();

  /// Returns a list of [InterviewAnswer]s matching the given query parameters.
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
  Future<List<InterviewAnswer>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewAnswerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewAnswerTable>? orderBy,
    _is.OrderByListBuilder<InterviewAnswerTable>? orderByList,
    _is.Transaction? transaction,
    InterviewAnswerInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<InterviewAnswer>(
      where: where?.call(InterviewAnswer.t),
      orderBy: orderBy?.call(InterviewAnswer.t),
      orderByList: orderByList?.call(InterviewAnswer.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [InterviewAnswer]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `InterviewAnswer.t`.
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
  _ida.Stream<List<InterviewAnswer>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewAnswerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewAnswerTable>? orderBy,
    _is.OrderByListBuilder<InterviewAnswerTable>? orderByList,
    InterviewAnswerInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<InterviewAnswer>(
      where: where?.call(InterviewAnswer.t),
      orderBy: orderBy?.call(InterviewAnswer.t),
      orderByList: orderByList?.call(InterviewAnswer.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [InterviewAnswer] matching the given query parameters.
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
  Future<InterviewAnswer?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewAnswerTable>? where,
    int? offset,
    _is.OrderByBuilder<InterviewAnswerTable>? orderBy,
    _is.OrderByListBuilder<InterviewAnswerTable>? orderByList,
    _is.Transaction? transaction,
    InterviewAnswerInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<InterviewAnswer>(
      where: where?.call(InterviewAnswer.t),
      orderBy: orderBy?.call(InterviewAnswer.t),
      orderByList: orderByList?.call(InterviewAnswer.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [InterviewAnswer] by its [id] or null if no such row exists.
  Future<InterviewAnswer?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    InterviewAnswerInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<InterviewAnswer>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [InterviewAnswer]s in the list and returns the inserted rows.
  ///
  /// The returned [InterviewAnswer]s will have their `id` fields set.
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
  Future<List<InterviewAnswer>> insert(
    _is.DatabaseSession session,
    List<InterviewAnswer> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<InterviewAnswer>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [InterviewAnswer] and returns the inserted row.
  ///
  /// The returned [InterviewAnswer] will have its `id` field set.
  Future<InterviewAnswer> insertRow(
    _is.DatabaseSession session,
    InterviewAnswer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<InterviewAnswer>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [InterviewAnswer]s in the list and returns the resulting rows.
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
  /// The returned [InterviewAnswer]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewAnswer>> upsert(
    _is.DatabaseSession session,
    List<InterviewAnswer> rows, {
    required _is.ColumnSelections<InterviewAnswerTable> conflictColumns,
    _is.ColumnSelections<InterviewAnswerTable>? updateColumns,
    _is.WhereExpressionBuilder<InterviewAnswerTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<InterviewAnswer>(
      rows,
      conflictColumns: conflictColumns(InterviewAnswer.t),
      updateColumns: updateColumns?.call(InterviewAnswer.t),
      updateWhere: updateWhere?.call(InterviewAnswer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [InterviewAnswer] and returns the resulting row.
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
  /// The returned [InterviewAnswer] will have its `id` field set.
  Future<InterviewAnswer?> upsertRow(
    _is.DatabaseSession session,
    InterviewAnswer row, {
    required _is.ColumnSelections<InterviewAnswerTable> conflictColumns,
    _is.ColumnSelections<InterviewAnswerTable>? updateColumns,
    _is.WhereExpressionBuilder<InterviewAnswerTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<InterviewAnswer>(
      row,
      conflictColumns: conflictColumns(InterviewAnswer.t),
      updateColumns: updateColumns?.call(InterviewAnswer.t),
      updateWhere: updateWhere?.call(InterviewAnswer.t),
      transaction: transaction,
    );
  }

  /// Updates all [InterviewAnswer]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewAnswer>> update(
    _is.DatabaseSession session,
    List<InterviewAnswer> rows, {
    _is.ColumnSelections<InterviewAnswerTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<InterviewAnswer>(
      rows,
      columns: columns?.call(InterviewAnswer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [InterviewAnswer]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<InterviewAnswer> updateRow(
    _is.DatabaseSession session,
    InterviewAnswer row, {
    _is.ColumnSelections<InterviewAnswerTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<InterviewAnswer>(
      row,
      columns: columns?.call(InterviewAnswer.t),
      transaction: transaction,
    );
  }

  /// Updates a single [InterviewAnswer] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<InterviewAnswer?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<InterviewAnswerUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<InterviewAnswer>(
      id,
      columnValues: columnValues(InterviewAnswer.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [InterviewAnswer]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewAnswer>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<InterviewAnswerUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<InterviewAnswerTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewAnswerTable>? orderBy,
    _is.OrderByListBuilder<InterviewAnswerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<InterviewAnswer>(
      columnValues: columnValues(InterviewAnswer.t.updateTable),
      where: where(InterviewAnswer.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InterviewAnswer.t),
      orderByList: orderByList?.call(InterviewAnswer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [InterviewAnswer]s in the list and returns the deleted rows.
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
  Future<List<InterviewAnswer>> delete(
    _is.DatabaseSession session,
    List<InterviewAnswer> rows, {
    _is.OrderByBuilder<InterviewAnswerTable>? orderBy,
    _is.OrderByListBuilder<InterviewAnswerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<InterviewAnswer>(
      rows,
      orderBy: orderBy?.call(InterviewAnswer.t),
      orderByList: orderByList?.call(InterviewAnswer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [InterviewAnswer].
  Future<InterviewAnswer> deleteRow(
    _is.DatabaseSession session,
    InterviewAnswer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<InterviewAnswer>(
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
  Future<List<InterviewAnswer>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InterviewAnswerTable> where,
    _is.OrderByBuilder<InterviewAnswerTable>? orderBy,
    _is.OrderByListBuilder<InterviewAnswerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<InterviewAnswer>(
      where: where(InterviewAnswer.t),
      orderBy: orderBy?.call(InterviewAnswer.t),
      orderByList: orderByList?.call(InterviewAnswer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewAnswerTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<InterviewAnswer>(
      where: where?.call(InterviewAnswer.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [InterviewAnswer] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InterviewAnswerTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<InterviewAnswer>(
      where: where(InterviewAnswer.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class InterviewAnswerAttachRowRepository {
  const InterviewAnswerAttachRowRepository._();

  /// Creates a relation between the given [InterviewAnswer] and [AuthUser]
  /// by setting the [InterviewAnswer]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    InterviewAnswer interviewAnswer,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (interviewAnswer.id == null) {
      throw ArgumentError.notNull('interviewAnswer.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $interviewAnswer = interviewAnswer.copyWith(authUserId: authUser.id);
    await session.db.updateRow<InterviewAnswer>(
      $interviewAnswer,
      columns: [InterviewAnswer.t.authUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [InterviewAnswer] and [InterviewSession]
  /// by setting the [InterviewAnswer]'s foreign key `interviewId` to refer to the [InterviewSession].
  Future<void> interview(
    _is.DatabaseSession session,
    InterviewAnswer interviewAnswer,
    _i9n1b78p.InterviewSession interview, {
    _is.Transaction? transaction,
  }) async {
    if (interviewAnswer.id == null) {
      throw ArgumentError.notNull('interviewAnswer.id');
    }
    if (interview.id == null) {
      throw ArgumentError.notNull('interview.id');
    }

    var $interviewAnswer = interviewAnswer.copyWith(interviewId: interview.id);
    await session.db.updateRow<InterviewAnswer>(
      $interviewAnswer,
      columns: [InterviewAnswer.t.interviewId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [InterviewAnswer] and [InterviewQuestion]
  /// by setting the [InterviewAnswer]'s foreign key `questionId` to refer to the [InterviewQuestion].
  Future<void> question(
    _is.DatabaseSession session,
    InterviewAnswer interviewAnswer,
    _i8k6iyqo.InterviewQuestion question, {
    _is.Transaction? transaction,
  }) async {
    if (interviewAnswer.id == null) {
      throw ArgumentError.notNull('interviewAnswer.id');
    }
    if (question.id == null) {
      throw ArgumentError.notNull('question.id');
    }

    var $interviewAnswer = interviewAnswer.copyWith(questionId: question.id);
    await session.db.updateRow<InterviewAnswer>(
      $interviewAnswer,
      columns: [InterviewAnswer.t.questionId],
      transaction: transaction,
    );
  }
}
