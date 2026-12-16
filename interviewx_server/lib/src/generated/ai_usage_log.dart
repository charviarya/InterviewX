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
import 'enums/ai_task.dart' as _icvu4qwl;

abstract class AiUsageLog
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AiUsageLog._({
    this.id,
    this.authUserId,
    this.authUser,
    required this.task,
    required this.model,
    int? promptTokens,
    int? completionTokens,
    int? latencyMs,
    required this.success,
    this.errorCode,
    DateTime? createdAt,
  }) : promptTokens = promptTokens ?? 0,
       completionTokens = completionTokens ?? 0,
       latencyMs = latencyMs ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory AiUsageLog({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser,
    required _icvu4qwl.AiTask task,
    required String model,
    int? promptTokens,
    int? completionTokens,
    int? latencyMs,
    required bool success,
    String? errorCode,
    DateTime? createdAt,
  }) = _AiUsageLogImpl;

  factory AiUsageLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return AiUsageLog(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['authUserId'],
            ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      task: _icvu4qwl.AiTask.fromJson((jsonSerialization['task'] as String)),
      model: jsonSerialization['model'] as String,
      promptTokens: jsonSerialization['promptTokens'] as int?,
      completionTokens: jsonSerialization['completionTokens'] as int?,
      latencyMs: jsonSerialization['latencyMs'] as int?,
      success: _is.BoolJsonExtension.fromJson(jsonSerialization['success']),
      errorCode: jsonSerialization['errorCode'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = AiUsageLogTable();

  static const db = AiUsageLogRepository._();

  @override
  int? id;

  _is.UuidValue? authUserId;

  _iacs.AuthUser? authUser;

  _icvu4qwl.AiTask task;

  String model;

  int promptTokens;

  int completionTokens;

  int latencyMs;

  bool success;

  String? errorCode;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AiUsageLog]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AiUsageLog copyWith({
    int? id,
    _is.UuidValue? authUserId = const _is.$UndefinedUuidValue(),
    _iacs.AuthUser? authUser = const _UndefinedAiUsageLog$authUser(),
    _icvu4qwl.AiTask? task,
    String? model,
    int? promptTokens,
    int? completionTokens,
    int? latencyMs,
    bool? success,
    String? errorCode,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AiUsageLog',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'task': task.toJson(),
      'model': model,
      'promptTokens': promptTokens,
      'completionTokens': completionTokens,
      'latencyMs': latencyMs,
      'success': success,
      if (errorCode != null) 'errorCode': errorCode,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AiUsageLog',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'task': task.toJson(),
      'model': model,
      'promptTokens': promptTokens,
      'completionTokens': completionTokens,
      'latencyMs': latencyMs,
      'success': success,
      if (errorCode != null) 'errorCode': errorCode,
      'createdAt': createdAt.toJson(),
    };
  }

  static AiUsageLogInclude include({_iacs.AuthUserInclude? authUser}) {
    return AiUsageLogInclude._(authUser: authUser);
  }

  static AiUsageLogIncludeList includeList({
    _is.WhereExpressionBuilder<AiUsageLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AiUsageLogTable>? orderBy,
    _is.OrderByListBuilder<AiUsageLogTable>? orderByList,
    AiUsageLogInclude? include,
  }) {
    return AiUsageLogIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AiUsageLog.t),
      orderByList: orderByList?.call(AiUsageLog.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedAiUsageLog$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedAiUsageLog$authUser();
}

class _AiUsageLogImpl extends AiUsageLog {
  _AiUsageLogImpl({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser,
    required _icvu4qwl.AiTask task,
    required String model,
    int? promptTokens,
    int? completionTokens,
    int? latencyMs,
    required bool success,
    String? errorCode,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         task: task,
         model: model,
         promptTokens: promptTokens,
         completionTokens: completionTokens,
         latencyMs: latencyMs,
         success: success,
         errorCode: errorCode,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AiUsageLog]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AiUsageLog copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId = const _is.$UndefinedUuidValue(),
    _iacs.AuthUser? authUser = const _UndefinedAiUsageLog$authUser(),
    _icvu4qwl.AiTask? task,
    String? model,
    int? promptTokens,
    int? completionTokens,
    int? latencyMs,
    bool? success,
    Object? errorCode = _Undefined,
    DateTime? createdAt,
  }) {
    return AiUsageLog(
      id: id is int? ? id : this.id,
      authUserId: authUserId is _is.UndefinedSentinel
          ? this.authUserId
          : authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      task: task ?? this.task,
      model: model ?? this.model,
      promptTokens: promptTokens ?? this.promptTokens,
      completionTokens: completionTokens ?? this.completionTokens,
      latencyMs: latencyMs ?? this.latencyMs,
      success: success ?? this.success,
      errorCode: errorCode is String? ? errorCode : this.errorCode,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class AiUsageLogUpdateTable extends _is.UpdateTable<AiUsageLogTable> {
  AiUsageLogUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<_icvu4qwl.AiTask, _icvu4qwl.AiTask> task(
    _icvu4qwl.AiTask value,
  ) => _is.ColumnValue(
    table.task,
    value,
  );

  _is.ColumnValue<String, String> model(String value) => _is.ColumnValue(
    table.model,
    value,
  );

  _is.ColumnValue<int, int> promptTokens(int value) => _is.ColumnValue(
    table.promptTokens,
    value,
  );

  _is.ColumnValue<int, int> completionTokens(int value) => _is.ColumnValue(
    table.completionTokens,
    value,
  );

  _is.ColumnValue<int, int> latencyMs(int value) => _is.ColumnValue(
    table.latencyMs,
    value,
  );

  _is.ColumnValue<bool, bool> success(bool value) => _is.ColumnValue(
    table.success,
    value,
  );

  _is.ColumnValue<String, String> errorCode(String? value) => _is.ColumnValue(
    table.errorCode,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class AiUsageLogTable extends _is.Table<int?> {
  AiUsageLogTable({super.tableRelation}) : super(tableName: 'ai_usage_log') {
    updateTable = AiUsageLogUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    task = _is.ColumnEnum(
      'task',
      this,
      _is.EnumSerialization.byName,
    );
    model = _is.ColumnString(
      'model',
      this,
    );
    promptTokens = _is.ColumnInt(
      'promptTokens',
      this,
      hasDefault: true,
    );
    completionTokens = _is.ColumnInt(
      'completionTokens',
      this,
      hasDefault: true,
    );
    latencyMs = _is.ColumnInt(
      'latencyMs',
      this,
      hasDefault: true,
    );
    success = _is.ColumnBool(
      'success',
      this,
    );
    errorCode = _is.ColumnString(
      'errorCode',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final AiUsageLogUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnEnum<_icvu4qwl.AiTask> task;

  late final _is.ColumnString model;

  late final _is.ColumnInt promptTokens;

  late final _is.ColumnInt completionTokens;

  late final _is.ColumnInt latencyMs;

  late final _is.ColumnBool success;

  late final _is.ColumnString errorCode;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: AiUsageLog.t.authUserId,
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
    task,
    model,
    promptTokens,
    completionTokens,
    latencyMs,
    success,
    errorCode,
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

class AiUsageLogInclude extends _is.IncludeObject {
  AiUsageLogInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => AiUsageLog.t;
}

class AiUsageLogIncludeList extends _is.IncludeList {
  AiUsageLogIncludeList._({
    _is.WhereExpressionBuilder<AiUsageLogTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AiUsageLog.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AiUsageLog.t;
}

class AiUsageLogRepository {
  const AiUsageLogRepository._();

  final attachRow = const AiUsageLogAttachRowRepository._();

  final detachRow = const AiUsageLogDetachRowRepository._();

  /// Returns a list of [AiUsageLog]s matching the given query parameters.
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
  Future<List<AiUsageLog>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AiUsageLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AiUsageLogTable>? orderBy,
    _is.OrderByListBuilder<AiUsageLogTable>? orderByList,
    _is.Transaction? transaction,
    AiUsageLogInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AiUsageLog>(
      where: where?.call(AiUsageLog.t),
      orderBy: orderBy?.call(AiUsageLog.t),
      orderByList: orderByList?.call(AiUsageLog.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AiUsageLog]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AiUsageLog.t`.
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
  _ida.Stream<List<AiUsageLog>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AiUsageLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AiUsageLogTable>? orderBy,
    _is.OrderByListBuilder<AiUsageLogTable>? orderByList,
    AiUsageLogInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AiUsageLog>(
      where: where?.call(AiUsageLog.t),
      orderBy: orderBy?.call(AiUsageLog.t),
      orderByList: orderByList?.call(AiUsageLog.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AiUsageLog] matching the given query parameters.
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
  Future<AiUsageLog?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AiUsageLogTable>? where,
    int? offset,
    _is.OrderByBuilder<AiUsageLogTable>? orderBy,
    _is.OrderByListBuilder<AiUsageLogTable>? orderByList,
    _is.Transaction? transaction,
    AiUsageLogInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AiUsageLog>(
      where: where?.call(AiUsageLog.t),
      orderBy: orderBy?.call(AiUsageLog.t),
      orderByList: orderByList?.call(AiUsageLog.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AiUsageLog] by its [id] or null if no such row exists.
  Future<AiUsageLog?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    AiUsageLogInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AiUsageLog>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AiUsageLog]s in the list and returns the inserted rows.
  ///
  /// The returned [AiUsageLog]s will have their `id` fields set.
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
  Future<List<AiUsageLog>> insert(
    _is.DatabaseSession session,
    List<AiUsageLog> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AiUsageLog>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AiUsageLog] and returns the inserted row.
  ///
  /// The returned [AiUsageLog] will have its `id` field set.
  Future<AiUsageLog> insertRow(
    _is.DatabaseSession session,
    AiUsageLog row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AiUsageLog>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AiUsageLog]s in the list and returns the resulting rows.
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
  /// The returned [AiUsageLog]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AiUsageLog>> upsert(
    _is.DatabaseSession session,
    List<AiUsageLog> rows, {
    required _is.ColumnSelections<AiUsageLogTable> conflictColumns,
    _is.ColumnSelections<AiUsageLogTable>? updateColumns,
    _is.WhereExpressionBuilder<AiUsageLogTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AiUsageLog>(
      rows,
      conflictColumns: conflictColumns(AiUsageLog.t),
      updateColumns: updateColumns?.call(AiUsageLog.t),
      updateWhere: updateWhere?.call(AiUsageLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AiUsageLog] and returns the resulting row.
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
  /// The returned [AiUsageLog] will have its `id` field set.
  Future<AiUsageLog?> upsertRow(
    _is.DatabaseSession session,
    AiUsageLog row, {
    required _is.ColumnSelections<AiUsageLogTable> conflictColumns,
    _is.ColumnSelections<AiUsageLogTable>? updateColumns,
    _is.WhereExpressionBuilder<AiUsageLogTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AiUsageLog>(
      row,
      conflictColumns: conflictColumns(AiUsageLog.t),
      updateColumns: updateColumns?.call(AiUsageLog.t),
      updateWhere: updateWhere?.call(AiUsageLog.t),
      transaction: transaction,
    );
  }

  /// Updates all [AiUsageLog]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AiUsageLog>> update(
    _is.DatabaseSession session,
    List<AiUsageLog> rows, {
    _is.ColumnSelections<AiUsageLogTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AiUsageLog>(
      rows,
      columns: columns?.call(AiUsageLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AiUsageLog]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AiUsageLog> updateRow(
    _is.DatabaseSession session,
    AiUsageLog row, {
    _is.ColumnSelections<AiUsageLogTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AiUsageLog>(
      row,
      columns: columns?.call(AiUsageLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AiUsageLog] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AiUsageLog?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AiUsageLogUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AiUsageLog>(
      id,
      columnValues: columnValues(AiUsageLog.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AiUsageLog]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AiUsageLog>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AiUsageLogUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AiUsageLogTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AiUsageLogTable>? orderBy,
    _is.OrderByListBuilder<AiUsageLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AiUsageLog>(
      columnValues: columnValues(AiUsageLog.t.updateTable),
      where: where(AiUsageLog.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AiUsageLog.t),
      orderByList: orderByList?.call(AiUsageLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AiUsageLog]s in the list and returns the deleted rows.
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
  Future<List<AiUsageLog>> delete(
    _is.DatabaseSession session,
    List<AiUsageLog> rows, {
    _is.OrderByBuilder<AiUsageLogTable>? orderBy,
    _is.OrderByListBuilder<AiUsageLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AiUsageLog>(
      rows,
      orderBy: orderBy?.call(AiUsageLog.t),
      orderByList: orderByList?.call(AiUsageLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AiUsageLog].
  Future<AiUsageLog> deleteRow(
    _is.DatabaseSession session,
    AiUsageLog row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AiUsageLog>(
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
  Future<List<AiUsageLog>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AiUsageLogTable> where,
    _is.OrderByBuilder<AiUsageLogTable>? orderBy,
    _is.OrderByListBuilder<AiUsageLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AiUsageLog>(
      where: where(AiUsageLog.t),
      orderBy: orderBy?.call(AiUsageLog.t),
      orderByList: orderByList?.call(AiUsageLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AiUsageLogTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AiUsageLog>(
      where: where?.call(AiUsageLog.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AiUsageLog] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AiUsageLogTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AiUsageLog>(
      where: where(AiUsageLog.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class AiUsageLogAttachRowRepository {
  const AiUsageLogAttachRowRepository._();

  /// Creates a relation between the given [AiUsageLog] and [AuthUser]
  /// by setting the [AiUsageLog]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    AiUsageLog aiUsageLog,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (aiUsageLog.id == null) {
      throw ArgumentError.notNull('aiUsageLog.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $aiUsageLog = aiUsageLog.copyWith(authUserId: authUser.id);
    await session.db.updateRow<AiUsageLog>(
      $aiUsageLog,
      columns: [AiUsageLog.t.authUserId],
      transaction: transaction,
    );
  }
}

class AiUsageLogDetachRowRepository {
  const AiUsageLogDetachRowRepository._();

  /// Detaches the relation between this [AiUsageLog] and the [AuthUser] set in `authUser`
  /// by setting the [AiUsageLog]'s foreign key `authUserId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> authUser(
    _is.DatabaseSession session,
    AiUsageLog aiUsageLog, {
    _is.Transaction? transaction,
  }) async {
    if (aiUsageLog.id == null) {
      throw ArgumentError.notNull('aiUsageLog.id');
    }

    var $aiUsageLog = aiUsageLog.copyWith(authUserId: null);
    await session.db.updateRow<AiUsageLog>(
      $aiUsageLog,
      columns: [AiUsageLog.t.authUserId],
      transaction: transaction,
    );
  }
}
