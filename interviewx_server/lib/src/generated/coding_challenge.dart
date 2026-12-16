/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:interviewx_server/src/generated/protocol.dart' as _iip2l6mm;
import 'package:serverpod/serverpod.dart' as _is;
import 'coding_test_case.dart' as _ioauwl34;
import 'enums/difficulty.dart' as _itkyyl7m;

abstract class CodingChallenge
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CodingChallenge._({
    this.id,
    required this.slug,
    required this.title,
    required this.statement,
    required this.difficulty,
    required this.tags,
    required this.starterCode,
    required this.sampleTests,
    this.hiddenTests,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
  }) : isDemo = isDemo ?? false,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory CodingChallenge({
    int? id,
    required String slug,
    required String title,
    required String statement,
    required _itkyyl7m.Difficulty difficulty,
    required List<String> tags,
    required Map<String, String> starterCode,
    required List<_ioauwl34.CodingTestCase> sampleTests,
    List<_ioauwl34.CodingTestCase>? hiddenTests,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
  }) = _CodingChallengeImpl;

  factory CodingChallenge.fromJson(Map<String, dynamic> jsonSerialization) {
    return CodingChallenge(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      title: jsonSerialization['title'] as String,
      statement: jsonSerialization['statement'] as String,
      difficulty: _itkyyl7m.Difficulty.fromJson(
        (jsonSerialization['difficulty'] as String),
      ),
      tags: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['tags'],
      ),
      starterCode: _iip2l6mm.Protocol().deserialize<Map<String, String>>(
        jsonSerialization['starterCode'],
      ),
      sampleTests: _iip2l6mm.Protocol()
          .deserialize<List<_ioauwl34.CodingTestCase>>(
            jsonSerialization['sampleTests'],
          ),
      hiddenTests: jsonSerialization['hiddenTests'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<List<_ioauwl34.CodingTestCase>>(
              jsonSerialization['hiddenTests'],
            ),
      isDemo: jsonSerialization['isDemo'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDemo']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = CodingChallengeTable();

  static const db = CodingChallengeRepository._();

  @override
  int? id;

  String slug;

  String title;

  String statement;

  _itkyyl7m.Difficulty difficulty;

  List<String> tags;

  Map<String, String> starterCode;

  List<_ioauwl34.CodingTestCase> sampleTests;

  List<_ioauwl34.CodingTestCase>? hiddenTests;

  bool isDemo;

  bool isActive;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CodingChallenge]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CodingChallenge copyWith({
    int? id,
    String? slug,
    String? title,
    String? statement,
    _itkyyl7m.Difficulty? difficulty,
    List<String>? tags,
    Map<String, String>? starterCode,
    List<_ioauwl34.CodingTestCase>? sampleTests,
    List<_ioauwl34.CodingTestCase>? hiddenTests =
        const _is.$UndefinedList<_ioauwl34.CodingTestCase>(),
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CodingChallenge',
      if (id != null) 'id': id,
      'slug': slug,
      'title': title,
      'statement': statement,
      'difficulty': difficulty.toJson(),
      'tags': tags.toJson(),
      'starterCode': starterCode.toJson(),
      'sampleTests': sampleTests.toJson(valueToJson: (v) => v.toJson()),
      if (hiddenTests != null)
        'hiddenTests': hiddenTests?.toJson(valueToJson: (v) => v.toJson()),
      'isDemo': isDemo,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CodingChallenge',
      if (id != null) 'id': id,
      'slug': slug,
      'title': title,
      'statement': statement,
      'difficulty': difficulty.toJson(),
      'tags': tags.toJson(),
      'starterCode': starterCode.toJson(),
      'sampleTests': sampleTests.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'isDemo': isDemo,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  static CodingChallengeInclude include() {
    return CodingChallengeInclude._();
  }

  static CodingChallengeIncludeList includeList({
    _is.WhereExpressionBuilder<CodingChallengeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CodingChallengeTable>? orderBy,
    _is.OrderByListBuilder<CodingChallengeTable>? orderByList,
    CodingChallengeInclude? include,
  }) {
    return CodingChallengeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CodingChallenge.t),
      orderByList: orderByList?.call(CodingChallenge.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CodingChallengeImpl extends CodingChallenge {
  _CodingChallengeImpl({
    int? id,
    required String slug,
    required String title,
    required String statement,
    required _itkyyl7m.Difficulty difficulty,
    required List<String> tags,
    required Map<String, String> starterCode,
    required List<_ioauwl34.CodingTestCase> sampleTests,
    List<_ioauwl34.CodingTestCase>? hiddenTests,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
  }) : super._(
         id: id,
         slug: slug,
         title: title,
         statement: statement,
         difficulty: difficulty,
         tags: tags,
         starterCode: starterCode,
         sampleTests: sampleTests,
         hiddenTests: hiddenTests,
         isDemo: isDemo,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CodingChallenge]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CodingChallenge copyWith({
    Object? id = _Undefined,
    String? slug,
    String? title,
    String? statement,
    _itkyyl7m.Difficulty? difficulty,
    List<String>? tags,
    Map<String, String>? starterCode,
    List<_ioauwl34.CodingTestCase>? sampleTests,
    List<_ioauwl34.CodingTestCase>? hiddenTests =
        const _is.$UndefinedList<_ioauwl34.CodingTestCase>(),
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return CodingChallenge(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      title: title ?? this.title,
      statement: statement ?? this.statement,
      difficulty: difficulty ?? this.difficulty,
      tags: tags ?? this.tags.map((e0) => e0).toList(),
      starterCode:
          starterCode ??
          this.starterCode.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      sampleTests:
          sampleTests ?? this.sampleTests.map((e0) => e0.copyWith()).toList(),
      hiddenTests: hiddenTests is _is.UndefinedSentinel
          ? this.hiddenTests?.map((e0) => e0.copyWith()).toList()
          : hiddenTests,
      isDemo: isDemo ?? this.isDemo,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CodingChallengeUpdateTable extends _is.UpdateTable<CodingChallengeTable> {
  CodingChallengeUpdateTable(super.table);

  _is.ColumnValue<String, String> slug(String value) => _is.ColumnValue(
    table.slug,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> statement(String value) => _is.ColumnValue(
    table.statement,
    value,
  );

  _is.ColumnValue<_itkyyl7m.Difficulty, _itkyyl7m.Difficulty> difficulty(
    _itkyyl7m.Difficulty value,
  ) => _is.ColumnValue(
    table.difficulty,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> tags(List<String> value) =>
      _is.ColumnValue(
        table.tags,
        value,
      );

  _is.ColumnValue<Map<String, String>, Map<String, String>> starterCode(
    Map<String, String> value,
  ) => _is.ColumnValue(
    table.starterCode,
    value,
  );

  _is.ColumnValue<
    List<_ioauwl34.CodingTestCase>,
    List<_ioauwl34.CodingTestCase>
  >
  sampleTests(List<_ioauwl34.CodingTestCase> value) => _is.ColumnValue(
    table.sampleTests,
    value,
  );

  _is.ColumnValue<
    List<_ioauwl34.CodingTestCase>,
    List<_ioauwl34.CodingTestCase>
  >
  hiddenTests(List<_ioauwl34.CodingTestCase>? value) => _is.ColumnValue(
    table.hiddenTests,
    value,
  );

  _is.ColumnValue<bool, bool> isDemo(bool value) => _is.ColumnValue(
    table.isDemo,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CodingChallengeTable extends _is.Table<int?> {
  CodingChallengeTable({super.tableRelation})
    : super(tableName: 'coding_challenge') {
    updateTable = CodingChallengeUpdateTable(this);
    slug = _is.ColumnString(
      'slug',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    statement = _is.ColumnString(
      'statement',
      this,
    );
    difficulty = _is.ColumnEnum(
      'difficulty',
      this,
      _is.EnumSerialization.byName,
    );
    tags = _is.ColumnSerializable<List<String>>(
      'tags',
      this,
    );
    starterCode = _is.ColumnSerializable<Map<String, String>>(
      'starterCode',
      this,
    );
    sampleTests = _is.ColumnSerializable<List<_ioauwl34.CodingTestCase>>(
      'sampleTests',
      this,
    );
    hiddenTests = _is.ColumnSerializable<List<_ioauwl34.CodingTestCase>>(
      'hiddenTests',
      this,
    );
    isDemo = _is.ColumnBool(
      'isDemo',
      this,
      hasDefault: true,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final CodingChallengeUpdateTable updateTable;

  late final _is.ColumnString slug;

  late final _is.ColumnString title;

  late final _is.ColumnString statement;

  late final _is.ColumnEnum<_itkyyl7m.Difficulty> difficulty;

  late final _is.ColumnSerializable<List<String>> tags;

  late final _is.ColumnSerializable<Map<String, String>> starterCode;

  late final _is.ColumnSerializable<List<_ioauwl34.CodingTestCase>> sampleTests;

  late final _is.ColumnSerializable<List<_ioauwl34.CodingTestCase>> hiddenTests;

  late final _is.ColumnBool isDemo;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    slug,
    title,
    statement,
    difficulty,
    tags,
    starterCode,
    sampleTests,
    hiddenTests,
    isDemo,
    isActive,
    createdAt,
  ];
}

class CodingChallengeInclude extends _is.IncludeObject {
  CodingChallengeInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CodingChallenge.t;
}

class CodingChallengeIncludeList extends _is.IncludeList {
  CodingChallengeIncludeList._({
    _is.WhereExpressionBuilder<CodingChallengeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CodingChallenge.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CodingChallenge.t;
}

class CodingChallengeRepository {
  const CodingChallengeRepository._();

  /// Returns a list of [CodingChallenge]s matching the given query parameters.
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
  Future<List<CodingChallenge>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CodingChallengeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CodingChallengeTable>? orderBy,
    _is.OrderByListBuilder<CodingChallengeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CodingChallenge>(
      where: where?.call(CodingChallenge.t),
      orderBy: orderBy?.call(CodingChallenge.t),
      orderByList: orderByList?.call(CodingChallenge.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CodingChallenge]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CodingChallenge.t`.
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
  _ida.Stream<List<CodingChallenge>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CodingChallengeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CodingChallengeTable>? orderBy,
    _is.OrderByListBuilder<CodingChallengeTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CodingChallenge>(
      where: where?.call(CodingChallenge.t),
      orderBy: orderBy?.call(CodingChallenge.t),
      orderByList: orderByList?.call(CodingChallenge.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CodingChallenge] matching the given query parameters.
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
  Future<CodingChallenge?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CodingChallengeTable>? where,
    int? offset,
    _is.OrderByBuilder<CodingChallengeTable>? orderBy,
    _is.OrderByListBuilder<CodingChallengeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CodingChallenge>(
      where: where?.call(CodingChallenge.t),
      orderBy: orderBy?.call(CodingChallenge.t),
      orderByList: orderByList?.call(CodingChallenge.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CodingChallenge] by its [id] or null if no such row exists.
  Future<CodingChallenge?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CodingChallenge>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CodingChallenge]s in the list and returns the inserted rows.
  ///
  /// The returned [CodingChallenge]s will have their `id` fields set.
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
  Future<List<CodingChallenge>> insert(
    _is.DatabaseSession session,
    List<CodingChallenge> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CodingChallenge>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CodingChallenge] and returns the inserted row.
  ///
  /// The returned [CodingChallenge] will have its `id` field set.
  Future<CodingChallenge> insertRow(
    _is.DatabaseSession session,
    CodingChallenge row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CodingChallenge>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CodingChallenge]s in the list and returns the resulting rows.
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
  /// The returned [CodingChallenge]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CodingChallenge>> upsert(
    _is.DatabaseSession session,
    List<CodingChallenge> rows, {
    required _is.ColumnSelections<CodingChallengeTable> conflictColumns,
    _is.ColumnSelections<CodingChallengeTable>? updateColumns,
    _is.WhereExpressionBuilder<CodingChallengeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CodingChallenge>(
      rows,
      conflictColumns: conflictColumns(CodingChallenge.t),
      updateColumns: updateColumns?.call(CodingChallenge.t),
      updateWhere: updateWhere?.call(CodingChallenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CodingChallenge] and returns the resulting row.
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
  /// The returned [CodingChallenge] will have its `id` field set.
  Future<CodingChallenge?> upsertRow(
    _is.DatabaseSession session,
    CodingChallenge row, {
    required _is.ColumnSelections<CodingChallengeTable> conflictColumns,
    _is.ColumnSelections<CodingChallengeTable>? updateColumns,
    _is.WhereExpressionBuilder<CodingChallengeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CodingChallenge>(
      row,
      conflictColumns: conflictColumns(CodingChallenge.t),
      updateColumns: updateColumns?.call(CodingChallenge.t),
      updateWhere: updateWhere?.call(CodingChallenge.t),
      transaction: transaction,
    );
  }

  /// Updates all [CodingChallenge]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CodingChallenge>> update(
    _is.DatabaseSession session,
    List<CodingChallenge> rows, {
    _is.ColumnSelections<CodingChallengeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CodingChallenge>(
      rows,
      columns: columns?.call(CodingChallenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CodingChallenge]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CodingChallenge> updateRow(
    _is.DatabaseSession session,
    CodingChallenge row, {
    _is.ColumnSelections<CodingChallengeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CodingChallenge>(
      row,
      columns: columns?.call(CodingChallenge.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CodingChallenge] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CodingChallenge?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CodingChallengeUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CodingChallenge>(
      id,
      columnValues: columnValues(CodingChallenge.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CodingChallenge]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CodingChallenge>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CodingChallengeUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CodingChallengeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CodingChallengeTable>? orderBy,
    _is.OrderByListBuilder<CodingChallengeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CodingChallenge>(
      columnValues: columnValues(CodingChallenge.t.updateTable),
      where: where(CodingChallenge.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CodingChallenge.t),
      orderByList: orderByList?.call(CodingChallenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CodingChallenge]s in the list and returns the deleted rows.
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
  Future<List<CodingChallenge>> delete(
    _is.DatabaseSession session,
    List<CodingChallenge> rows, {
    _is.OrderByBuilder<CodingChallengeTable>? orderBy,
    _is.OrderByListBuilder<CodingChallengeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CodingChallenge>(
      rows,
      orderBy: orderBy?.call(CodingChallenge.t),
      orderByList: orderByList?.call(CodingChallenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CodingChallenge].
  Future<CodingChallenge> deleteRow(
    _is.DatabaseSession session,
    CodingChallenge row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CodingChallenge>(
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
  Future<List<CodingChallenge>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CodingChallengeTable> where,
    _is.OrderByBuilder<CodingChallengeTable>? orderBy,
    _is.OrderByListBuilder<CodingChallengeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CodingChallenge>(
      where: where(CodingChallenge.t),
      orderBy: orderBy?.call(CodingChallenge.t),
      orderByList: orderByList?.call(CodingChallenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CodingChallengeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CodingChallenge>(
      where: where?.call(CodingChallenge.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CodingChallenge] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CodingChallengeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CodingChallenge>(
      where: where(CodingChallenge.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
