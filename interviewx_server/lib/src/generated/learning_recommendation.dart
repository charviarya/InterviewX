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
import 'enums/recommendation_kind.dart' as _in356scn;

abstract class LearningRecommendation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  LearningRecommendation._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.kind,
    required this.title,
    required this.body,
    this.topic,
    int? priority,
    required this.source,
    bool? dismissed,
    DateTime? createdAt,
  }) : priority = priority ?? 0,
       dismissed = dismissed ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory LearningRecommendation({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required _in356scn.RecommendationKind kind,
    required String title,
    required String body,
    String? topic,
    int? priority,
    required _ivdjcbga.ContentSource source,
    bool? dismissed,
    DateTime? createdAt,
  }) = _LearningRecommendationImpl;

  factory LearningRecommendation.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return LearningRecommendation(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      kind: _in356scn.RecommendationKind.fromJson(
        (jsonSerialization['kind'] as String),
      ),
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      topic: jsonSerialization['topic'] as String?,
      priority: jsonSerialization['priority'] as int?,
      source: _ivdjcbga.ContentSource.fromJson(
        (jsonSerialization['source'] as String),
      ),
      dismissed: jsonSerialization['dismissed'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['dismissed']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = LearningRecommendationTable();

  static const db = LearningRecommendationRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

  _in356scn.RecommendationKind kind;

  String title;

  String body;

  String? topic;

  int priority;

  _ivdjcbga.ContentSource source;

  bool dismissed;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LearningRecommendation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LearningRecommendation copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser =
        const _UndefinedLearningRecommendation$authUser(),
    _in356scn.RecommendationKind? kind,
    String? title,
    String? body,
    String? topic,
    int? priority,
    _ivdjcbga.ContentSource? source,
    bool? dismissed,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearningRecommendation',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'kind': kind.toJson(),
      'title': title,
      'body': body,
      if (topic != null) 'topic': topic,
      'priority': priority,
      'source': source.toJson(),
      'dismissed': dismissed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LearningRecommendation',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'kind': kind.toJson(),
      'title': title,
      'body': body,
      if (topic != null) 'topic': topic,
      'priority': priority,
      'source': source.toJson(),
      'dismissed': dismissed,
      'createdAt': createdAt.toJson(),
    };
  }

  static LearningRecommendationInclude include({
    _iacs.AuthUserInclude? authUser,
  }) {
    return LearningRecommendationInclude._(authUser: authUser);
  }

  static LearningRecommendationIncludeList includeList({
    _is.WhereExpressionBuilder<LearningRecommendationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningRecommendationTable>? orderBy,
    _is.OrderByListBuilder<LearningRecommendationTable>? orderByList,
    LearningRecommendationInclude? include,
  }) {
    return LearningRecommendationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LearningRecommendation.t),
      orderByList: orderByList?.call(LearningRecommendation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedLearningRecommendation$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedLearningRecommendation$authUser();
}

class _LearningRecommendationImpl extends LearningRecommendation {
  _LearningRecommendationImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required _in356scn.RecommendationKind kind,
    required String title,
    required String body,
    String? topic,
    int? priority,
    required _ivdjcbga.ContentSource source,
    bool? dismissed,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         kind: kind,
         title: title,
         body: body,
         topic: topic,
         priority: priority,
         source: source,
         dismissed: dismissed,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [LearningRecommendation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LearningRecommendation copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser =
        const _UndefinedLearningRecommendation$authUser(),
    _in356scn.RecommendationKind? kind,
    String? title,
    String? body,
    Object? topic = _Undefined,
    int? priority,
    _ivdjcbga.ContentSource? source,
    bool? dismissed,
    DateTime? createdAt,
  }) {
    return LearningRecommendation(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      body: body ?? this.body,
      topic: topic is String? ? topic : this.topic,
      priority: priority ?? this.priority,
      source: source ?? this.source,
      dismissed: dismissed ?? this.dismissed,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class LearningRecommendationUpdateTable
    extends _is.UpdateTable<LearningRecommendationTable> {
  LearningRecommendationUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<_in356scn.RecommendationKind, _in356scn.RecommendationKind>
  kind(_in356scn.RecommendationKind value) => _is.ColumnValue(
    table.kind,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> body(String value) => _is.ColumnValue(
    table.body,
    value,
  );

  _is.ColumnValue<String, String> topic(String? value) => _is.ColumnValue(
    table.topic,
    value,
  );

  _is.ColumnValue<int, int> priority(int value) => _is.ColumnValue(
    table.priority,
    value,
  );

  _is.ColumnValue<_ivdjcbga.ContentSource, _ivdjcbga.ContentSource> source(
    _ivdjcbga.ContentSource value,
  ) => _is.ColumnValue(
    table.source,
    value,
  );

  _is.ColumnValue<bool, bool> dismissed(bool value) => _is.ColumnValue(
    table.dismissed,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class LearningRecommendationTable extends _is.Table<int?> {
  LearningRecommendationTable({super.tableRelation})
    : super(tableName: 'learning_recommendation') {
    updateTable = LearningRecommendationUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    kind = _is.ColumnEnum(
      'kind',
      this,
      _is.EnumSerialization.byName,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    body = _is.ColumnString(
      'body',
      this,
    );
    topic = _is.ColumnString(
      'topic',
      this,
    );
    priority = _is.ColumnInt(
      'priority',
      this,
      hasDefault: true,
    );
    source = _is.ColumnEnum(
      'source',
      this,
      _is.EnumSerialization.byName,
    );
    dismissed = _is.ColumnBool(
      'dismissed',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final LearningRecommendationUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnEnum<_in356scn.RecommendationKind> kind;

  late final _is.ColumnString title;

  late final _is.ColumnString body;

  late final _is.ColumnString topic;

  late final _is.ColumnInt priority;

  late final _is.ColumnEnum<_ivdjcbga.ContentSource> source;

  late final _is.ColumnBool dismissed;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: LearningRecommendation.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    kind,
    title,
    body,
    topic,
    priority,
    source,
    dismissed,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class LearningRecommendationInclude extends _is.IncludeObject {
  LearningRecommendationInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => LearningRecommendation.t;
}

class LearningRecommendationIncludeList extends _is.IncludeList {
  LearningRecommendationIncludeList._({
    _is.WhereExpressionBuilder<LearningRecommendationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LearningRecommendation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LearningRecommendation.t;
}

class LearningRecommendationRepository {
  const LearningRecommendationRepository._();

  final attachRow = const LearningRecommendationAttachRowRepository._();

  /// Returns a list of [LearningRecommendation]s matching the given query parameters.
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
  Future<List<LearningRecommendation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningRecommendationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningRecommendationTable>? orderBy,
    _is.OrderByListBuilder<LearningRecommendationTable>? orderByList,
    _is.Transaction? transaction,
    LearningRecommendationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LearningRecommendation>(
      where: where?.call(LearningRecommendation.t),
      orderBy: orderBy?.call(LearningRecommendation.t),
      orderByList: orderByList?.call(LearningRecommendation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LearningRecommendation]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LearningRecommendation.t`.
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
  _ida.Stream<List<LearningRecommendation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningRecommendationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningRecommendationTable>? orderBy,
    _is.OrderByListBuilder<LearningRecommendationTable>? orderByList,
    LearningRecommendationInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LearningRecommendation>(
      where: where?.call(LearningRecommendation.t),
      orderBy: orderBy?.call(LearningRecommendation.t),
      orderByList: orderByList?.call(LearningRecommendation.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LearningRecommendation] matching the given query parameters.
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
  Future<LearningRecommendation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningRecommendationTable>? where,
    int? offset,
    _is.OrderByBuilder<LearningRecommendationTable>? orderBy,
    _is.OrderByListBuilder<LearningRecommendationTable>? orderByList,
    _is.Transaction? transaction,
    LearningRecommendationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LearningRecommendation>(
      where: where?.call(LearningRecommendation.t),
      orderBy: orderBy?.call(LearningRecommendation.t),
      orderByList: orderByList?.call(LearningRecommendation.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LearningRecommendation] by its [id] or null if no such row exists.
  Future<LearningRecommendation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    LearningRecommendationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LearningRecommendation>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LearningRecommendation]s in the list and returns the inserted rows.
  ///
  /// The returned [LearningRecommendation]s will have their `id` fields set.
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
  Future<List<LearningRecommendation>> insert(
    _is.DatabaseSession session,
    List<LearningRecommendation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LearningRecommendation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LearningRecommendation] and returns the inserted row.
  ///
  /// The returned [LearningRecommendation] will have its `id` field set.
  Future<LearningRecommendation> insertRow(
    _is.DatabaseSession session,
    LearningRecommendation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LearningRecommendation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LearningRecommendation]s in the list and returns the resulting rows.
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
  /// The returned [LearningRecommendation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningRecommendation>> upsert(
    _is.DatabaseSession session,
    List<LearningRecommendation> rows, {
    required _is.ColumnSelections<LearningRecommendationTable> conflictColumns,
    _is.ColumnSelections<LearningRecommendationTable>? updateColumns,
    _is.WhereExpressionBuilder<LearningRecommendationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LearningRecommendation>(
      rows,
      conflictColumns: conflictColumns(LearningRecommendation.t),
      updateColumns: updateColumns?.call(LearningRecommendation.t),
      updateWhere: updateWhere?.call(LearningRecommendation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LearningRecommendation] and returns the resulting row.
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
  /// The returned [LearningRecommendation] will have its `id` field set.
  Future<LearningRecommendation?> upsertRow(
    _is.DatabaseSession session,
    LearningRecommendation row, {
    required _is.ColumnSelections<LearningRecommendationTable> conflictColumns,
    _is.ColumnSelections<LearningRecommendationTable>? updateColumns,
    _is.WhereExpressionBuilder<LearningRecommendationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LearningRecommendation>(
      row,
      conflictColumns: conflictColumns(LearningRecommendation.t),
      updateColumns: updateColumns?.call(LearningRecommendation.t),
      updateWhere: updateWhere?.call(LearningRecommendation.t),
      transaction: transaction,
    );
  }

  /// Updates all [LearningRecommendation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningRecommendation>> update(
    _is.DatabaseSession session,
    List<LearningRecommendation> rows, {
    _is.ColumnSelections<LearningRecommendationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LearningRecommendation>(
      rows,
      columns: columns?.call(LearningRecommendation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LearningRecommendation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LearningRecommendation> updateRow(
    _is.DatabaseSession session,
    LearningRecommendation row, {
    _is.ColumnSelections<LearningRecommendationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LearningRecommendation>(
      row,
      columns: columns?.call(LearningRecommendation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LearningRecommendation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LearningRecommendation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LearningRecommendationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LearningRecommendation>(
      id,
      columnValues: columnValues(LearningRecommendation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LearningRecommendation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningRecommendation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LearningRecommendationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<LearningRecommendationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningRecommendationTable>? orderBy,
    _is.OrderByListBuilder<LearningRecommendationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LearningRecommendation>(
      columnValues: columnValues(LearningRecommendation.t.updateTable),
      where: where(LearningRecommendation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LearningRecommendation.t),
      orderByList: orderByList?.call(LearningRecommendation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LearningRecommendation]s in the list and returns the deleted rows.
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
  Future<List<LearningRecommendation>> delete(
    _is.DatabaseSession session,
    List<LearningRecommendation> rows, {
    _is.OrderByBuilder<LearningRecommendationTable>? orderBy,
    _is.OrderByListBuilder<LearningRecommendationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LearningRecommendation>(
      rows,
      orderBy: orderBy?.call(LearningRecommendation.t),
      orderByList: orderByList?.call(LearningRecommendation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LearningRecommendation].
  Future<LearningRecommendation> deleteRow(
    _is.DatabaseSession session,
    LearningRecommendation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LearningRecommendation>(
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
  Future<List<LearningRecommendation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LearningRecommendationTable> where,
    _is.OrderByBuilder<LearningRecommendationTable>? orderBy,
    _is.OrderByListBuilder<LearningRecommendationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LearningRecommendation>(
      where: where(LearningRecommendation.t),
      orderBy: orderBy?.call(LearningRecommendation.t),
      orderByList: orderByList?.call(LearningRecommendation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningRecommendationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LearningRecommendation>(
      where: where?.call(LearningRecommendation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LearningRecommendation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LearningRecommendationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LearningRecommendation>(
      where: where(LearningRecommendation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class LearningRecommendationAttachRowRepository {
  const LearningRecommendationAttachRowRepository._();

  /// Creates a relation between the given [LearningRecommendation] and [AuthUser]
  /// by setting the [LearningRecommendation]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    LearningRecommendation learningRecommendation,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (learningRecommendation.id == null) {
      throw ArgumentError.notNull('learningRecommendation.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $learningRecommendation = learningRecommendation.copyWith(
      authUserId: authUser.id,
    );
    await session.db.updateRow<LearningRecommendation>(
      $learningRecommendation,
      columns: [LearningRecommendation.t.authUserId],
      transaction: transaction,
    );
  }
}
