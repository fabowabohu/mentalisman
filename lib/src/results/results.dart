import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../exercises/common/task_session.dart';
import '../modules/training_module.dart';
import 'database.dart';

/// Must be overridden in [ProviderScope] with an opened database.
final databaseProvider = Provider<AppDatabase>(
  (ref) => throw UnimplementedError('databaseProvider not overridden'),
);

final resultRepositoryProvider = Provider<ResultRepository>(
  (ref) => ResultRepository(ref.watch(databaseProvider)),
);

/// Aggregated statistics of one module, computed from its results.
class ExerciseStats {
  const ExerciseStats({
    this.tasks = 0,
    this.firstTry = 0,
    this.solved = 0,
    this.totalMillis = 0,
  });

  /// Finished tasks (solved or revealed).
  final int tasks;

  /// Tasks solved with the first check.
  final int firstTry;

  /// Tasks solved at all; basis of [averageTime].
  final int solved;
  final int totalMillis;

  /// Share of tasks solved on the first try, 0..1; null without tasks.
  double? get firstTryRate => tasks == 0 ? null : firstTry / tasks;

  /// Average time of solved tasks; null if none solved.
  Duration? get averageTime =>
      solved == 0 ? null : Duration(milliseconds: totalMillis ~/ solved);

  @override
  bool operator ==(Object other) =>
      other is ExerciseStats &&
      other.tasks == tasks &&
      other.firstTry == firstTry &&
      other.solved == solved &&
      other.totalMillis == totalMillis;

  @override
  int get hashCode => Object.hash(tasks, firstTry, solved, totalMillis);
}

/// Live statistics of a module.
final statsProvider = StreamProvider.family<ExerciseStats, TrainingModule>(
  (ref, module) => ref.watch(resultRepositoryProvider).watchStats(module.id),
);

/// Fastest solved task of a module in one variant (personal best).
final bestTimeProvider =
    StreamProvider.family<Duration?, (TrainingModule, String)>(
      (ref, key) =>
          ref.watch(resultRepositoryProvider).watchBestTime(key.$1.id, key.$2),
    );

/// Reads and writes [SessionResult]s.
class ResultRepository {
  ResultRepository(this.db);

  final AppDatabase db;

  Future<void> record(
    String moduleId,
    TaskOutcome outcome, {
    String variant = '',
    Map<String, num> metrics = const {},
  }) => db
      .into(db.sessionResults)
      .insert(
        SessionResultsCompanion.insert(
          moduleId: moduleId,
          variant: Value(variant),
          startedAt: outcome.startedAt ?? DateTime.now(),
          durationMs: Value(outcome.time?.inMilliseconds),
          solved: outcome.solved,
          firstTry: outcome.firstTry,
          metrics: Value(jsonEncode(metrics)),
        ),
      );

  Stream<ExerciseStats> watchStats(String moduleId) => db
      .customSelect(
        'SELECT COUNT(*) AS tasks, '
        'COALESCE(SUM(first_try), 0) AS first_try, '
        'COALESCE(SUM(solved), 0) AS solved, '
        'COALESCE(SUM(CASE WHEN solved THEN duration_ms END), 0) AS total '
        'FROM session_results WHERE module_id = ?',
        variables: [Variable.withString(moduleId)],
        readsFrom: {db.sessionResults},
      )
      .watchSingle()
      .map(
        (r) => ExerciseStats(
          tasks: r.read<int>('tasks'),
          firstTry: r.read<int>('first_try'),
          solved: r.read<int>('solved'),
          totalMillis: r.read<int>('total'),
        ),
      );

  Stream<Duration?> watchBestTime(String moduleId, String variant) => db
      .customSelect(
        'SELECT MIN(duration_ms) AS best FROM session_results '
        'WHERE module_id = ? AND variant = ? AND solved',
        variables: [
          Variable.withString(moduleId),
          Variable.withString(variant),
        ],
        readsFrom: {db.sessionResults},
      )
      .watchSingle()
      .map((r) {
        final ms = r.readNullable<int>('best');
        return ms == null ? null : Duration(milliseconds: ms);
      });

  Future<List<SessionResult>> results(String moduleId) =>
      (db.select(db.sessionResults)
            ..where((t) => t.moduleId.equals(moduleId))
            ..orderBy([(t) => OrderingTerm.asc(t.id)]))
          .get();

  Future<void> reset(String moduleId) => (db.delete(
    db.sessionResults,
  )..where((t) => t.moduleId.equals(moduleId))).go();

  /// Variant of rows converted from the pre-database statistics.
  static const legacyVariant = 'legacy';

  /// Moves the aggregated counters of version 0.1 (`stats.<id>` in shared
  /// preferences) into result rows, keeping count, first-try rate and
  /// average time. Runs once; the old keys are removed afterwards.
  Future<void> migrateLegacyStats(
    SharedPreferences prefs,
    Iterable<String> moduleIds,
  ) async {
    for (final id in moduleIds) {
      final key = 'stats.$id';
      final raw = prefs.getString(key);
      if (raw == null) continue;
      try {
        final j = jsonDecode(raw) as Map<String, dynamic>;
        final tasks = j['tasks'] as int? ?? 0;
        final firstTry = j['firstTry'] as int? ?? 0;
        final solved = j['solved'] as int? ?? 0;
        final total = j['totalMillis'] as int? ?? 0;
        final avg = solved == 0 ? 0 : total ~/ solved;
        final at = DateTime.fromMillisecondsSinceEpoch(0);
        await db.batch((b) {
          for (var i = 0; i < tasks; i++) {
            final isSolved = i < solved;
            // Spread the rounding remainder so the sum stays exact.
            final ms = isSolved
                ? avg + (i < total - avg * solved ? 1 : 0)
                : null;
            b.insert(
              db.sessionResults,
              SessionResultsCompanion.insert(
                moduleId: id,
                variant: const Value(legacyVariant),
                startedAt: at,
                durationMs: Value(ms),
                solved: isSolved,
                firstTry: i < firstTry,
              ),
            );
          }
        });
      } on Object {
        // Unreadable old data is dropped.
      }
      await prefs.remove(key);
    }
  }
}
