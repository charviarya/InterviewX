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
import 'enums/question_category.dart' as _i1jwn7ia;
import 'interview_session.dart' as _i9n1b78p;

abstract class InterviewQuestion
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  InterviewQuestion._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.interviewId,
    this.interview,
    required this.orderIndex,
    required this.text,
    required this.category,
    this.topic,
    this.hint,
    bool? isFollowUp,
    this.parentQuestionId,
    this.bankQuestionId,
    required this.source,
    DateTime? createdAt,
  }) : isFollowUp = isFollowUp ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory InterviewQuestion({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required int interviewId,
    _i9n1b78p.InterviewSession? interview,
    required int orderIndex,
    required String text,
    required _i1jwn7ia.QuestionCategory category,
    String? topic,
    String? hint,
    bool? isFollowUp,
    int? parentQuestionId,
    int? bankQuestionId,
    required _ivdjcbga.ContentSource source,
    DateTime? createdAt,
  }) = _InterviewQuestionImpl;

  factory InterviewQuestion.fromJson(Map<String, dynamic> jsonSerialization) {
    return InterviewQuestion(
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
      orderIndex: jsonSerialization['orderIndex'] as int,
      text: jsonSerialization['text'] as String,
      category: _i1jwn7ia.QuestionCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      topic: jsonSerialization['topic'] as String?,
      hint: jsonSerialization['hint'] as String?,
      isFollowUp: jsonSerialization['isFollowUp'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isFollowUp']),
      parentQuestionId: jsonSerialization['parentQuestionId'] as int?,
      bankQuestionId: jsonSerialization['bankQuestionId'] as int?,
      source: _ivdjcbga.ContentSource.fromJson(
        (jsonSerialization['source'] as String),
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = InterviewQuestionTable();

  static const db = InterviewQuestionRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

  int interviewId;

  _i9n1b78p.InterviewSession? interview;

  int orderIndex;

  String text;

  _i1jwn7ia.QuestionCategory category;

  String? topic;

  String? hint;

  bool isFollowUp;

  int? parentQuestionId;

  int? bankQuestionId;

  _ivdjcbga.ContentSource source;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [InterviewQuestion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  InterviewQuestion copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedInterviewQuestion$authUser(),
    int? interviewId,
    _i9n1b78p.InterviewSession? interview =
        const _UndefinedInterviewQuestion$interview(),
    int? orderIndex,
    String? text,
    _i1jwn7ia.QuestionCategory? category,
    String? topic,
    String? hint,
    bool? isFollowUp,
    int? parentQuestionId,
    int? bankQuestionId,
    _ivdjcbga.ContentSource? source,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InterviewQuestion',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'interviewId': interviewId,
      if (interview != null) 'interview': interview?.toJson(),
      'orderIndex': orderIndex,
      'text': text,
      'category': category.toJson(),
      if (topic != null) 'topic': topic,
      if (hint != null) 'hint': hint,
      'isFollowUp': isFollowUp,
      if (parentQuestionId != null) 'parentQuestionId': parentQuestionId,
      if (bankQuestionId != null) 'bankQuestionId': bankQuestionId,
      'source': source.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InterviewQuestion',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'interviewId': interviewId,
      if (interview != null) 'interview': interview?.toJsonForProtocol(),
      'orderIndex': orderIndex,
      'text': text,
      'category': category.toJson(),
      if (topic != null) 'topic': topic,
      if (hint != null) 'hint': hint,
      'isFollowUp': isFollowUp,
      if (parentQuestionId != null) 'parentQuestionId': parentQuestionId,
      if (bankQuestionId != null) 'bankQuestionId': bankQuestionId,
      'source': source.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static InterviewQuestionInclude include({
    _iacs.AuthUserInclude? authUser,
    _i9n1b78p.InterviewSessionInclude? interview,
  }) {
    return InterviewQuestionInclude._(
      authUser: authUser,
      interview: interview,
    );
  }

  static InterviewQuestionIncludeList includeList({
    _is.WhereExpressionBuilder<InterviewQuestionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewQuestionTable>? orderBy,
    _is.OrderByListBuilder<InterviewQuestionTable>? orderByList,
    InterviewQuestionInclude? include,
  }) {
    return InterviewQuestionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InterviewQuestion.t),
      orderByList: orderByList?.call(InterviewQuestion.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedInterviewQuestion$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedInterviewQuestion$authUser();
}

class _UndefinedInterviewQuestion$interview extends _is.UndefinedSentinel
    implements _i9n1b78p.InterviewSession {
  const _UndefinedInterviewQuestion$interview();
}

class _InterviewQuestionImpl extends InterviewQuestion {
  _InterviewQuestionImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required int interviewId,
    _i9n1b78p.InterviewSession? interview,
    required int orderIndex,
    required String text,
    required _i1jwn7ia.QuestionCategory category,
    String? topic,
    String? hint,
    bool? isFollowUp,
    int? parentQuestionId,
    int? bankQuestionId,
    required _ivdjcbga.ContentSource source,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         interviewId: interviewId,
         interview: interview,
         orderIndex: orderIndex,
         text: text,
         category: category,
         topic: topic,
         hint: hint,
         isFollowUp: isFollowUp,
         parentQuestionId: parentQuestionId,
         bankQuestionId: bankQuestionId,
         source: source,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [InterviewQuestion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  InterviewQuestion copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedInterviewQuestion$authUser(),
    int? interviewId,
    _i9n1b78p.InterviewSession? interview =
        const _UndefinedInterviewQuestion$interview(),
    int? orderIndex,
    String? text,
    _i1jwn7ia.QuestionCategory? category,
    Object? topic = _Undefined,
    Object? hint = _Undefined,
    bool? isFollowUp,
    Object? parentQuestionId = _Undefined,
    Object? bankQuestionId = _Undefined,
    _ivdjcbga.ContentSource? source,
    DateTime? createdAt,
  }) {
    return InterviewQuestion(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      interviewId: interviewId ?? this.interviewId,
      interview: interview is _is.UndefinedSentinel
          ? this.interview?.copyWith()
          : interview,
      orderIndex: orderIndex ?? this.orderIndex,
      text: text ?? this.text,
      category: category ?? this.category,
      topic: topic is String? ? topic : this.topic,
      hint: hint is String? ? hint : this.hint,
      isFollowUp: isFollowUp ?? this.isFollowUp,
      parentQuestionId: parentQuestionId is int?
          ? parentQuestionId
          : this.parentQuestionId,
      bankQuestionId: bankQuestionId is int?
          ? bankQuestionId
          : this.bankQuestionId,
      source: source ?? this.source,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class InterviewQuestionUpdateTable
    extends _is.UpdateTable<InterviewQuestionTable> {
  InterviewQuestionUpdateTable(super.table);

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

  _is.ColumnValue<int, int> orderIndex(int value) => _is.ColumnValue(
    table.orderIndex,
    value,
  );

  _is.ColumnValue<String, String> text(String value) => _is.ColumnValue(
    table.text,
    value,
  );

  _is.ColumnValue<_i1jwn7ia.QuestionCategory, _i1jwn7ia.QuestionCategory>
  category(_i1jwn7ia.QuestionCategory value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> topic(String? value) => _is.ColumnValue(
    table.topic,
    value,
  );

  _is.ColumnValue<String, String> hint(String? value) => _is.ColumnValue(
    table.hint,
    value,
  );

  _is.ColumnValue<bool, bool> isFollowUp(bool value) => _is.ColumnValue(
    table.isFollowUp,
    value,
  );

  _is.ColumnValue<int, int> parentQuestionId(int? value) => _is.ColumnValue(
    table.parentQuestionId,
    value,
  );

  _is.ColumnValue<int, int> bankQuestionId(int? value) => _is.ColumnValue(
    table.bankQuestionId,
    value,
  );

  _is.ColumnValue<_ivdjcbga.ContentSource, _ivdjcbga.ContentSource> source(
    _ivdjcbga.ContentSource value,
  ) => _is.ColumnValue(
    table.source,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class InterviewQuestionTable extends _is.Table<int?> {
  InterviewQuestionTable({super.tableRelation})
    : super(tableName: 'interview_question') {
    updateTable = InterviewQuestionUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    interviewId = _is.ColumnInt(
      'interviewId',
      this,
    );
    orderIndex = _is.ColumnInt(
      'orderIndex',
      this,
    );
    text = _is.ColumnString(
      'text',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    topic = _is.ColumnString(
      'topic',
      this,
    );
    hint = _is.ColumnString(
      'hint',
      this,
    );
    isFollowUp = _is.ColumnBool(
      'isFollowUp',
      this,
      hasDefault: true,
    );
    parentQuestionId = _is.ColumnInt(
      'parentQuestionId',
      this,
    );
    bankQuestionId = _is.ColumnInt(
      'bankQuestionId',
      this,
    );
    source = _is.ColumnEnum(
      'source',
      this,
      _is.EnumSerialization.byName,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final InterviewQuestionUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnInt interviewId;

  _i9n1b78p.InterviewSessionTable? _interview;

  late final _is.ColumnInt orderIndex;

  late final _is.ColumnString text;

  late final _is.ColumnEnum<_i1jwn7ia.QuestionCategory> category;

  late final _is.ColumnString topic;

  late final _is.ColumnString hint;

  late final _is.ColumnBool isFollowUp;

  late final _is.ColumnInt parentQuestionId;

  late final _is.ColumnInt bankQuestionId;

  late final _is.ColumnEnum<_ivdjcbga.ContentSource> source;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: InterviewQuestion.t.authUserId,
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
      field: InterviewQuestion.t.interviewId,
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
    orderIndex,
    text,
    category,
    topic,
    hint,
    isFollowUp,
    parentQuestionId,
    bankQuestionId,
    source,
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

class InterviewQuestionInclude extends _is.IncludeObject {
  InterviewQuestionInclude._({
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
  _is.Table<int?> get table => InterviewQuestion.t;
}

class InterviewQuestionIncludeList extends _is.IncludeList {
  InterviewQuestionIncludeList._({
    _is.WhereExpressionBuilder<InterviewQuestionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(InterviewQuestion.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => InterviewQuestion.t;
}

class InterviewQuestionRepository {
  const InterviewQuestionRepository._();

  final attachRow = const InterviewQuestionAttachRowRepository._();

  /// Returns a list of [InterviewQuestion]s matching the given query parameters.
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
  Future<List<InterviewQuestion>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewQuestionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewQuestionTable>? orderBy,
    _is.OrderByListBuilder<InterviewQuestionTable>? orderByList,
    _is.Transaction? transaction,
    InterviewQuestionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<InterviewQuestion>(
      where: where?.call(InterviewQuestion.t),
      orderBy: orderBy?.call(InterviewQuestion.t),
      orderByList: orderByList?.call(InterviewQuestion.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [InterviewQuestion]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `InterviewQuestion.t`.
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
  _ida.Stream<List<InterviewQuestion>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewQuestionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewQuestionTable>? orderBy,
    _is.OrderByListBuilder<InterviewQuestionTable>? orderByList,
    InterviewQuestionInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<InterviewQuestion>(
      where: where?.call(InterviewQuestion.t),
      orderBy: orderBy?.call(InterviewQuestion.t),
      orderByList: orderByList?.call(InterviewQuestion.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [InterviewQuestion] matching the given query parameters.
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
  Future<InterviewQuestion?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewQuestionTable>? where,
    int? offset,
    _is.OrderByBuilder<InterviewQuestionTable>? orderBy,
    _is.OrderByListBuilder<InterviewQuestionTable>? orderByList,
    _is.Transaction? transaction,
    InterviewQuestionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<InterviewQuestion>(
      where: where?.call(InterviewQuestion.t),
      orderBy: orderBy?.call(InterviewQuestion.t),
      orderByList: orderByList?.call(InterviewQuestion.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [InterviewQuestion] by its [id] or null if no such row exists.
  Future<InterviewQuestion?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    InterviewQuestionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<InterviewQuestion>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [InterviewQuestion]s in the list and returns the inserted rows.
  ///
  /// The returned [InterviewQuestion]s will have their `id` fields set.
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
  Future<List<InterviewQuestion>> insert(
    _is.DatabaseSession session,
    List<InterviewQuestion> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<InterviewQuestion>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [InterviewQuestion] and returns the inserted row.
  ///
  /// The returned [InterviewQuestion] will have its `id` field set.
  Future<InterviewQuestion> insertRow(
    _is.DatabaseSession session,
    InterviewQuestion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<InterviewQuestion>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [InterviewQuestion]s in the list and returns the resulting rows.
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
  /// The returned [InterviewQuestion]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewQuestion>> upsert(
    _is.DatabaseSession session,
    List<InterviewQuestion> rows, {
    required _is.ColumnSelections<InterviewQuestionTable> conflictColumns,
    _is.ColumnSelections<InterviewQuestionTable>? updateColumns,
    _is.WhereExpressionBuilder<InterviewQuestionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<InterviewQuestion>(
      rows,
      conflictColumns: conflictColumns(InterviewQuestion.t),
      updateColumns: updateColumns?.call(InterviewQuestion.t),
      updateWhere: updateWhere?.call(InterviewQuestion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [InterviewQuestion] and returns the resulting row.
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
  /// The returned [InterviewQuestion] will have its `id` field set.
  Future<InterviewQuestion?> upsertRow(
    _is.DatabaseSession session,
    InterviewQuestion row, {
    required _is.ColumnSelections<InterviewQuestionTable> conflictColumns,
    _is.ColumnSelections<InterviewQuestionTable>? updateColumns,
    _is.WhereExpressionBuilder<InterviewQuestionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<InterviewQuestion>(
      row,
      conflictColumns: conflictColumns(InterviewQuestion.t),
      updateColumns: updateColumns?.call(InterviewQuestion.t),
      updateWhere: updateWhere?.call(InterviewQuestion.t),
      transaction: transaction,
    );
  }

  /// Updates all [InterviewQuestion]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewQuestion>> update(
    _is.DatabaseSession session,
    List<InterviewQuestion> rows, {
    _is.ColumnSelections<InterviewQuestionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<InterviewQuestion>(
      rows,
      columns: columns?.call(InterviewQuestion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [InterviewQuestion]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<InterviewQuestion> updateRow(
    _is.DatabaseSession session,
    InterviewQuestion row, {
    _is.ColumnSelections<InterviewQuestionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<InterviewQuestion>(
      row,
      columns: columns?.call(InterviewQuestion.t),
      transaction: transaction,
    );
  }

  /// Updates a single [InterviewQuestion] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<InterviewQuestion?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<InterviewQuestionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<InterviewQuestion>(
      id,
      columnValues: columnValues(InterviewQuestion.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [InterviewQuestion]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InterviewQuestion>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<InterviewQuestionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<InterviewQuestionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InterviewQuestionTable>? orderBy,
    _is.OrderByListBuilder<InterviewQuestionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<InterviewQuestion>(
      columnValues: columnValues(InterviewQuestion.t.updateTable),
      where: where(InterviewQuestion.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InterviewQuestion.t),
      orderByList: orderByList?.call(InterviewQuestion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [InterviewQuestion]s in the list and returns the deleted rows.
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
  Future<List<InterviewQuestion>> delete(
    _is.DatabaseSession session,
    List<InterviewQuestion> rows, {
    _is.OrderByBuilder<InterviewQuestionTable>? orderBy,
    _is.OrderByListBuilder<InterviewQuestionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<InterviewQuestion>(
      rows,
      orderBy: orderBy?.call(InterviewQuestion.t),
      orderByList: orderByList?.call(InterviewQuestion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [InterviewQuestion].
  Future<InterviewQuestion> deleteRow(
    _is.DatabaseSession session,
    InterviewQuestion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<InterviewQuestion>(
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
  Future<List<InterviewQuestion>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InterviewQuestionTable> where,
    _is.OrderByBuilder<InterviewQuestionTable>? orderBy,
    _is.OrderByListBuilder<InterviewQuestionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<InterviewQuestion>(
      where: where(InterviewQuestion.t),
      orderBy: orderBy?.call(InterviewQuestion.t),
      orderByList: orderByList?.call(InterviewQuestion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InterviewQuestionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<InterviewQuestion>(
      where: where?.call(InterviewQuestion.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [InterviewQuestion] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InterviewQuestionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<InterviewQuestion>(
      where: where(InterviewQuestion.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class InterviewQuestionAttachRowRepository {
  const InterviewQuestionAttachRowRepository._();

  /// Creates a relation between the given [InterviewQuestion] and [AuthUser]
  /// by setting the [InterviewQuestion]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    InterviewQuestion interviewQuestion,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (interviewQuestion.id == null) {
      throw ArgumentError.notNull('interviewQuestion.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $interviewQuestion = interviewQuestion.copyWith(
      authUserId: authUser.id,
    );
    await session.db.updateRow<InterviewQuestion>(
      $interviewQuestion,
      columns: [InterviewQuestion.t.authUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [InterviewQuestion] and [InterviewSession]
  /// by setting the [InterviewQuestion]'s foreign key `interviewId` to refer to the [InterviewSession].
  Future<void> interview(
    _is.DatabaseSession session,
    InterviewQuestion interviewQuestion,
    _i9n1b78p.InterviewSession interview, {
    _is.Transaction? transaction,
  }) async {
    if (interviewQuestion.id == null) {
      throw ArgumentError.notNull('interviewQuestion.id');
    }
    if (interview.id == null) {
      throw ArgumentError.notNull('interview.id');
    }

    var $interviewQuestion = interviewQuestion.copyWith(
      interviewId: interview.id,
    );
    await session.db.updateRow<InterviewQuestion>(
      $interviewQuestion,
      columns: [InterviewQuestion.t.interviewId],
      transaction: transaction,
    );
  }
}
