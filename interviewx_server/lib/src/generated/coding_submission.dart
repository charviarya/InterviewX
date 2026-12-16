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
import 'coding_challenge.dart' as _iwux8vo8;
import 'enums/execution_mode.dart' as _iowv47ym;
import 'enums/submission_status.dart' as _iw6m0r5b;

abstract class CodingSubmission
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CodingSubmission._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.challengeId,
    this.challenge,
    required this.language,
    required this.code,
    required this.status,
    required this.executionMode,
    int? passedCount,
    int? totalCount,
    this.runtimeMs,
    this.output,
    this.errorMessage,
    DateTime? createdAt,
  }) : passedCount = passedCount ?? 0,
       totalCount = totalCount ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory CodingSubmission({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required int challengeId,
    _iwux8vo8.CodingChallenge? challenge,
    required String language,
    required String code,
    required _iw6m0r5b.SubmissionStatus status,
    required _iowv47ym.ExecutionMode executionMode,
    int? passedCount,
    int? totalCount,
    int? runtimeMs,
    String? output,
    String? errorMessage,
    DateTime? createdAt,
  }) = _CodingSubmissionImpl;

  factory CodingSubmission.fromJson(Map<String, dynamic> jsonSerialization) {
    return CodingSubmission(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      challengeId: jsonSerialization['challengeId'] as int,
      challenge: jsonSerialization['challenge'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_iwux8vo8.CodingChallenge>(
              jsonSerialization['challenge'],
            ),
      language: jsonSerialization['language'] as String,
      code: jsonSerialization['code'] as String,
      status: _iw6m0r5b.SubmissionStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      executionMode: _iowv47ym.ExecutionMode.fromJson(
        (jsonSerialization['executionMode'] as String),
      ),
      passedCount: jsonSerialization['passedCount'] as int?,
      totalCount: jsonSerialization['totalCount'] as int?,
      runtimeMs: jsonSerialization['runtimeMs'] as int?,
      output: jsonSerialization['output'] as String?,
      errorMessage: jsonSerialization['errorMessage'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = CodingSubmissionTable();

  static const db = CodingSubmissionRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

  int challengeId;

  _iwux8vo8.CodingChallenge? challenge;

  String language;

  String code;

  _iw6m0r5b.SubmissionStatus status;

  _iowv47ym.ExecutionMode executionMode;

  int passedCount;

  int totalCount;

  int? runtimeMs;

  String? output;

  String? errorMessage;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CodingSubmission]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CodingSubmission copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedCodingSubmission$authUser(),
    int? challengeId,
    _iwux8vo8.CodingChallenge? challenge =
        const _UndefinedCodingSubmission$challenge(),
    String? language,
    String? code,
    _iw6m0r5b.SubmissionStatus? status,
    _iowv47ym.ExecutionMode? executionMode,
    int? passedCount,
    int? totalCount,
    int? runtimeMs,
    String? output,
    String? errorMessage,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CodingSubmission',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'challengeId': challengeId,
      if (challenge != null) 'challenge': challenge?.toJson(),
      'language': language,
      'code': code,
      'status': status.toJson(),
      'executionMode': executionMode.toJson(),
      'passedCount': passedCount,
      'totalCount': totalCount,
      if (runtimeMs != null) 'runtimeMs': runtimeMs,
      if (output != null) 'output': output,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CodingSubmission',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'challengeId': challengeId,
      if (challenge != null) 'challenge': challenge?.toJsonForProtocol(),
      'language': language,
      'code': code,
      'status': status.toJson(),
      'executionMode': executionMode.toJson(),
      'passedCount': passedCount,
      'totalCount': totalCount,
      if (runtimeMs != null) 'runtimeMs': runtimeMs,
      if (output != null) 'output': output,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'createdAt': createdAt.toJson(),
    };
  }

  static CodingSubmissionInclude include({
    _iacs.AuthUserInclude? authUser,
    _iwux8vo8.CodingChallengeInclude? challenge,
  }) {
    return CodingSubmissionInclude._(
      authUser: authUser,
      challenge: challenge,
    );
  }

  static CodingSubmissionIncludeList includeList({
    _is.WhereExpressionBuilder<CodingSubmissionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CodingSubmissionTable>? orderBy,
    _is.OrderByListBuilder<CodingSubmissionTable>? orderByList,
    CodingSubmissionInclude? include,
  }) {
    return CodingSubmissionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CodingSubmission.t),
      orderByList: orderByList?.call(CodingSubmission.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedCodingSubmission$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedCodingSubmission$authUser();
}

class _UndefinedCodingSubmission$challenge extends _is.UndefinedSentinel
    implements _iwux8vo8.CodingChallenge {
  const _UndefinedCodingSubmission$challenge();
}

class _CodingSubmissionImpl extends CodingSubmission {
  _CodingSubmissionImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required int challengeId,
    _iwux8vo8.CodingChallenge? challenge,
    required String language,
    required String code,
    required _iw6m0r5b.SubmissionStatus status,
    required _iowv47ym.ExecutionMode executionMode,
    int? passedCount,
    int? totalCount,
    int? runtimeMs,
    String? output,
    String? errorMessage,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         challengeId: challengeId,
         challenge: challenge,
         language: language,
         code: code,
         status: status,
         executionMode: executionMode,
         passedCount: passedCount,
         totalCount: totalCount,
         runtimeMs: runtimeMs,
         output: output,
         errorMessage: errorMessage,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CodingSubmission]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CodingSubmission copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedCodingSubmission$authUser(),
    int? challengeId,
    _iwux8vo8.CodingChallenge? challenge =
        const _UndefinedCodingSubmission$challenge(),
    String? language,
    String? code,
    _iw6m0r5b.SubmissionStatus? status,
    _iowv47ym.ExecutionMode? executionMode,
    int? passedCount,
    int? totalCount,
    Object? runtimeMs = _Undefined,
    Object? output = _Undefined,
    Object? errorMessage = _Undefined,
    DateTime? createdAt,
  }) {
    return CodingSubmission(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      challengeId: challengeId ?? this.challengeId,
      challenge: challenge is _is.UndefinedSentinel
          ? this.challenge?.copyWith()
          : challenge,
      language: language ?? this.language,
      code: code ?? this.code,
      status: status ?? this.status,
      executionMode: executionMode ?? this.executionMode,
      passedCount: passedCount ?? this.passedCount,
      totalCount: totalCount ?? this.totalCount,
      runtimeMs: runtimeMs is int? ? runtimeMs : this.runtimeMs,
      output: output is String? ? output : this.output,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CodingSubmissionUpdateTable
    extends _is.UpdateTable<CodingSubmissionTable> {
  CodingSubmissionUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<int, int> challengeId(int value) => _is.ColumnValue(
    table.challengeId,
    value,
  );

  _is.ColumnValue<String, String> language(String value) => _is.ColumnValue(
    table.language,
    value,
  );

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<_iw6m0r5b.SubmissionStatus, _iw6m0r5b.SubmissionStatus>
  status(_iw6m0r5b.SubmissionStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<_iowv47ym.ExecutionMode, _iowv47ym.ExecutionMode>
  executionMode(_iowv47ym.ExecutionMode value) => _is.ColumnValue(
    table.executionMode,
    value,
  );

  _is.ColumnValue<int, int> passedCount(int value) => _is.ColumnValue(
    table.passedCount,
    value,
  );

  _is.ColumnValue<int, int> totalCount(int value) => _is.ColumnValue(
    table.totalCount,
    value,
  );

  _is.ColumnValue<int, int> runtimeMs(int? value) => _is.ColumnValue(
    table.runtimeMs,
    value,
  );

  _is.ColumnValue<String, String> output(String? value) => _is.ColumnValue(
    table.output,
    value,
  );

  _is.ColumnValue<String, String> errorMessage(String? value) =>
      _is.ColumnValue(
        table.errorMessage,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CodingSubmissionTable extends _is.Table<int?> {
  CodingSubmissionTable({super.tableRelation})
    : super(tableName: 'coding_submission') {
    updateTable = CodingSubmissionUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    challengeId = _is.ColumnInt(
      'challengeId',
      this,
    );
    language = _is.ColumnString(
      'language',
      this,
    );
    code = _is.ColumnString(
      'code',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    executionMode = _is.ColumnEnum(
      'executionMode',
      this,
      _is.EnumSerialization.byName,
    );
    passedCount = _is.ColumnInt(
      'passedCount',
      this,
      hasDefault: true,
    );
    totalCount = _is.ColumnInt(
      'totalCount',
      this,
      hasDefault: true,
    );
    runtimeMs = _is.ColumnInt(
      'runtimeMs',
      this,
    );
    output = _is.ColumnString(
      'output',
      this,
    );
    errorMessage = _is.ColumnString(
      'errorMessage',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final CodingSubmissionUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnInt challengeId;

  _iwux8vo8.CodingChallengeTable? _challenge;

  late final _is.ColumnString language;

  late final _is.ColumnString code;

  late final _is.ColumnEnum<_iw6m0r5b.SubmissionStatus> status;

  late final _is.ColumnEnum<_iowv47ym.ExecutionMode> executionMode;

  late final _is.ColumnInt passedCount;

  late final _is.ColumnInt totalCount;

  late final _is.ColumnInt runtimeMs;

  late final _is.ColumnString output;

  late final _is.ColumnString errorMessage;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: CodingSubmission.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  _iwux8vo8.CodingChallengeTable get challenge {
    if (_challenge != null) return _challenge!;
    _challenge = _is.createRelationTable(
      relationFieldName: 'challenge',
      field: CodingSubmission.t.challengeId,
      foreignField: _iwux8vo8.CodingChallenge.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iwux8vo8.CodingChallengeTable(tableRelation: foreignTableRelation),
    );
    return _challenge!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    challengeId,
    language,
    code,
    status,
    executionMode,
    passedCount,
    totalCount,
    runtimeMs,
    output,
    errorMessage,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    if (relationField == 'challenge') {
      return challenge;
    }
    return null;
  }
}

class CodingSubmissionInclude extends _is.IncludeObject {
  CodingSubmissionInclude._({
    _iacs.AuthUserInclude? authUser,
    _iwux8vo8.CodingChallengeInclude? challenge,
  }) {
    _authUser = authUser;
    _challenge = challenge;
  }

  _iacs.AuthUserInclude? _authUser;

  _iwux8vo8.CodingChallengeInclude? _challenge;

  @override
  Map<String, _is.Include?> get includes => {
    'authUser': _authUser,
    'challenge': _challenge,
  };

  @override
  _is.Table<int?> get table => CodingSubmission.t;
}

class CodingSubmissionIncludeList extends _is.IncludeList {
  CodingSubmissionIncludeList._({
    _is.WhereExpressionBuilder<CodingSubmissionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CodingSubmission.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CodingSubmission.t;
}

class CodingSubmissionRepository {
  const CodingSubmissionRepository._();

  final attachRow = const CodingSubmissionAttachRowRepository._();

  /// Returns a list of [CodingSubmission]s matching the given query parameters.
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
  Future<List<CodingSubmission>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CodingSubmissionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CodingSubmissionTable>? orderBy,
    _is.OrderByListBuilder<CodingSubmissionTable>? orderByList,
    _is.Transaction? transaction,
    CodingSubmissionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CodingSubmission>(
      where: where?.call(CodingSubmission.t),
      orderBy: orderBy?.call(CodingSubmission.t),
      orderByList: orderByList?.call(CodingSubmission.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CodingSubmission]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CodingSubmission.t`.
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
  _ida.Stream<List<CodingSubmission>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CodingSubmissionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CodingSubmissionTable>? orderBy,
    _is.OrderByListBuilder<CodingSubmissionTable>? orderByList,
    CodingSubmissionInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CodingSubmission>(
      where: where?.call(CodingSubmission.t),
      orderBy: orderBy?.call(CodingSubmission.t),
      orderByList: orderByList?.call(CodingSubmission.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CodingSubmission] matching the given query parameters.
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
  Future<CodingSubmission?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CodingSubmissionTable>? where,
    int? offset,
    _is.OrderByBuilder<CodingSubmissionTable>? orderBy,
    _is.OrderByListBuilder<CodingSubmissionTable>? orderByList,
    _is.Transaction? transaction,
    CodingSubmissionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CodingSubmission>(
      where: where?.call(CodingSubmission.t),
      orderBy: orderBy?.call(CodingSubmission.t),
      orderByList: orderByList?.call(CodingSubmission.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CodingSubmission] by its [id] or null if no such row exists.
  Future<CodingSubmission?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    CodingSubmissionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CodingSubmission>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CodingSubmission]s in the list and returns the inserted rows.
  ///
  /// The returned [CodingSubmission]s will have their `id` fields set.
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
  Future<List<CodingSubmission>> insert(
    _is.DatabaseSession session,
    List<CodingSubmission> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CodingSubmission>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CodingSubmission] and returns the inserted row.
  ///
  /// The returned [CodingSubmission] will have its `id` field set.
  Future<CodingSubmission> insertRow(
    _is.DatabaseSession session,
    CodingSubmission row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CodingSubmission>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CodingSubmission]s in the list and returns the resulting rows.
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
  /// The returned [CodingSubmission]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CodingSubmission>> upsert(
    _is.DatabaseSession session,
    List<CodingSubmission> rows, {
    required _is.ColumnSelections<CodingSubmissionTable> conflictColumns,
    _is.ColumnSelections<CodingSubmissionTable>? updateColumns,
    _is.WhereExpressionBuilder<CodingSubmissionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CodingSubmission>(
      rows,
      conflictColumns: conflictColumns(CodingSubmission.t),
      updateColumns: updateColumns?.call(CodingSubmission.t),
      updateWhere: updateWhere?.call(CodingSubmission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CodingSubmission] and returns the resulting row.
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
  /// The returned [CodingSubmission] will have its `id` field set.
  Future<CodingSubmission?> upsertRow(
    _is.DatabaseSession session,
    CodingSubmission row, {
    required _is.ColumnSelections<CodingSubmissionTable> conflictColumns,
    _is.ColumnSelections<CodingSubmissionTable>? updateColumns,
    _is.WhereExpressionBuilder<CodingSubmissionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CodingSubmission>(
      row,
      conflictColumns: conflictColumns(CodingSubmission.t),
      updateColumns: updateColumns?.call(CodingSubmission.t),
      updateWhere: updateWhere?.call(CodingSubmission.t),
      transaction: transaction,
    );
  }

  /// Updates all [CodingSubmission]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CodingSubmission>> update(
    _is.DatabaseSession session,
    List<CodingSubmission> rows, {
    _is.ColumnSelections<CodingSubmissionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CodingSubmission>(
      rows,
      columns: columns?.call(CodingSubmission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CodingSubmission]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CodingSubmission> updateRow(
    _is.DatabaseSession session,
    CodingSubmission row, {
    _is.ColumnSelections<CodingSubmissionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CodingSubmission>(
      row,
      columns: columns?.call(CodingSubmission.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CodingSubmission] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CodingSubmission?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CodingSubmissionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CodingSubmission>(
      id,
      columnValues: columnValues(CodingSubmission.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CodingSubmission]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CodingSubmission>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CodingSubmissionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CodingSubmissionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CodingSubmissionTable>? orderBy,
    _is.OrderByListBuilder<CodingSubmissionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CodingSubmission>(
      columnValues: columnValues(CodingSubmission.t.updateTable),
      where: where(CodingSubmission.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CodingSubmission.t),
      orderByList: orderByList?.call(CodingSubmission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CodingSubmission]s in the list and returns the deleted rows.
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
  Future<List<CodingSubmission>> delete(
    _is.DatabaseSession session,
    List<CodingSubmission> rows, {
    _is.OrderByBuilder<CodingSubmissionTable>? orderBy,
    _is.OrderByListBuilder<CodingSubmissionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CodingSubmission>(
      rows,
      orderBy: orderBy?.call(CodingSubmission.t),
      orderByList: orderByList?.call(CodingSubmission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CodingSubmission].
  Future<CodingSubmission> deleteRow(
    _is.DatabaseSession session,
    CodingSubmission row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CodingSubmission>(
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
  Future<List<CodingSubmission>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CodingSubmissionTable> where,
    _is.OrderByBuilder<CodingSubmissionTable>? orderBy,
    _is.OrderByListBuilder<CodingSubmissionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CodingSubmission>(
      where: where(CodingSubmission.t),
      orderBy: orderBy?.call(CodingSubmission.t),
      orderByList: orderByList?.call(CodingSubmission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CodingSubmissionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CodingSubmission>(
      where: where?.call(CodingSubmission.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CodingSubmission] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CodingSubmissionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CodingSubmission>(
      where: where(CodingSubmission.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class CodingSubmissionAttachRowRepository {
  const CodingSubmissionAttachRowRepository._();

  /// Creates a relation between the given [CodingSubmission] and [AuthUser]
  /// by setting the [CodingSubmission]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    CodingSubmission codingSubmission,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (codingSubmission.id == null) {
      throw ArgumentError.notNull('codingSubmission.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $codingSubmission = codingSubmission.copyWith(authUserId: authUser.id);
    await session.db.updateRow<CodingSubmission>(
      $codingSubmission,
      columns: [CodingSubmission.t.authUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [CodingSubmission] and [CodingChallenge]
  /// by setting the [CodingSubmission]'s foreign key `challengeId` to refer to the [CodingChallenge].
  Future<void> challenge(
    _is.DatabaseSession session,
    CodingSubmission codingSubmission,
    _iwux8vo8.CodingChallenge challenge, {
    _is.Transaction? transaction,
  }) async {
    if (codingSubmission.id == null) {
      throw ArgumentError.notNull('codingSubmission.id');
    }
    if (challenge.id == null) {
      throw ArgumentError.notNull('challenge.id');
    }

    var $codingSubmission = codingSubmission.copyWith(
      challengeId: challenge.id,
    );
    await session.db.updateRow<CodingSubmission>(
      $codingSubmission,
      columns: [CodingSubmission.t.challengeId],
      transaction: transaction,
    );
  }
}
