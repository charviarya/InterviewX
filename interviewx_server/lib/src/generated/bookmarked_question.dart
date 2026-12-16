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
import 'question_bank.dart' as _idrwckqi;

abstract class BookmarkedQuestion
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  BookmarkedQuestion._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.questionId,
    this.question,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory BookmarkedQuestion({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required int questionId,
    _idrwckqi.QuestionBank? question,
    DateTime? createdAt,
  }) = _BookmarkedQuestionImpl;

  factory BookmarkedQuestion.fromJson(Map<String, dynamic> jsonSerialization) {
    return BookmarkedQuestion(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      questionId: jsonSerialization['questionId'] as int,
      question: jsonSerialization['question'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_idrwckqi.QuestionBank>(
              jsonSerialization['question'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = BookmarkedQuestionTable();

  static const db = BookmarkedQuestionRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

  int questionId;

  _idrwckqi.QuestionBank? question;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [BookmarkedQuestion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  BookmarkedQuestion copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedBookmarkedQuestion$authUser(),
    int? questionId,
    _idrwckqi.QuestionBank? question =
        const _UndefinedBookmarkedQuestion$question(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BookmarkedQuestion',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'questionId': questionId,
      if (question != null) 'question': question?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BookmarkedQuestion',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'questionId': questionId,
      if (question != null) 'question': question?.toJsonForProtocol(),
      'createdAt': createdAt.toJson(),
    };
  }

  static BookmarkedQuestionInclude include({
    _iacs.AuthUserInclude? authUser,
    _idrwckqi.QuestionBankInclude? question,
  }) {
    return BookmarkedQuestionInclude._(
      authUser: authUser,
      question: question,
    );
  }

  static BookmarkedQuestionIncludeList includeList({
    _is.WhereExpressionBuilder<BookmarkedQuestionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BookmarkedQuestionTable>? orderBy,
    _is.OrderByListBuilder<BookmarkedQuestionTable>? orderByList,
    BookmarkedQuestionInclude? include,
  }) {
    return BookmarkedQuestionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BookmarkedQuestion.t),
      orderByList: orderByList?.call(BookmarkedQuestion.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedBookmarkedQuestion$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedBookmarkedQuestion$authUser();
}

class _UndefinedBookmarkedQuestion$question extends _is.UndefinedSentinel
    implements _idrwckqi.QuestionBank {
  const _UndefinedBookmarkedQuestion$question();
}

class _BookmarkedQuestionImpl extends BookmarkedQuestion {
  _BookmarkedQuestionImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required int questionId,
    _idrwckqi.QuestionBank? question,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         questionId: questionId,
         question: question,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [BookmarkedQuestion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  BookmarkedQuestion copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedBookmarkedQuestion$authUser(),
    int? questionId,
    _idrwckqi.QuestionBank? question =
        const _UndefinedBookmarkedQuestion$question(),
    DateTime? createdAt,
  }) {
    return BookmarkedQuestion(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      questionId: questionId ?? this.questionId,
      question: question is _is.UndefinedSentinel
          ? this.question?.copyWith()
          : question,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class BookmarkedQuestionUpdateTable
    extends _is.UpdateTable<BookmarkedQuestionTable> {
  BookmarkedQuestionUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<int, int> questionId(int value) => _is.ColumnValue(
    table.questionId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class BookmarkedQuestionTable extends _is.Table<int?> {
  BookmarkedQuestionTable({super.tableRelation})
    : super(tableName: 'bookmarked_question') {
    updateTable = BookmarkedQuestionUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    questionId = _is.ColumnInt(
      'questionId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final BookmarkedQuestionUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnInt questionId;

  _idrwckqi.QuestionBankTable? _question;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: BookmarkedQuestion.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  _idrwckqi.QuestionBankTable get question {
    if (_question != null) return _question!;
    _question = _is.createRelationTable(
      relationFieldName: 'question',
      field: BookmarkedQuestion.t.questionId,
      foreignField: _idrwckqi.QuestionBank.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _idrwckqi.QuestionBankTable(tableRelation: foreignTableRelation),
    );
    return _question!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    questionId,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    if (relationField == 'question') {
      return question;
    }
    return null;
  }
}

class BookmarkedQuestionInclude extends _is.IncludeObject {
  BookmarkedQuestionInclude._({
    _iacs.AuthUserInclude? authUser,
    _idrwckqi.QuestionBankInclude? question,
  }) {
    _authUser = authUser;
    _question = question;
  }

  _iacs.AuthUserInclude? _authUser;

  _idrwckqi.QuestionBankInclude? _question;

  @override
  Map<String, _is.Include?> get includes => {
    'authUser': _authUser,
    'question': _question,
  };

  @override
  _is.Table<int?> get table => BookmarkedQuestion.t;
}

class BookmarkedQuestionIncludeList extends _is.IncludeList {
  BookmarkedQuestionIncludeList._({
    _is.WhereExpressionBuilder<BookmarkedQuestionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(BookmarkedQuestion.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => BookmarkedQuestion.t;
}

class BookmarkedQuestionRepository {
  const BookmarkedQuestionRepository._();

  final attachRow = const BookmarkedQuestionAttachRowRepository._();

  /// Returns a list of [BookmarkedQuestion]s matching the given query parameters.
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
  Future<List<BookmarkedQuestion>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BookmarkedQuestionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BookmarkedQuestionTable>? orderBy,
    _is.OrderByListBuilder<BookmarkedQuestionTable>? orderByList,
    _is.Transaction? transaction,
    BookmarkedQuestionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<BookmarkedQuestion>(
      where: where?.call(BookmarkedQuestion.t),
      orderBy: orderBy?.call(BookmarkedQuestion.t),
      orderByList: orderByList?.call(BookmarkedQuestion.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [BookmarkedQuestion]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `BookmarkedQuestion.t`.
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
  _ida.Stream<List<BookmarkedQuestion>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BookmarkedQuestionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BookmarkedQuestionTable>? orderBy,
    _is.OrderByListBuilder<BookmarkedQuestionTable>? orderByList,
    BookmarkedQuestionInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<BookmarkedQuestion>(
      where: where?.call(BookmarkedQuestion.t),
      orderBy: orderBy?.call(BookmarkedQuestion.t),
      orderByList: orderByList?.call(BookmarkedQuestion.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [BookmarkedQuestion] matching the given query parameters.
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
  Future<BookmarkedQuestion?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BookmarkedQuestionTable>? where,
    int? offset,
    _is.OrderByBuilder<BookmarkedQuestionTable>? orderBy,
    _is.OrderByListBuilder<BookmarkedQuestionTable>? orderByList,
    _is.Transaction? transaction,
    BookmarkedQuestionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<BookmarkedQuestion>(
      where: where?.call(BookmarkedQuestion.t),
      orderBy: orderBy?.call(BookmarkedQuestion.t),
      orderByList: orderByList?.call(BookmarkedQuestion.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [BookmarkedQuestion] by its [id] or null if no such row exists.
  Future<BookmarkedQuestion?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    BookmarkedQuestionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<BookmarkedQuestion>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [BookmarkedQuestion]s in the list and returns the inserted rows.
  ///
  /// The returned [BookmarkedQuestion]s will have their `id` fields set.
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
  Future<List<BookmarkedQuestion>> insert(
    _is.DatabaseSession session,
    List<BookmarkedQuestion> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<BookmarkedQuestion>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [BookmarkedQuestion] and returns the inserted row.
  ///
  /// The returned [BookmarkedQuestion] will have its `id` field set.
  Future<BookmarkedQuestion> insertRow(
    _is.DatabaseSession session,
    BookmarkedQuestion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<BookmarkedQuestion>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [BookmarkedQuestion]s in the list and returns the resulting rows.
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
  /// The returned [BookmarkedQuestion]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BookmarkedQuestion>> upsert(
    _is.DatabaseSession session,
    List<BookmarkedQuestion> rows, {
    required _is.ColumnSelections<BookmarkedQuestionTable> conflictColumns,
    _is.ColumnSelections<BookmarkedQuestionTable>? updateColumns,
    _is.WhereExpressionBuilder<BookmarkedQuestionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<BookmarkedQuestion>(
      rows,
      conflictColumns: conflictColumns(BookmarkedQuestion.t),
      updateColumns: updateColumns?.call(BookmarkedQuestion.t),
      updateWhere: updateWhere?.call(BookmarkedQuestion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [BookmarkedQuestion] and returns the resulting row.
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
  /// The returned [BookmarkedQuestion] will have its `id` field set.
  Future<BookmarkedQuestion?> upsertRow(
    _is.DatabaseSession session,
    BookmarkedQuestion row, {
    required _is.ColumnSelections<BookmarkedQuestionTable> conflictColumns,
    _is.ColumnSelections<BookmarkedQuestionTable>? updateColumns,
    _is.WhereExpressionBuilder<BookmarkedQuestionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<BookmarkedQuestion>(
      row,
      conflictColumns: conflictColumns(BookmarkedQuestion.t),
      updateColumns: updateColumns?.call(BookmarkedQuestion.t),
      updateWhere: updateWhere?.call(BookmarkedQuestion.t),
      transaction: transaction,
    );
  }

  /// Updates all [BookmarkedQuestion]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BookmarkedQuestion>> update(
    _is.DatabaseSession session,
    List<BookmarkedQuestion> rows, {
    _is.ColumnSelections<BookmarkedQuestionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<BookmarkedQuestion>(
      rows,
      columns: columns?.call(BookmarkedQuestion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [BookmarkedQuestion]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<BookmarkedQuestion> updateRow(
    _is.DatabaseSession session,
    BookmarkedQuestion row, {
    _is.ColumnSelections<BookmarkedQuestionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<BookmarkedQuestion>(
      row,
      columns: columns?.call(BookmarkedQuestion.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BookmarkedQuestion] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<BookmarkedQuestion?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<BookmarkedQuestionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<BookmarkedQuestion>(
      id,
      columnValues: columnValues(BookmarkedQuestion.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [BookmarkedQuestion]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BookmarkedQuestion>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<BookmarkedQuestionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<BookmarkedQuestionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BookmarkedQuestionTable>? orderBy,
    _is.OrderByListBuilder<BookmarkedQuestionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<BookmarkedQuestion>(
      columnValues: columnValues(BookmarkedQuestion.t.updateTable),
      where: where(BookmarkedQuestion.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BookmarkedQuestion.t),
      orderByList: orderByList?.call(BookmarkedQuestion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [BookmarkedQuestion]s in the list and returns the deleted rows.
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
  Future<List<BookmarkedQuestion>> delete(
    _is.DatabaseSession session,
    List<BookmarkedQuestion> rows, {
    _is.OrderByBuilder<BookmarkedQuestionTable>? orderBy,
    _is.OrderByListBuilder<BookmarkedQuestionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<BookmarkedQuestion>(
      rows,
      orderBy: orderBy?.call(BookmarkedQuestion.t),
      orderByList: orderByList?.call(BookmarkedQuestion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [BookmarkedQuestion].
  Future<BookmarkedQuestion> deleteRow(
    _is.DatabaseSession session,
    BookmarkedQuestion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<BookmarkedQuestion>(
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
  Future<List<BookmarkedQuestion>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BookmarkedQuestionTable> where,
    _is.OrderByBuilder<BookmarkedQuestionTable>? orderBy,
    _is.OrderByListBuilder<BookmarkedQuestionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<BookmarkedQuestion>(
      where: where(BookmarkedQuestion.t),
      orderBy: orderBy?.call(BookmarkedQuestion.t),
      orderByList: orderByList?.call(BookmarkedQuestion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BookmarkedQuestionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<BookmarkedQuestion>(
      where: where?.call(BookmarkedQuestion.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [BookmarkedQuestion] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BookmarkedQuestionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<BookmarkedQuestion>(
      where: where(BookmarkedQuestion.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class BookmarkedQuestionAttachRowRepository {
  const BookmarkedQuestionAttachRowRepository._();

  /// Creates a relation between the given [BookmarkedQuestion] and [AuthUser]
  /// by setting the [BookmarkedQuestion]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    BookmarkedQuestion bookmarkedQuestion,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (bookmarkedQuestion.id == null) {
      throw ArgumentError.notNull('bookmarkedQuestion.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $bookmarkedQuestion = bookmarkedQuestion.copyWith(
      authUserId: authUser.id,
    );
    await session.db.updateRow<BookmarkedQuestion>(
      $bookmarkedQuestion,
      columns: [BookmarkedQuestion.t.authUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [BookmarkedQuestion] and [QuestionBank]
  /// by setting the [BookmarkedQuestion]'s foreign key `questionId` to refer to the [QuestionBank].
  Future<void> question(
    _is.DatabaseSession session,
    BookmarkedQuestion bookmarkedQuestion,
    _idrwckqi.QuestionBank question, {
    _is.Transaction? transaction,
  }) async {
    if (bookmarkedQuestion.id == null) {
      throw ArgumentError.notNull('bookmarkedQuestion.id');
    }
    if (question.id == null) {
      throw ArgumentError.notNull('question.id');
    }

    var $bookmarkedQuestion = bookmarkedQuestion.copyWith(
      questionId: question.id,
    );
    await session.db.updateRow<BookmarkedQuestion>(
      $bookmarkedQuestion,
      columns: [BookmarkedQuestion.t.questionId],
      transaction: transaction,
    );
  }
}
