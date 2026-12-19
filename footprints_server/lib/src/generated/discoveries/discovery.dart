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
import 'package:serverpod/serverpod.dart' as _is;

abstract class Discovery
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Discovery._({
    this.id,
    required this.userId,
    required this.placeId,
    required this.unlockedAt,
  });

  factory Discovery({
    int? id,
    required String userId,
    required int placeId,
    required DateTime unlockedAt,
  }) = _DiscoveryImpl;

  factory Discovery.fromJson(Map<String, dynamic> jsonSerialization) {
    return Discovery(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      placeId: jsonSerialization['placeId'] as int,
      unlockedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['unlockedAt'],
      ),
    );
  }

  static final t = DiscoveryTable();

  static const db = DiscoveryRepository._();

  @override
  int? id;

  String userId;

  int placeId;

  DateTime unlockedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Discovery]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Discovery copyWith({
    int? id,
    String? userId,
    int? placeId,
    DateTime? unlockedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Discovery',
      if (id != null) 'id': id,
      'userId': userId,
      'placeId': placeId,
      'unlockedAt': unlockedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Discovery',
      if (id != null) 'id': id,
      'userId': userId,
      'placeId': placeId,
      'unlockedAt': unlockedAt.toJson(),
    };
  }

  static DiscoveryInclude include() {
    return DiscoveryInclude._();
  }

  static DiscoveryIncludeList includeList({
    _is.WhereExpressionBuilder<DiscoveryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DiscoveryTable>? orderBy,
    _is.OrderByListBuilder<DiscoveryTable>? orderByList,
    DiscoveryInclude? include,
  }) {
    return DiscoveryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Discovery.t),
      orderByList: orderByList?.call(Discovery.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DiscoveryImpl extends Discovery {
  _DiscoveryImpl({
    int? id,
    required String userId,
    required int placeId,
    required DateTime unlockedAt,
  }) : super._(
         id: id,
         userId: userId,
         placeId: placeId,
         unlockedAt: unlockedAt,
       );

  /// Returns a shallow copy of this [Discovery]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Discovery copyWith({
    Object? id = _Undefined,
    String? userId,
    int? placeId,
    DateTime? unlockedAt,
  }) {
    return Discovery(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      placeId: placeId ?? this.placeId,
      unlockedAt: unlockedAt ?? this.unlockedAt,
    );
  }
}

class DiscoveryUpdateTable extends _is.UpdateTable<DiscoveryTable> {
  DiscoveryUpdateTable(super.table);

  _is.ColumnValue<String, String> userId(String value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> placeId(int value) => _is.ColumnValue(
    table.placeId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> unlockedAt(DateTime value) =>
      _is.ColumnValue(
        table.unlockedAt,
        value,
      );
}

class DiscoveryTable extends _is.Table<int?> {
  DiscoveryTable({super.tableRelation}) : super(tableName: 'discoveries') {
    updateTable = DiscoveryUpdateTable(this);
    userId = _is.ColumnString(
      'userId',
      this,
    );
    placeId = _is.ColumnInt(
      'placeId',
      this,
    );
    unlockedAt = _is.ColumnDateTime(
      'unlockedAt',
      this,
    );
  }

  late final DiscoveryUpdateTable updateTable;

  late final _is.ColumnString userId;

  late final _is.ColumnInt placeId;

  late final _is.ColumnDateTime unlockedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    placeId,
    unlockedAt,
  ];
}

class DiscoveryInclude extends _is.IncludeObject {
  DiscoveryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Discovery.t;
}

class DiscoveryIncludeList extends _is.IncludeList {
  DiscoveryIncludeList._({
    _is.WhereExpressionBuilder<DiscoveryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Discovery.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Discovery.t;
}

class DiscoveryRepository {
  const DiscoveryRepository._();

  /// Returns a list of [Discovery]s matching the given query parameters.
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
  Future<List<Discovery>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DiscoveryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DiscoveryTable>? orderBy,
    _is.OrderByListBuilder<DiscoveryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Discovery>(
      where: where?.call(Discovery.t),
      orderBy: orderBy?.call(Discovery.t),
      orderByList: orderByList?.call(Discovery.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Discovery]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Discovery.t`.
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
  _ida.Stream<List<Discovery>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DiscoveryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DiscoveryTable>? orderBy,
    _is.OrderByListBuilder<DiscoveryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Discovery>(
      where: where?.call(Discovery.t),
      orderBy: orderBy?.call(Discovery.t),
      orderByList: orderByList?.call(Discovery.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Discovery] matching the given query parameters.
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
  Future<Discovery?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DiscoveryTable>? where,
    int? offset,
    _is.OrderByBuilder<DiscoveryTable>? orderBy,
    _is.OrderByListBuilder<DiscoveryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Discovery>(
      where: where?.call(Discovery.t),
      orderBy: orderBy?.call(Discovery.t),
      orderByList: orderByList?.call(Discovery.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Discovery] by its [id] or null if no such row exists.
  Future<Discovery?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Discovery>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Discovery]s in the list and returns the inserted rows.
  ///
  /// The returned [Discovery]s will have their `id` fields set.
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
  Future<List<Discovery>> insert(
    _is.DatabaseSession session,
    List<Discovery> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Discovery>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Discovery] and returns the inserted row.
  ///
  /// The returned [Discovery] will have its `id` field set.
  Future<Discovery> insertRow(
    _is.DatabaseSession session,
    Discovery row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Discovery>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Discovery]s in the list and returns the resulting rows.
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
  /// The returned [Discovery]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Discovery>> upsert(
    _is.DatabaseSession session,
    List<Discovery> rows, {
    required _is.ColumnSelections<DiscoveryTable> conflictColumns,
    _is.ColumnSelections<DiscoveryTable>? updateColumns,
    _is.WhereExpressionBuilder<DiscoveryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Discovery>(
      rows,
      conflictColumns: conflictColumns(Discovery.t),
      updateColumns: updateColumns?.call(Discovery.t),
      updateWhere: updateWhere?.call(Discovery.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Discovery] and returns the resulting row.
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
  /// The returned [Discovery] will have its `id` field set.
  Future<Discovery?> upsertRow(
    _is.DatabaseSession session,
    Discovery row, {
    required _is.ColumnSelections<DiscoveryTable> conflictColumns,
    _is.ColumnSelections<DiscoveryTable>? updateColumns,
    _is.WhereExpressionBuilder<DiscoveryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Discovery>(
      row,
      conflictColumns: conflictColumns(Discovery.t),
      updateColumns: updateColumns?.call(Discovery.t),
      updateWhere: updateWhere?.call(Discovery.t),
      transaction: transaction,
    );
  }

  /// Updates all [Discovery]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Discovery>> update(
    _is.DatabaseSession session,
    List<Discovery> rows, {
    _is.ColumnSelections<DiscoveryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Discovery>(
      rows,
      columns: columns?.call(Discovery.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Discovery]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Discovery> updateRow(
    _is.DatabaseSession session,
    Discovery row, {
    _is.ColumnSelections<DiscoveryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Discovery>(
      row,
      columns: columns?.call(Discovery.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Discovery] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Discovery?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DiscoveryUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Discovery>(
      id,
      columnValues: columnValues(Discovery.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Discovery]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Discovery>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DiscoveryUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DiscoveryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DiscoveryTable>? orderBy,
    _is.OrderByListBuilder<DiscoveryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Discovery>(
      columnValues: columnValues(Discovery.t.updateTable),
      where: where(Discovery.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Discovery.t),
      orderByList: orderByList?.call(Discovery.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Discovery]s in the list and returns the deleted rows.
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
  Future<List<Discovery>> delete(
    _is.DatabaseSession session,
    List<Discovery> rows, {
    _is.OrderByBuilder<DiscoveryTable>? orderBy,
    _is.OrderByListBuilder<DiscoveryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Discovery>(
      rows,
      orderBy: orderBy?.call(Discovery.t),
      orderByList: orderByList?.call(Discovery.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Discovery].
  Future<Discovery> deleteRow(
    _is.DatabaseSession session,
    Discovery row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Discovery>(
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
  Future<List<Discovery>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DiscoveryTable> where,
    _is.OrderByBuilder<DiscoveryTable>? orderBy,
    _is.OrderByListBuilder<DiscoveryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Discovery>(
      where: where(Discovery.t),
      orderBy: orderBy?.call(Discovery.t),
      orderByList: orderByList?.call(Discovery.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DiscoveryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Discovery>(
      where: where?.call(Discovery.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Discovery] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DiscoveryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Discovery>(
      where: where(Discovery.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
