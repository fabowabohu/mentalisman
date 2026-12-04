import 'package:drift/drift.dart';

part 'database.g.dart';

/// One finished task or training session of any module.
///
/// Math modules write one row per task. Memory modules (later) write one
/// row per session and put their scores into [metrics].
@DataClassName('SessionResult')
class SessionResults extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get moduleId => text()();

  /// Variant within the module, e.g. `4x4` or `multiply-3`; used for
  /// personal bests per difficulty.
  TextColumn get variant => text().withDefault(const Constant(''))();
  DateTimeColumn get startedAt => dateTime()();

  /// Time until solved; null if not solved.
  IntColumn get durationMs => integer().nullable()();
  BoolColumn get solved => boolean()();
  BoolColumn get firstTry => boolean()();

  /// Module-specific numbers as JSON object, e.g. `{"score":17,"of":20}`.
  TextColumn get metrics => text().withDefault(const Constant('{}'))();
}

@DriftDatabase(tables: [SessionResults])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await m.createIndex(
        Index(
          'session_results_module',
          'CREATE INDEX session_results_module '
              'ON session_results (module_id, started_at)',
        ),
      );
    },
  );
}
