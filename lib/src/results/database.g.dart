// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $SessionResultsTable extends SessionResults
    with TableInfo<$SessionResultsTable, SessionResult> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _moduleIdMeta = const VerificationMeta(
    'moduleId',
  );
  @override
  late final GeneratedColumn<String> moduleId = GeneratedColumn<String>(
    'module_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _variantMeta = const VerificationMeta(
    'variant',
  );
  @override
  late final GeneratedColumn<String> variant = GeneratedColumn<String>(
    'variant',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _solvedMeta = const VerificationMeta('solved');
  @override
  late final GeneratedColumn<bool> solved = GeneratedColumn<bool>(
    'solved',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("solved" IN (0, 1))',
    ),
  );
  static const VerificationMeta _firstTryMeta = const VerificationMeta(
    'firstTry',
  );
  @override
  late final GeneratedColumn<bool> firstTry = GeneratedColumn<bool>(
    'first_try',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("first_try" IN (0, 1))',
    ),
  );
  static const VerificationMeta _metricsMeta = const VerificationMeta(
    'metrics',
  );
  @override
  late final GeneratedColumn<String> metrics = GeneratedColumn<String>(
    'metrics',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    moduleId,
    variant,
    startedAt,
    durationMs,
    solved,
    firstTry,
    metrics,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'session_results';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessionResult> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('module_id')) {
      context.handle(
        _moduleIdMeta,
        moduleId.isAcceptableOrUnknown(data['module_id']!, _moduleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_moduleIdMeta);
    }
    if (data.containsKey('variant')) {
      context.handle(
        _variantMeta,
        variant.isAcceptableOrUnknown(data['variant']!, _variantMeta),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('solved')) {
      context.handle(
        _solvedMeta,
        solved.isAcceptableOrUnknown(data['solved']!, _solvedMeta),
      );
    } else if (isInserting) {
      context.missing(_solvedMeta);
    }
    if (data.containsKey('first_try')) {
      context.handle(
        _firstTryMeta,
        firstTry.isAcceptableOrUnknown(data['first_try']!, _firstTryMeta),
      );
    } else if (isInserting) {
      context.missing(_firstTryMeta);
    }
    if (data.containsKey('metrics')) {
      context.handle(
        _metricsMeta,
        metrics.isAcceptableOrUnknown(data['metrics']!, _metricsMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SessionResult map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionResult(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      moduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module_id'],
      )!,
      variant: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}variant'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      ),
      solved: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}solved'],
      )!,
      firstTry: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}first_try'],
      )!,
      metrics: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metrics'],
      )!,
    );
  }

  @override
  $SessionResultsTable createAlias(String alias) {
    return $SessionResultsTable(attachedDatabase, alias);
  }
}

class SessionResult extends DataClass implements Insertable<SessionResult> {
  final int id;
  final String moduleId;

  /// Variant within the module, e.g. `4x4` or `multiply-3`; used for
  /// personal bests per difficulty.
  final String variant;
  final DateTime startedAt;

  /// Time until solved; null if not solved.
  final int? durationMs;
  final bool solved;
  final bool firstTry;

  /// Module-specific numbers as JSON object, e.g. `{"score":17,"of":20}`.
  final String metrics;
  const SessionResult({
    required this.id,
    required this.moduleId,
    required this.variant,
    required this.startedAt,
    this.durationMs,
    required this.solved,
    required this.firstTry,
    required this.metrics,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['module_id'] = Variable<String>(moduleId);
    map['variant'] = Variable<String>(variant);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || durationMs != null) {
      map['duration_ms'] = Variable<int>(durationMs);
    }
    map['solved'] = Variable<bool>(solved);
    map['first_try'] = Variable<bool>(firstTry);
    map['metrics'] = Variable<String>(metrics);
    return map;
  }

  SessionResultsCompanion toCompanion(bool nullToAbsent) {
    return SessionResultsCompanion(
      id: Value(id),
      moduleId: Value(moduleId),
      variant: Value(variant),
      startedAt: Value(startedAt),
      durationMs: durationMs == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMs),
      solved: Value(solved),
      firstTry: Value(firstTry),
      metrics: Value(metrics),
    );
  }

  factory SessionResult.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionResult(
      id: serializer.fromJson<int>(json['id']),
      moduleId: serializer.fromJson<String>(json['moduleId']),
      variant: serializer.fromJson<String>(json['variant']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      durationMs: serializer.fromJson<int?>(json['durationMs']),
      solved: serializer.fromJson<bool>(json['solved']),
      firstTry: serializer.fromJson<bool>(json['firstTry']),
      metrics: serializer.fromJson<String>(json['metrics']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'moduleId': serializer.toJson<String>(moduleId),
      'variant': serializer.toJson<String>(variant),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'durationMs': serializer.toJson<int?>(durationMs),
      'solved': serializer.toJson<bool>(solved),
      'firstTry': serializer.toJson<bool>(firstTry),
      'metrics': serializer.toJson<String>(metrics),
    };
  }

  SessionResult copyWith({
    int? id,
    String? moduleId,
    String? variant,
    DateTime? startedAt,
    Value<int?> durationMs = const Value.absent(),
    bool? solved,
    bool? firstTry,
    String? metrics,
  }) => SessionResult(
    id: id ?? this.id,
    moduleId: moduleId ?? this.moduleId,
    variant: variant ?? this.variant,
    startedAt: startedAt ?? this.startedAt,
    durationMs: durationMs.present ? durationMs.value : this.durationMs,
    solved: solved ?? this.solved,
    firstTry: firstTry ?? this.firstTry,
    metrics: metrics ?? this.metrics,
  );
  SessionResult copyWithCompanion(SessionResultsCompanion data) {
    return SessionResult(
      id: data.id.present ? data.id.value : this.id,
      moduleId: data.moduleId.present ? data.moduleId.value : this.moduleId,
      variant: data.variant.present ? data.variant.value : this.variant,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      solved: data.solved.present ? data.solved.value : this.solved,
      firstTry: data.firstTry.present ? data.firstTry.value : this.firstTry,
      metrics: data.metrics.present ? data.metrics.value : this.metrics,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionResult(')
          ..write('id: $id, ')
          ..write('moduleId: $moduleId, ')
          ..write('variant: $variant, ')
          ..write('startedAt: $startedAt, ')
          ..write('durationMs: $durationMs, ')
          ..write('solved: $solved, ')
          ..write('firstTry: $firstTry, ')
          ..write('metrics: $metrics')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    moduleId,
    variant,
    startedAt,
    durationMs,
    solved,
    firstTry,
    metrics,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionResult &&
          other.id == this.id &&
          other.moduleId == this.moduleId &&
          other.variant == this.variant &&
          other.startedAt == this.startedAt &&
          other.durationMs == this.durationMs &&
          other.solved == this.solved &&
          other.firstTry == this.firstTry &&
          other.metrics == this.metrics);
}

class SessionResultsCompanion extends UpdateCompanion<SessionResult> {
  final Value<int> id;
  final Value<String> moduleId;
  final Value<String> variant;
  final Value<DateTime> startedAt;
  final Value<int?> durationMs;
  final Value<bool> solved;
  final Value<bool> firstTry;
  final Value<String> metrics;
  const SessionResultsCompanion({
    this.id = const Value.absent(),
    this.moduleId = const Value.absent(),
    this.variant = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.solved = const Value.absent(),
    this.firstTry = const Value.absent(),
    this.metrics = const Value.absent(),
  });
  SessionResultsCompanion.insert({
    this.id = const Value.absent(),
    required String moduleId,
    this.variant = const Value.absent(),
    required DateTime startedAt,
    this.durationMs = const Value.absent(),
    required bool solved,
    required bool firstTry,
    this.metrics = const Value.absent(),
  }) : moduleId = Value(moduleId),
       startedAt = Value(startedAt),
       solved = Value(solved),
       firstTry = Value(firstTry);
  static Insertable<SessionResult> custom({
    Expression<int>? id,
    Expression<String>? moduleId,
    Expression<String>? variant,
    Expression<DateTime>? startedAt,
    Expression<int>? durationMs,
    Expression<bool>? solved,
    Expression<bool>? firstTry,
    Expression<String>? metrics,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (moduleId != null) 'module_id': moduleId,
      if (variant != null) 'variant': variant,
      if (startedAt != null) 'started_at': startedAt,
      if (durationMs != null) 'duration_ms': durationMs,
      if (solved != null) 'solved': solved,
      if (firstTry != null) 'first_try': firstTry,
      if (metrics != null) 'metrics': metrics,
    });
  }

  SessionResultsCompanion copyWith({
    Value<int>? id,
    Value<String>? moduleId,
    Value<String>? variant,
    Value<DateTime>? startedAt,
    Value<int?>? durationMs,
    Value<bool>? solved,
    Value<bool>? firstTry,
    Value<String>? metrics,
  }) {
    return SessionResultsCompanion(
      id: id ?? this.id,
      moduleId: moduleId ?? this.moduleId,
      variant: variant ?? this.variant,
      startedAt: startedAt ?? this.startedAt,
      durationMs: durationMs ?? this.durationMs,
      solved: solved ?? this.solved,
      firstTry: firstTry ?? this.firstTry,
      metrics: metrics ?? this.metrics,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (moduleId.present) {
      map['module_id'] = Variable<String>(moduleId.value);
    }
    if (variant.present) {
      map['variant'] = Variable<String>(variant.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (solved.present) {
      map['solved'] = Variable<bool>(solved.value);
    }
    if (firstTry.present) {
      map['first_try'] = Variable<bool>(firstTry.value);
    }
    if (metrics.present) {
      map['metrics'] = Variable<String>(metrics.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionResultsCompanion(')
          ..write('id: $id, ')
          ..write('moduleId: $moduleId, ')
          ..write('variant: $variant, ')
          ..write('startedAt: $startedAt, ')
          ..write('durationMs: $durationMs, ')
          ..write('solved: $solved, ')
          ..write('firstTry: $firstTry, ')
          ..write('metrics: $metrics')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SessionResultsTable sessionResults = $SessionResultsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [sessionResults];
}

typedef $$SessionResultsTableCreateCompanionBuilder =
    SessionResultsCompanion Function({
      Value<int> id,
      required String moduleId,
      Value<String> variant,
      required DateTime startedAt,
      Value<int?> durationMs,
      required bool solved,
      required bool firstTry,
      Value<String> metrics,
    });
typedef $$SessionResultsTableUpdateCompanionBuilder =
    SessionResultsCompanion Function({
      Value<int> id,
      Value<String> moduleId,
      Value<String> variant,
      Value<DateTime> startedAt,
      Value<int?> durationMs,
      Value<bool> solved,
      Value<bool> firstTry,
      Value<String> metrics,
    });

class $$SessionResultsTableFilterComposer
    extends Composer<_$AppDatabase, $SessionResultsTable> {
  $$SessionResultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moduleId => $composableBuilder(
    column: $table.moduleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get variant => $composableBuilder(
    column: $table.variant,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get solved => $composableBuilder(
    column: $table.solved,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get firstTry => $composableBuilder(
    column: $table.firstTry,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metrics => $composableBuilder(
    column: $table.metrics,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SessionResultsTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionResultsTable> {
  $$SessionResultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moduleId => $composableBuilder(
    column: $table.moduleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get variant => $composableBuilder(
    column: $table.variant,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get solved => $composableBuilder(
    column: $table.solved,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get firstTry => $composableBuilder(
    column: $table.firstTry,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metrics => $composableBuilder(
    column: $table.metrics,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SessionResultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionResultsTable> {
  $$SessionResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get moduleId =>
      $composableBuilder(column: $table.moduleId, builder: (column) => column);

  GeneratedColumn<String> get variant =>
      $composableBuilder(column: $table.variant, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get solved =>
      $composableBuilder(column: $table.solved, builder: (column) => column);

  GeneratedColumn<bool> get firstTry =>
      $composableBuilder(column: $table.firstTry, builder: (column) => column);

  GeneratedColumn<String> get metrics =>
      $composableBuilder(column: $table.metrics, builder: (column) => column);
}

class $$SessionResultsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionResultsTable,
          SessionResult,
          $$SessionResultsTableFilterComposer,
          $$SessionResultsTableOrderingComposer,
          $$SessionResultsTableAnnotationComposer,
          $$SessionResultsTableCreateCompanionBuilder,
          $$SessionResultsTableUpdateCompanionBuilder,
          (
            SessionResult,
            BaseReferences<_$AppDatabase, $SessionResultsTable, SessionResult>,
          ),
          SessionResult,
          PrefetchHooks Function()
        > {
  $$SessionResultsTableTableManager(
    _$AppDatabase db,
    $SessionResultsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionResultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionResultsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> moduleId = const Value.absent(),
                Value<String> variant = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<bool> solved = const Value.absent(),
                Value<bool> firstTry = const Value.absent(),
                Value<String> metrics = const Value.absent(),
              }) => SessionResultsCompanion(
                id: id,
                moduleId: moduleId,
                variant: variant,
                startedAt: startedAt,
                durationMs: durationMs,
                solved: solved,
                firstTry: firstTry,
                metrics: metrics,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String moduleId,
                Value<String> variant = const Value.absent(),
                required DateTime startedAt,
                Value<int?> durationMs = const Value.absent(),
                required bool solved,
                required bool firstTry,
                Value<String> metrics = const Value.absent(),
              }) => SessionResultsCompanion.insert(
                id: id,
                moduleId: moduleId,
                variant: variant,
                startedAt: startedAt,
                durationMs: durationMs,
                solved: solved,
                firstTry: firstTry,
                metrics: metrics,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SessionResultsTable, SessionResult>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SessionResultsTable,
                    SessionResult
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SessionResultsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionResultsTable,
      SessionResult,
      $$SessionResultsTableFilterComposer,
      $$SessionResultsTableOrderingComposer,
      $$SessionResultsTableAnnotationComposer,
      $$SessionResultsTableCreateCompanionBuilder,
      $$SessionResultsTableUpdateCompanionBuilder,
      (
        SessionResult,
        BaseReferences<_$AppDatabase, $SessionResultsTable, SessionResult>,
      ),
      SessionResult,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SessionResultsTableTableManager get sessionResults =>
      $$SessionResultsTableTableManager(_db, _db.sessionResults);
}
