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
import 'enums/experience_level.dart' as _is783gn9;
import 'enums/user_role.dart' as _iez5w9yk;

/// Application profile of a signed-in user (separate from Serverpod's auth profile).
abstract class AppUserProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AppUserProfile._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.fullName,
    required this.email,
    this.imageUrl,
    this.education,
    this.experienceLevel,
    this.targetRole,
    required this.careerInterests,
    _iez5w9yk.UserRole? role,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : role = role ?? _iez5w9yk.UserRole.user,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory AppUserProfile({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String fullName,
    required String email,
    String? imageUrl,
    String? education,
    _is783gn9.ExperienceLevel? experienceLevel,
    String? targetRole,
    required List<String> careerInterests,
    _iez5w9yk.UserRole? role,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _AppUserProfileImpl;

  factory AppUserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppUserProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _iip2l6mm.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      education: jsonSerialization['education'] as String?,
      experienceLevel: jsonSerialization['experienceLevel'] == null
          ? null
          : _is783gn9.ExperienceLevel.fromJson(
              (jsonSerialization['experienceLevel'] as String),
            ),
      targetRole: jsonSerialization['targetRole'] as String?,
      careerInterests: _iip2l6mm.Protocol().deserialize<List<String>>(
        jsonSerialization['careerInterests'],
      ),
      role: jsonSerialization['role'] == null
          ? null
          : _iez5w9yk.UserRole.fromJson((jsonSerialization['role'] as String)),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = AppUserProfileTable();

  static const db = AppUserProfileRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

  String fullName;

  String email;

  String? imageUrl;

  String? education;

  _is783gn9.ExperienceLevel? experienceLevel;

  String? targetRole;

  List<String> careerInterests;

  _iez5w9yk.UserRole role;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AppUserProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AppUserProfile copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedAppUserProfile$authUser(),
    String? fullName,
    String? email,
    String? imageUrl,
    String? education,
    _is783gn9.ExperienceLevel? experienceLevel,
    String? targetRole,
    List<String>? careerInterests,
    _iez5w9yk.UserRole? role,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppUserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'email': email,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (education != null) 'education': education,
      if (experienceLevel != null) 'experienceLevel': experienceLevel?.toJson(),
      if (targetRole != null) 'targetRole': targetRole,
      'careerInterests': careerInterests.toJson(),
      'role': role.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppUserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'email': email,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (education != null) 'education': education,
      if (experienceLevel != null) 'experienceLevel': experienceLevel?.toJson(),
      if (targetRole != null) 'targetRole': targetRole,
      'careerInterests': careerInterests.toJson(),
      'role': role.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static AppUserProfileInclude include({_iacs.AuthUserInclude? authUser}) {
    return AppUserProfileInclude._(authUser: authUser);
  }

  static AppUserProfileIncludeList includeList({
    _is.WhereExpressionBuilder<AppUserProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppUserProfileTable>? orderBy,
    _is.OrderByListBuilder<AppUserProfileTable>? orderByList,
    AppUserProfileInclude? include,
  }) {
    return AppUserProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AppUserProfile.t),
      orderByList: orderByList?.call(AppUserProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedAppUserProfile$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedAppUserProfile$authUser();
}

class _AppUserProfileImpl extends AppUserProfile {
  _AppUserProfileImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String fullName,
    required String email,
    String? imageUrl,
    String? education,
    _is783gn9.ExperienceLevel? experienceLevel,
    String? targetRole,
    required List<String> careerInterests,
    _iez5w9yk.UserRole? role,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         fullName: fullName,
         email: email,
         imageUrl: imageUrl,
         education: education,
         experienceLevel: experienceLevel,
         targetRole: targetRole,
         careerInterests: careerInterests,
         role: role,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [AppUserProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AppUserProfile copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedAppUserProfile$authUser(),
    String? fullName,
    String? email,
    Object? imageUrl = _Undefined,
    Object? education = _Undefined,
    Object? experienceLevel = _Undefined,
    Object? targetRole = _Undefined,
    List<String>? careerInterests,
    _iez5w9yk.UserRole? role,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AppUserProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      education: education is String? ? education : this.education,
      experienceLevel: experienceLevel is _is783gn9.ExperienceLevel?
          ? experienceLevel
          : this.experienceLevel,
      targetRole: targetRole is String? ? targetRole : this.targetRole,
      careerInterests:
          careerInterests ?? this.careerInterests.map((e0) => e0).toList(),
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class AppUserProfileUpdateTable extends _is.UpdateTable<AppUserProfileTable> {
  AppUserProfileUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> fullName(String value) => _is.ColumnValue(
    table.fullName,
    value,
  );

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> imageUrl(String? value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<String, String> education(String? value) => _is.ColumnValue(
    table.education,
    value,
  );

  _is.ColumnValue<_is783gn9.ExperienceLevel, _is783gn9.ExperienceLevel>
  experienceLevel(_is783gn9.ExperienceLevel? value) => _is.ColumnValue(
    table.experienceLevel,
    value,
  );

  _is.ColumnValue<String, String> targetRole(String? value) => _is.ColumnValue(
    table.targetRole,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> careerInterests(
    List<String> value,
  ) => _is.ColumnValue(
    table.careerInterests,
    value,
  );

  _is.ColumnValue<_iez5w9yk.UserRole, _iez5w9yk.UserRole> role(
    _iez5w9yk.UserRole value,
  ) => _is.ColumnValue(
    table.role,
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

class AppUserProfileTable extends _is.Table<int?> {
  AppUserProfileTable({super.tableRelation})
    : super(tableName: 'app_user_profile') {
    updateTable = AppUserProfileUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    fullName = _is.ColumnString(
      'fullName',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
    education = _is.ColumnString(
      'education',
      this,
    );
    experienceLevel = _is.ColumnEnum(
      'experienceLevel',
      this,
      _is.EnumSerialization.byName,
    );
    targetRole = _is.ColumnString(
      'targetRole',
      this,
    );
    careerInterests = _is.ColumnSerializable<List<String>>(
      'careerInterests',
      this,
    );
    role = _is.ColumnEnum(
      'role',
      this,
      _is.EnumSerialization.byName,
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

  late final AppUserProfileUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnString fullName;

  late final _is.ColumnString email;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnString education;

  late final _is.ColumnEnum<_is783gn9.ExperienceLevel> experienceLevel;

  late final _is.ColumnString targetRole;

  late final _is.ColumnSerializable<List<String>> careerInterests;

  late final _is.ColumnEnum<_iez5w9yk.UserRole> role;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: AppUserProfile.t.authUserId,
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
    fullName,
    email,
    imageUrl,
    education,
    experienceLevel,
    targetRole,
    careerInterests,
    role,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class AppUserProfileInclude extends _is.IncludeObject {
  AppUserProfileInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => AppUserProfile.t;
}

class AppUserProfileIncludeList extends _is.IncludeList {
  AppUserProfileIncludeList._({
    _is.WhereExpressionBuilder<AppUserProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AppUserProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AppUserProfile.t;
}

class AppUserProfileRepository {
  const AppUserProfileRepository._();

  final attachRow = const AppUserProfileAttachRowRepository._();

  /// Returns a list of [AppUserProfile]s matching the given query parameters.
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
  Future<List<AppUserProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppUserProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppUserProfileTable>? orderBy,
    _is.OrderByListBuilder<AppUserProfileTable>? orderByList,
    _is.Transaction? transaction,
    AppUserProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AppUserProfile>(
      where: where?.call(AppUserProfile.t),
      orderBy: orderBy?.call(AppUserProfile.t),
      orderByList: orderByList?.call(AppUserProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AppUserProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AppUserProfile.t`.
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
  _ida.Stream<List<AppUserProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppUserProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppUserProfileTable>? orderBy,
    _is.OrderByListBuilder<AppUserProfileTable>? orderByList,
    AppUserProfileInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AppUserProfile>(
      where: where?.call(AppUserProfile.t),
      orderBy: orderBy?.call(AppUserProfile.t),
      orderByList: orderByList?.call(AppUserProfile.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AppUserProfile] matching the given query parameters.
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
  Future<AppUserProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppUserProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<AppUserProfileTable>? orderBy,
    _is.OrderByListBuilder<AppUserProfileTable>? orderByList,
    _is.Transaction? transaction,
    AppUserProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AppUserProfile>(
      where: where?.call(AppUserProfile.t),
      orderBy: orderBy?.call(AppUserProfile.t),
      orderByList: orderByList?.call(AppUserProfile.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AppUserProfile] by its [id] or null if no such row exists.
  Future<AppUserProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    AppUserProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AppUserProfile>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AppUserProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [AppUserProfile]s will have their `id` fields set.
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
  Future<List<AppUserProfile>> insert(
    _is.DatabaseSession session,
    List<AppUserProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AppUserProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AppUserProfile] and returns the inserted row.
  ///
  /// The returned [AppUserProfile] will have its `id` field set.
  Future<AppUserProfile> insertRow(
    _is.DatabaseSession session,
    AppUserProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AppUserProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AppUserProfile]s in the list and returns the resulting rows.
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
  /// The returned [AppUserProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AppUserProfile>> upsert(
    _is.DatabaseSession session,
    List<AppUserProfile> rows, {
    required _is.ColumnSelections<AppUserProfileTable> conflictColumns,
    _is.ColumnSelections<AppUserProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<AppUserProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AppUserProfile>(
      rows,
      conflictColumns: conflictColumns(AppUserProfile.t),
      updateColumns: updateColumns?.call(AppUserProfile.t),
      updateWhere: updateWhere?.call(AppUserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AppUserProfile] and returns the resulting row.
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
  /// The returned [AppUserProfile] will have its `id` field set.
  Future<AppUserProfile?> upsertRow(
    _is.DatabaseSession session,
    AppUserProfile row, {
    required _is.ColumnSelections<AppUserProfileTable> conflictColumns,
    _is.ColumnSelections<AppUserProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<AppUserProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AppUserProfile>(
      row,
      conflictColumns: conflictColumns(AppUserProfile.t),
      updateColumns: updateColumns?.call(AppUserProfile.t),
      updateWhere: updateWhere?.call(AppUserProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [AppUserProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AppUserProfile>> update(
    _is.DatabaseSession session,
    List<AppUserProfile> rows, {
    _is.ColumnSelections<AppUserProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AppUserProfile>(
      rows,
      columns: columns?.call(AppUserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AppUserProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AppUserProfile> updateRow(
    _is.DatabaseSession session,
    AppUserProfile row, {
    _is.ColumnSelections<AppUserProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AppUserProfile>(
      row,
      columns: columns?.call(AppUserProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AppUserProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AppUserProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AppUserProfileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AppUserProfile>(
      id,
      columnValues: columnValues(AppUserProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AppUserProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AppUserProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AppUserProfileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AppUserProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppUserProfileTable>? orderBy,
    _is.OrderByListBuilder<AppUserProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AppUserProfile>(
      columnValues: columnValues(AppUserProfile.t.updateTable),
      where: where(AppUserProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AppUserProfile.t),
      orderByList: orderByList?.call(AppUserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AppUserProfile]s in the list and returns the deleted rows.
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
  Future<List<AppUserProfile>> delete(
    _is.DatabaseSession session,
    List<AppUserProfile> rows, {
    _is.OrderByBuilder<AppUserProfileTable>? orderBy,
    _is.OrderByListBuilder<AppUserProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AppUserProfile>(
      rows,
      orderBy: orderBy?.call(AppUserProfile.t),
      orderByList: orderByList?.call(AppUserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AppUserProfile].
  Future<AppUserProfile> deleteRow(
    _is.DatabaseSession session,
    AppUserProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AppUserProfile>(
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
  Future<List<AppUserProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AppUserProfileTable> where,
    _is.OrderByBuilder<AppUserProfileTable>? orderBy,
    _is.OrderByListBuilder<AppUserProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AppUserProfile>(
      where: where(AppUserProfile.t),
      orderBy: orderBy?.call(AppUserProfile.t),
      orderByList: orderByList?.call(AppUserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppUserProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AppUserProfile>(
      where: where?.call(AppUserProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AppUserProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AppUserProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AppUserProfile>(
      where: where(AppUserProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class AppUserProfileAttachRowRepository {
  const AppUserProfileAttachRowRepository._();

  /// Creates a relation between the given [AppUserProfile] and [AuthUser]
  /// by setting the [AppUserProfile]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    AppUserProfile appUserProfile,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (appUserProfile.id == null) {
      throw ArgumentError.notNull('appUserProfile.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $appUserProfile = appUserProfile.copyWith(authUserId: authUser.id);
    await session.db.updateRow<AppUserProfile>(
      $appUserProfile,
      columns: [AppUserProfile.t.authUserId],
      transaction: transaction,
    );
  }
}
