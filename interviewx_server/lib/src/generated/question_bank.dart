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
import 'enums/difficulty.dart' as _itkyyl7m;
import 'enums/question_category.dart' as _i1jwn7ia;

abstract class QuestionBank
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  QuestionBank._({
    this.id,
    required this.category,
    required this.subject,
    this.topic,
    required this.difficulty,
    required this.text,
    this.explanation,
    this.hint,
    this.sampleAnswer,
    required this.tags,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : isDemo = isDemo ?? false,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory QuestionBank({
    int? id,
    required _i1jwn7ia.QuestionCategory category,
    required String subject,
    String? topic,
    required _itkyyl7m.Difficulty difficulty,
    required String text,
    String? explanation,
    String? hint,
    String? sampleAnswer,
    required List<String> tags,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _QuestionBankImpl;

  factory QuestionBank.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestionBank(
      id: jsonSerialization['id'] as int?,
      category: _i1jwn7ia.QuestionCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      subject: jsonSerialization['subject'] as String,
      topic: jsonSerialization['topic'] as String?,
      difficulty: _itkyyl7m.Difficulty.fromJson(
        (jsonSerialization['difficulty'] as String),
      ),
      text: jsonSerialization['text'] as String,
      explanation: jsonSerialization['explanation'] as String?,
      hint: jsonSerialization['hint'] as String?,
      sampleAnswer: jsonSerialization['sampleAnswer'] as String?,
      tags: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['tags'],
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
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = QuestionBankTable();

  static const db = QuestionBankRepository._();

  @override
  int? id;

  _i1jwn7ia.QuestionCategory category;

  String subject;

  String? topic;

  _itkyyl7m.Difficulty difficulty;

  String text;

  String? explanation;

  String? hint;

  String? sampleAnswer;

  List<String> tags;

  bool isDemo;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [QuestionBank]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuestionBank copyWith({
    int? id,
    _i1jwn7ia.QuestionCategory? category,
    String? subject,
    String? topic,
    _itkyyl7m.Difficulty? difficulty,
    String? text,
    String? explanation,
    String? hint,
    String? sampleAnswer,
    List<String>? tags,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestionBank',
      if (id != null) 'id': id,
      'category': category.toJson(),
      'subject': subject,
      if (topic != null) 'topic': topic,
      'difficulty': difficulty.toJson(),
      'text': text,
      if (explanation != null) 'explanation': explanation,
      if (hint != null) 'hint': hint,
      if (sampleAnswer != null) 'sampleAnswer': sampleAnswer,
      'tags': tags.toJson(),
      'isDemo': isDemo,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuestionBank',
      if (id != null) 'id': id,
      'category': category.toJson(),
      'subject': subject,
      if (topic != null) 'topic': topic,
      'difficulty': difficulty.toJson(),
      'text': text,
      if (explanation != null) 'explanation': explanation,
      if (hint != null) 'hint': hint,
      if (sampleAnswer != null) 'sampleAnswer': sampleAnswer,
      'tags': tags.toJson(),
      'isDemo': isDemo,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static QuestionBankInclude include() {
    return QuestionBankInclude._();
  }

  static QuestionBankIncludeList includeList({
    _is.WhereExpressionBuilder<QuestionBankTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestionBankTable>? orderBy,
    _is.OrderByListBuilder<QuestionBankTable>? orderByList,
    QuestionBankInclude? include,
  }) {
    return QuestionBankIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuestionBank.t),
      orderByList: orderByList?.call(QuestionBank.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuestionBankImpl extends QuestionBank {
  _QuestionBankImpl({
    int? id,
    required _i1jwn7ia.QuestionCategory category,
    required String subject,
    String? topic,
    required _itkyyl7m.Difficulty difficulty,
    required String text,
    String? explanation,
    String? hint,
    String? sampleAnswer,
    required List<String> tags,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         category: category,
         subject: subject,
         topic: topic,
         difficulty: difficulty,
         text: text,
         explanation: explanation,
         hint: hint,
         sampleAnswer: sampleAnswer,
         tags: tags,
         isDemo: isDemo,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QuestionBank]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QuestionBank copyWith({
    Object? id = _Undefined,
    _i1jwn7ia.QuestionCategory? category,
    String? subject,
    Object? topic = _Undefined,
    _itkyyl7m.Difficulty? difficulty,
    String? text,
    Object? explanation = _Undefined,
    Object? hint = _Undefined,
    Object? sampleAnswer = _Undefined,
    List<String>? tags,
    bool? isDemo,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QuestionBank(
      id: id is int? ? id : this.id,
      category: category ?? this.category,
      subject: subject ?? this.subject,
      topic: topic is String? ? topic : this.topic,
      difficulty: difficulty ?? this.difficulty,
      text: text ?? this.text,
      explanation: explanation is String? ? explanation : this.explanation,
      hint: hint is String? ? hint : this.hint,
      sampleAnswer: sampleAnswer is String? ? sampleAnswer : this.sampleAnswer,
      tags: tags ?? this.tags.map((e0) => e0).toList(),
      isDemo: isDemo ?? this.isDemo,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class QuestionBankUpdateTable extends _is.UpdateTable<QuestionBankTable> {
  QuestionBankUpdateTable(super.table);

  _is.ColumnValue<_i1jwn7ia.QuestionCategory, _i1jwn7ia.QuestionCategory>
  category(_i1jwn7ia.QuestionCategory value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> subject(String value) => _is.ColumnValue(
    table.subject,
    value,
  );

  _is.ColumnValue<String, String> topic(String? value) => _is.ColumnValue(
    table.topic,
    value,
  );

  _is.ColumnValue<_itkyyl7m.Difficulty, _itkyyl7m.Difficulty> difficulty(
    _itkyyl7m.Difficulty value,
  ) => _is.ColumnValue(
    table.difficulty,
    value,
  );

  _is.ColumnValue<String, String> text(String value) => _is.ColumnValue(
    table.text,
    value,
  );

  _is.ColumnValue<String, String> explanation(String? value) => _is.ColumnValue(
    table.explanation,
    value,
  );

  _is.ColumnValue<String, String> hint(String? value) => _is.ColumnValue(
    table.hint,
    value,
  );

  _is.ColumnValue<String, String> sampleAnswer(String? value) =>
      _is.ColumnValue(
        table.sampleAnswer,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> tags(List<String> value) =>
      _is.ColumnValue(
        table.tags,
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

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class QuestionBankTable extends _is.Table<int?> {
  QuestionBankTable({super.tableRelation}) : super(tableName: 'question_bank') {
    updateTable = QuestionBankUpdateTable(this);
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    subject = _is.ColumnString(
      'subject',
      this,
    );
    topic = _is.ColumnString(
      'topic',
      this,
    );
    difficulty = _is.ColumnEnum(
      'difficulty',
      this,
      _is.EnumSerialization.byName,
    );
    text = _is.ColumnString(
      'text',
      this,
    );
    explanation = _is.ColumnString(
      'explanation',
      this,
    );
    hint = _is.ColumnString(
      'hint',
      this,
    );
    sampleAnswer = _is.ColumnString(
      'sampleAnswer',
      this,
    );
    tags = _is.ColumnSerializable<List<String>>(
      'tags',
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
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final QuestionBankUpdateTable updateTable;

  late final _is.ColumnEnum<_i1jwn7ia.QuestionCategory> category;

  late final _is.ColumnString subject;

  late final _is.ColumnString topic;

  late final _is.ColumnEnum<_itkyyl7m.Difficulty> difficulty;

  late final _is.ColumnString text;

  late final _is.ColumnString explanation;

  late final _is.ColumnString hint;

  late final _is.ColumnString sampleAnswer;

  late final _is.ColumnSerializable<List<String>> tags;

  late final _is.ColumnBool isDemo;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    category,
    subject,
    topic,
    difficulty,
    text,
    explanation,
    hint,
    sampleAnswer,
    tags,
    isDemo,
    isActive,
    createdAt,
    updatedAt,
  ];
}

class QuestionBankInclude extends _is.IncludeObject {
  QuestionBankInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => QuestionBank.t;
}

class QuestionBankIncludeList extends _is.IncludeList {
  QuestionBankIncludeList._({
    _is.WhereExpressionBuilder<QuestionBankTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QuestionBank.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => QuestionBank.t;
}

class QuestionBankRepository {
  const QuestionBankRepository._();

  /// Returns a list of [QuestionBank]s matching the given query parameters.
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
  Future<List<QuestionBank>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestionBankTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestionBankTable>? orderBy,
    _is.OrderByListBuilder<QuestionBankTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QuestionBank>(
      where: where?.call(QuestionBank.t),
      orderBy: orderBy?.call(QuestionBank.t),
      orderByList: orderByList?.call(QuestionBank.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [QuestionBank]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `QuestionBank.t`.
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
  _ida.Stream<List<QuestionBank>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestionBankTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestionBankTable>? orderBy,
    _is.OrderByListBuilder<QuestionBankTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<QuestionBank>(
      where: where?.call(QuestionBank.t),
      orderBy: orderBy?.call(QuestionBank.t),
      orderByList: orderByList?.call(QuestionBank.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [QuestionBank] matching the given query parameters.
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
  Future<QuestionBank?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestionBankTable>? where,
    int? offset,
    _is.OrderByBuilder<QuestionBankTable>? orderBy,
    _is.OrderByListBuilder<QuestionBankTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QuestionBank>(
      where: where?.call(QuestionBank.t),
      orderBy: orderBy?.call(QuestionBank.t),
      orderByList: orderByList?.call(QuestionBank.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QuestionBank] by its [id] or null if no such row exists.
  Future<QuestionBank?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QuestionBank>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QuestionBank]s in the list and returns the inserted rows.
  ///
  /// The returned [QuestionBank]s will have their `id` fields set.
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
  Future<List<QuestionBank>> insert(
    _is.DatabaseSession session,
    List<QuestionBank> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QuestionBank>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QuestionBank] and returns the inserted row.
  ///
  /// The returned [QuestionBank] will have its `id` field set.
  Future<QuestionBank> insertRow(
    _is.DatabaseSession session,
    QuestionBank row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QuestionBank>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QuestionBank]s in the list and returns the resulting rows.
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
  /// The returned [QuestionBank]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestionBank>> upsert(
    _is.DatabaseSession session,
    List<QuestionBank> rows, {
    required _is.ColumnSelections<QuestionBankTable> conflictColumns,
    _is.ColumnSelections<QuestionBankTable>? updateColumns,
    _is.WhereExpressionBuilder<QuestionBankTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QuestionBank>(
      rows,
      conflictColumns: conflictColumns(QuestionBank.t),
      updateColumns: updateColumns?.call(QuestionBank.t),
      updateWhere: updateWhere?.call(QuestionBank.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QuestionBank] and returns the resulting row.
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
  /// The returned [QuestionBank] will have its `id` field set.
  Future<QuestionBank?> upsertRow(
    _is.DatabaseSession session,
    QuestionBank row, {
    required _is.ColumnSelections<QuestionBankTable> conflictColumns,
    _is.ColumnSelections<QuestionBankTable>? updateColumns,
    _is.WhereExpressionBuilder<QuestionBankTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QuestionBank>(
      row,
      conflictColumns: conflictColumns(QuestionBank.t),
      updateColumns: updateColumns?.call(QuestionBank.t),
      updateWhere: updateWhere?.call(QuestionBank.t),
      transaction: transaction,
    );
  }

  /// Updates all [QuestionBank]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestionBank>> update(
    _is.DatabaseSession session,
    List<QuestionBank> rows, {
    _is.ColumnSelections<QuestionBankTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QuestionBank>(
      rows,
      columns: columns?.call(QuestionBank.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QuestionBank]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QuestionBank> updateRow(
    _is.DatabaseSession session,
    QuestionBank row, {
    _is.ColumnSelections<QuestionBankTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QuestionBank>(
      row,
      columns: columns?.call(QuestionBank.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QuestionBank] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QuestionBank?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<QuestionBankUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QuestionBank>(
      id,
      columnValues: columnValues(QuestionBank.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QuestionBank]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestionBank>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuestionBankUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QuestionBankTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestionBankTable>? orderBy,
    _is.OrderByListBuilder<QuestionBankTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QuestionBank>(
      columnValues: columnValues(QuestionBank.t.updateTable),
      where: where(QuestionBank.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuestionBank.t),
      orderByList: orderByList?.call(QuestionBank.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QuestionBank]s in the list and returns the deleted rows.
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
  Future<List<QuestionBank>> delete(
    _is.DatabaseSession session,
    List<QuestionBank> rows, {
    _is.OrderByBuilder<QuestionBankTable>? orderBy,
    _is.OrderByListBuilder<QuestionBankTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QuestionBank>(
      rows,
      orderBy: orderBy?.call(QuestionBank.t),
      orderByList: orderByList?.call(QuestionBank.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QuestionBank].
  Future<QuestionBank> deleteRow(
    _is.DatabaseSession session,
    QuestionBank row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QuestionBank>(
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
  Future<List<QuestionBank>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuestionBankTable> where,
    _is.OrderByBuilder<QuestionBankTable>? orderBy,
    _is.OrderByListBuilder<QuestionBankTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QuestionBank>(
      where: where(QuestionBank.t),
      orderBy: orderBy?.call(QuestionBank.t),
      orderByList: orderByList?.call(QuestionBank.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestionBankTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QuestionBank>(
      where: where?.call(QuestionBank.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QuestionBank] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuestionBankTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QuestionBank>(
      where: where(QuestionBank.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
