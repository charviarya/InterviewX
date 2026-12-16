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

/// Audit trail. Never stores passwords, tokens, API keys or resume text.
abstract class ActivityLog
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ActivityLog._({
    this.id,
    this.authUserId,
    this.authUser,
    required this.action,
    this.entityType,
    this.entityId,
    this.details,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ActivityLog({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser,
    required String action,
    String? entityType,
    int? entityId,
    String? details,
    DateTime? createdAt,
  }) = _ActivityLogImpl;

  factory ActivityLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActivityLog(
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
      action: jsonSerialization['action'] as String,
      entityType: jsonSerialization['entityType'] as String?,
      entityId: jsonSerialization['entityId'] as int?,
      details: jsonSerialization['details'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ActivityLogTable();

  static const db = ActivityLogRepository._();

  @override
  int? id;

  _is.UuidValue? authUserId;

  _iacs.AuthUser? authUser;

  String action;

  String? entityType;

  int? entityId;

  String? details;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ActivityLog]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ActivityLog copyWith({
    int? id,
    _is.UuidValue? authUserId = const _is.$UndefinedUuidValue(),
    _iacs.AuthUser? authUser = const _UndefinedActivityLog$authUser(),
    String? action,
    String? entityType,
    int? entityId,
    String? details,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActivityLog',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'action': action,
      if (entityType != null) 'entityType': entityType,
      if (entityId != null) 'entityId': entityId,
      if (details != null) 'details': details,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActivityLog',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'action': action,
      if (entityType != null) 'entityType': entityType,
      if (entityId != null) 'entityId': entityId,
      if (details != null) 'details': details,
      'createdAt': createdAt.toJson(),
    };
  }

  static ActivityLogInclude include({_iacs.AuthUserInclude? authUser}) {
    return ActivityLogInclude._(authUser: authUser);
  }

  static ActivityLogIncludeList includeList({
    _is.WhereExpressionBuilder<ActivityLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActivityLogTable>? orderBy,
    _is.OrderByListBuilder<ActivityLogTable>? orderByList,
    ActivityLogInclude? include,
  }) {
    return ActivityLogIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ActivityLog.t),
      orderByList: orderByList?.call(ActivityLog.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedActivityLog$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedActivityLog$authUser();
}

class _ActivityLogImpl extends ActivityLog {
  _ActivityLogImpl({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser,
    required String action,
    String? entityType,
    int? entityId,
    String? details,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         action: action,
         entityType: entityType,
         entityId: entityId,
         details: details,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ActivityLog]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ActivityLog copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId = const _is.$UndefinedUuidValue(),
    _iacs.AuthUser? authUser = const _UndefinedActivityLog$authUser(),
    String? action,
    Object? entityType = _Undefined,
    Object? entityId = _Undefined,
    Object? details = _Undefined,
    DateTime? createdAt,
  }) {
    return ActivityLog(
      id: id is int? ? id : this.id,
      authUserId: authUserId is _is.UndefinedSentinel
          ? this.authUserId
          : authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      action: action ?? this.action,
      entityType: entityType is String? ? entityType : this.entityType,
      entityId: entityId is int? ? entityId : this.entityId,
      details: details is String? ? details : this.details,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ActivityLogUpdateTable extends _is.UpdateTable<ActivityLogTable> {
  ActivityLogUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> action(String value) => _is.ColumnValue(
    table.action,
    value,
  );

  _is.ColumnValue<String, String> entityType(String? value) => _is.ColumnValue(
    table.entityType,
    value,
  );

  _is.ColumnValue<int, int> entityId(int? value) => _is.ColumnValue(
    table.entityId,
    value,
  );

  _is.ColumnValue<String, String> details(String? value) => _is.ColumnValue(
    table.details,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ActivityLogTable extends _is.Table<int?> {
  ActivityLogTable({super.tableRelation}) : super(tableName: 'activity_log') {
    updateTable = ActivityLogUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    action = _is.ColumnString(
      'action',
      this,
    );
    entityType = _is.ColumnString(
      'entityType',
      this,
    );
    entityId = _is.ColumnInt(
      'entityId',
      this,
    );
    details = _is.ColumnString(
      'details',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ActivityLogUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnString action;

  late final _is.ColumnString entityType;

  late final _is.ColumnInt entityId;

  late final _is.ColumnString details;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: ActivityLog.t.authUserId,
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
    action,
    entityType,
    entityId,
    details,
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

class ActivityLogInclude extends _is.IncludeObject {
  ActivityLogInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => ActivityLog.t;
}

class ActivityLogIncludeList extends _is.IncludeList {
  ActivityLogIncludeList._({
    _is.WhereExpressionBuilder<ActivityLogTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ActivityLog.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ActivityLog.t;
}

class ActivityLogRepository {
  const ActivityLogRepository._();

  final attachRow = const ActivityLogAttachRowRepository._();

  final detachRow = const ActivityLogDetachRowRepository._();

  /// Returns a list of [ActivityLog]s matching the given query parameters.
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
  Future<List<ActivityLog>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActivityLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActivityLogTable>? orderBy,
    _is.OrderByListBuilder<ActivityLogTable>? orderByList,
    _is.Transaction? transaction,
    ActivityLogInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ActivityLog>(
      where: where?.call(ActivityLog.t),
      orderBy: orderBy?.call(ActivityLog.t),
      orderByList: orderByList?.call(ActivityLog.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ActivityLog]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ActivityLog.t`.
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
  _ida.Stream<List<ActivityLog>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActivityLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActivityLogTable>? orderBy,
    _is.OrderByListBuilder<ActivityLogTable>? orderByList,
    ActivityLogInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ActivityLog>(
      where: where?.call(ActivityLog.t),
      orderBy: orderBy?.call(ActivityLog.t),
      orderByList: orderByList?.call(ActivityLog.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ActivityLog] matching the given query parameters.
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
  Future<ActivityLog?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActivityLogTable>? where,
    int? offset,
    _is.OrderByBuilder<ActivityLogTable>? orderBy,
    _is.OrderByListBuilder<ActivityLogTable>? orderByList,
    _is.Transaction? transaction,
    ActivityLogInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ActivityLog>(
      where: where?.call(ActivityLog.t),
      orderBy: orderBy?.call(ActivityLog.t),
      orderByList: orderByList?.call(ActivityLog.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ActivityLog] by its [id] or null if no such row exists.
  Future<ActivityLog?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ActivityLogInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ActivityLog>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ActivityLog]s in the list and returns the inserted rows.
  ///
  /// The returned [ActivityLog]s will have their `id` fields set.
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
  Future<List<ActivityLog>> insert(
    _is.DatabaseSession session,
    List<ActivityLog> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ActivityLog>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ActivityLog] and returns the inserted row.
  ///
  /// The returned [ActivityLog] will have its `id` field set.
  Future<ActivityLog> insertRow(
    _is.DatabaseSession session,
    ActivityLog row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ActivityLog>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ActivityLog]s in the list and returns the resulting rows.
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
  /// The returned [ActivityLog]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActivityLog>> upsert(
    _is.DatabaseSession session,
    List<ActivityLog> rows, {
    required _is.ColumnSelections<ActivityLogTable> conflictColumns,
    _is.ColumnSelections<ActivityLogTable>? updateColumns,
    _is.WhereExpressionBuilder<ActivityLogTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ActivityLog>(
      rows,
      conflictColumns: conflictColumns(ActivityLog.t),
      updateColumns: updateColumns?.call(ActivityLog.t),
      updateWhere: updateWhere?.call(ActivityLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ActivityLog] and returns the resulting row.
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
  /// The returned [ActivityLog] will have its `id` field set.
  Future<ActivityLog?> upsertRow(
    _is.DatabaseSession session,
    ActivityLog row, {
    required _is.ColumnSelections<ActivityLogTable> conflictColumns,
    _is.ColumnSelections<ActivityLogTable>? updateColumns,
    _is.WhereExpressionBuilder<ActivityLogTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ActivityLog>(
      row,
      conflictColumns: conflictColumns(ActivityLog.t),
      updateColumns: updateColumns?.call(ActivityLog.t),
      updateWhere: updateWhere?.call(ActivityLog.t),
      transaction: transaction,
    );
  }

  /// Updates all [ActivityLog]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActivityLog>> update(
    _is.DatabaseSession session,
    List<ActivityLog> rows, {
    _is.ColumnSelections<ActivityLogTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ActivityLog>(
      rows,
      columns: columns?.call(ActivityLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ActivityLog]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ActivityLog> updateRow(
    _is.DatabaseSession session,
    ActivityLog row, {
    _is.ColumnSelections<ActivityLogTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ActivityLog>(
      row,
      columns: columns?.call(ActivityLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ActivityLog] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ActivityLog?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ActivityLogUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ActivityLog>(
      id,
      columnValues: columnValues(ActivityLog.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ActivityLog]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActivityLog>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ActivityLogUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ActivityLogTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActivityLogTable>? orderBy,
    _is.OrderByListBuilder<ActivityLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ActivityLog>(
      columnValues: columnValues(ActivityLog.t.updateTable),
      where: where(ActivityLog.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ActivityLog.t),
      orderByList: orderByList?.call(ActivityLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ActivityLog]s in the list and returns the deleted rows.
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
  Future<List<ActivityLog>> delete(
    _is.DatabaseSession session,
    List<ActivityLog> rows, {
    _is.OrderByBuilder<ActivityLogTable>? orderBy,
    _is.OrderByListBuilder<ActivityLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ActivityLog>(
      rows,
      orderBy: orderBy?.call(ActivityLog.t),
      orderByList: orderByList?.call(ActivityLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ActivityLog].
  Future<ActivityLog> deleteRow(
    _is.DatabaseSession session,
    ActivityLog row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ActivityLog>(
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
  Future<List<ActivityLog>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ActivityLogTable> where,
    _is.OrderByBuilder<ActivityLogTable>? orderBy,
    _is.OrderByListBuilder<ActivityLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ActivityLog>(
      where: where(ActivityLog.t),
      orderBy: orderBy?.call(ActivityLog.t),
      orderByList: orderByList?.call(ActivityLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActivityLogTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ActivityLog>(
      where: where?.call(ActivityLog.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ActivityLog] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ActivityLogTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ActivityLog>(
      where: where(ActivityLog.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ActivityLogAttachRowRepository {
  const ActivityLogAttachRowRepository._();

  /// Creates a relation between the given [ActivityLog] and [AuthUser]
  /// by setting the [ActivityLog]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    ActivityLog activityLog,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (activityLog.id == null) {
      throw ArgumentError.notNull('activityLog.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $activityLog = activityLog.copyWith(authUserId: authUser.id);
    await session.db.updateRow<ActivityLog>(
      $activityLog,
      columns: [ActivityLog.t.authUserId],
      transaction: transaction,
    );
  }
}

class ActivityLogDetachRowRepository {
  const ActivityLogDetachRowRepository._();

  /// Detaches the relation between this [ActivityLog] and the [AuthUser] set in `authUser`
  /// by setting the [ActivityLog]'s foreign key `authUserId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> authUser(
    _is.DatabaseSession session,
    ActivityLog activityLog, {
    _is.Transaction? transaction,
  }) async {
    if (activityLog.id == null) {
      throw ArgumentError.notNull('activityLog.id');
    }

    var $activityLog = activityLog.copyWith(authUserId: null);
    await session.db.updateRow<ActivityLog>(
      $activityLog,
      columns: [ActivityLog.t.authUserId],
      transaction: transaction,
    );
  }
}
