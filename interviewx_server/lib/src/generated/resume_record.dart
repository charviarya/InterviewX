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

/// An uploaded resume. The extracted text never leaves the server.
abstract class ResumeRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ResumeRecord._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.fileName,
    required this.mimeType,
    required this.sizeBytes,
    required this.contentHash,
    this.storagePath,
    this.extractedText,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ResumeRecord({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String fileName,
    required String mimeType,
    required int sizeBytes,
    required String contentHash,
    String? storagePath,
    String? extractedText,
    DateTime? createdAt,
  }) = _ResumeRecordImpl;

  factory ResumeRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ResumeRecord(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      fileName: jsonSerialization['fileName'] as String,
      mimeType: jsonSerialization['mimeType'] as String,
      sizeBytes: jsonSerialization['sizeBytes'] as int,
      contentHash: jsonSerialization['contentHash'] as String,
      storagePath: jsonSerialization['storagePath'] as String?,
      extractedText: jsonSerialization['extractedText'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ResumeRecordTable();

  static const db = ResumeRecordRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

  String fileName;

  String mimeType;

  int sizeBytes;

  String contentHash;

  String? storagePath;

  String? extractedText;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ResumeRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ResumeRecord copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedResumeRecord$authUser(),
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    String? contentHash,
    String? storagePath,
    String? extractedText,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ResumeRecord',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fileName': fileName,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'contentHash': contentHash,
      if (storagePath != null) 'storagePath': storagePath,
      if (extractedText != null) 'extractedText': extractedText,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ResumeRecord',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fileName': fileName,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'contentHash': contentHash,
      if (storagePath != null) 'storagePath': storagePath,
      'createdAt': createdAt.toJson(),
    };
  }

  static ResumeRecordInclude include({_iacs.AuthUserInclude? authUser}) {
    return ResumeRecordInclude._(authUser: authUser);
  }

  static ResumeRecordIncludeList includeList({
    _is.WhereExpressionBuilder<ResumeRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResumeRecordTable>? orderBy,
    _is.OrderByListBuilder<ResumeRecordTable>? orderByList,
    ResumeRecordInclude? include,
  }) {
    return ResumeRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ResumeRecord.t),
      orderByList: orderByList?.call(ResumeRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedResumeRecord$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedResumeRecord$authUser();
}

class _ResumeRecordImpl extends ResumeRecord {
  _ResumeRecordImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String fileName,
    required String mimeType,
    required int sizeBytes,
    required String contentHash,
    String? storagePath,
    String? extractedText,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         fileName: fileName,
         mimeType: mimeType,
         sizeBytes: sizeBytes,
         contentHash: contentHash,
         storagePath: storagePath,
         extractedText: extractedText,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ResumeRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ResumeRecord copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedResumeRecord$authUser(),
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    String? contentHash,
    Object? storagePath = _Undefined,
    Object? extractedText = _Undefined,
    DateTime? createdAt,
  }) {
    return ResumeRecord(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      contentHash: contentHash ?? this.contentHash,
      storagePath: storagePath is String? ? storagePath : this.storagePath,
      extractedText: extractedText is String?
          ? extractedText
          : this.extractedText,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ResumeRecordUpdateTable extends _is.UpdateTable<ResumeRecordTable> {
  ResumeRecordUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> fileName(String value) => _is.ColumnValue(
    table.fileName,
    value,
  );

  _is.ColumnValue<String, String> mimeType(String value) => _is.ColumnValue(
    table.mimeType,
    value,
  );

  _is.ColumnValue<int, int> sizeBytes(int value) => _is.ColumnValue(
    table.sizeBytes,
    value,
  );

  _is.ColumnValue<String, String> contentHash(String value) => _is.ColumnValue(
    table.contentHash,
    value,
  );

  _is.ColumnValue<String, String> storagePath(String? value) => _is.ColumnValue(
    table.storagePath,
    value,
  );

  _is.ColumnValue<String, String> extractedText(String? value) =>
      _is.ColumnValue(
        table.extractedText,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ResumeRecordTable extends _is.Table<int?> {
  ResumeRecordTable({super.tableRelation}) : super(tableName: 'resume_record') {
    updateTable = ResumeRecordUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    fileName = _is.ColumnString(
      'fileName',
      this,
    );
    mimeType = _is.ColumnString(
      'mimeType',
      this,
    );
    sizeBytes = _is.ColumnInt(
      'sizeBytes',
      this,
    );
    contentHash = _is.ColumnString(
      'contentHash',
      this,
    );
    storagePath = _is.ColumnString(
      'storagePath',
      this,
    );
    extractedText = _is.ColumnString(
      'extractedText',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ResumeRecordUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnString fileName;

  late final _is.ColumnString mimeType;

  late final _is.ColumnInt sizeBytes;

  late final _is.ColumnString contentHash;

  late final _is.ColumnString storagePath;

  late final _is.ColumnString extractedText;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: ResumeRecord.t.authUserId,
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
    fileName,
    mimeType,
    sizeBytes,
    contentHash,
    storagePath,
    extractedText,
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

class ResumeRecordInclude extends _is.IncludeObject {
  ResumeRecordInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => ResumeRecord.t;
}

class ResumeRecordIncludeList extends _is.IncludeList {
  ResumeRecordIncludeList._({
    _is.WhereExpressionBuilder<ResumeRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ResumeRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ResumeRecord.t;
}

class ResumeRecordRepository {
  const ResumeRecordRepository._();

  final attachRow = const ResumeRecordAttachRowRepository._();

  /// Returns a list of [ResumeRecord]s matching the given query parameters.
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
  Future<List<ResumeRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResumeRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResumeRecordTable>? orderBy,
    _is.OrderByListBuilder<ResumeRecordTable>? orderByList,
    _is.Transaction? transaction,
    ResumeRecordInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ResumeRecord>(
      where: where?.call(ResumeRecord.t),
      orderBy: orderBy?.call(ResumeRecord.t),
      orderByList: orderByList?.call(ResumeRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ResumeRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ResumeRecord.t`.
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
  _ida.Stream<List<ResumeRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResumeRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResumeRecordTable>? orderBy,
    _is.OrderByListBuilder<ResumeRecordTable>? orderByList,
    ResumeRecordInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ResumeRecord>(
      where: where?.call(ResumeRecord.t),
      orderBy: orderBy?.call(ResumeRecord.t),
      orderByList: orderByList?.call(ResumeRecord.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ResumeRecord] matching the given query parameters.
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
  Future<ResumeRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResumeRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<ResumeRecordTable>? orderBy,
    _is.OrderByListBuilder<ResumeRecordTable>? orderByList,
    _is.Transaction? transaction,
    ResumeRecordInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ResumeRecord>(
      where: where?.call(ResumeRecord.t),
      orderBy: orderBy?.call(ResumeRecord.t),
      orderByList: orderByList?.call(ResumeRecord.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ResumeRecord] by its [id] or null if no such row exists.
  Future<ResumeRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ResumeRecordInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ResumeRecord>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ResumeRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [ResumeRecord]s will have their `id` fields set.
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
  Future<List<ResumeRecord>> insert(
    _is.DatabaseSession session,
    List<ResumeRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ResumeRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ResumeRecord] and returns the inserted row.
  ///
  /// The returned [ResumeRecord] will have its `id` field set.
  Future<ResumeRecord> insertRow(
    _is.DatabaseSession session,
    ResumeRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ResumeRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ResumeRecord]s in the list and returns the resulting rows.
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
  /// The returned [ResumeRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ResumeRecord>> upsert(
    _is.DatabaseSession session,
    List<ResumeRecord> rows, {
    required _is.ColumnSelections<ResumeRecordTable> conflictColumns,
    _is.ColumnSelections<ResumeRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ResumeRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ResumeRecord>(
      rows,
      conflictColumns: conflictColumns(ResumeRecord.t),
      updateColumns: updateColumns?.call(ResumeRecord.t),
      updateWhere: updateWhere?.call(ResumeRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ResumeRecord] and returns the resulting row.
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
  /// The returned [ResumeRecord] will have its `id` field set.
  Future<ResumeRecord?> upsertRow(
    _is.DatabaseSession session,
    ResumeRecord row, {
    required _is.ColumnSelections<ResumeRecordTable> conflictColumns,
    _is.ColumnSelections<ResumeRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ResumeRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ResumeRecord>(
      row,
      conflictColumns: conflictColumns(ResumeRecord.t),
      updateColumns: updateColumns?.call(ResumeRecord.t),
      updateWhere: updateWhere?.call(ResumeRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [ResumeRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ResumeRecord>> update(
    _is.DatabaseSession session,
    List<ResumeRecord> rows, {
    _is.ColumnSelections<ResumeRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ResumeRecord>(
      rows,
      columns: columns?.call(ResumeRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ResumeRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ResumeRecord> updateRow(
    _is.DatabaseSession session,
    ResumeRecord row, {
    _is.ColumnSelections<ResumeRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ResumeRecord>(
      row,
      columns: columns?.call(ResumeRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ResumeRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ResumeRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ResumeRecordUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ResumeRecord>(
      id,
      columnValues: columnValues(ResumeRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ResumeRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ResumeRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ResumeRecordUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ResumeRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResumeRecordTable>? orderBy,
    _is.OrderByListBuilder<ResumeRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ResumeRecord>(
      columnValues: columnValues(ResumeRecord.t.updateTable),
      where: where(ResumeRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ResumeRecord.t),
      orderByList: orderByList?.call(ResumeRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ResumeRecord]s in the list and returns the deleted rows.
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
  Future<List<ResumeRecord>> delete(
    _is.DatabaseSession session,
    List<ResumeRecord> rows, {
    _is.OrderByBuilder<ResumeRecordTable>? orderBy,
    _is.OrderByListBuilder<ResumeRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ResumeRecord>(
      rows,
      orderBy: orderBy?.call(ResumeRecord.t),
      orderByList: orderByList?.call(ResumeRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ResumeRecord].
  Future<ResumeRecord> deleteRow(
    _is.DatabaseSession session,
    ResumeRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ResumeRecord>(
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
  Future<List<ResumeRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ResumeRecordTable> where,
    _is.OrderByBuilder<ResumeRecordTable>? orderBy,
    _is.OrderByListBuilder<ResumeRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ResumeRecord>(
      where: where(ResumeRecord.t),
      orderBy: orderBy?.call(ResumeRecord.t),
      orderByList: orderByList?.call(ResumeRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResumeRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ResumeRecord>(
      where: where?.call(ResumeRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ResumeRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ResumeRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ResumeRecord>(
      where: where(ResumeRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ResumeRecordAttachRowRepository {
  const ResumeRecordAttachRowRepository._();

  /// Creates a relation between the given [ResumeRecord] and [AuthUser]
  /// by setting the [ResumeRecord]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    ResumeRecord resumeRecord,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (resumeRecord.id == null) {
      throw ArgumentError.notNull('resumeRecord.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $resumeRecord = resumeRecord.copyWith(authUserId: authUser.id);
    await session.db.updateRow<ResumeRecord>(
      $resumeRecord,
      columns: [ResumeRecord.t.authUserId],
      transaction: transaction,
    );
  }
}
