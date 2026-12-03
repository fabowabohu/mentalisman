import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/locale_controller.dart';
import '../exercise.dart';
import 'task_session.dart';

/// Aggregated statistics of one exercise.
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

  ExerciseStats add(TaskOutcome o) => ExerciseStats(
    tasks: tasks + 1,
    firstTry: firstTry + (o.firstTry ? 1 : 0),
    solved: solved + (o.solved ? 1 : 0),
    totalMillis: totalMillis + (o.solved ? o.time!.inMilliseconds : 0),
  );

  Map<String, Object> toJson() => {
    'tasks': tasks,
    'firstTry': firstTry,
    'solved': solved,
    'totalMillis': totalMillis,
  };

  factory ExerciseStats.fromJson(Map<String, dynamic> j) => ExerciseStats(
    tasks: j['tasks'] as int? ?? 0,
    firstTry: j['firstTry'] as int? ?? 0,
    solved: j['solved'] as int? ?? 0,
    totalMillis: j['totalMillis'] as int? ?? 0,
  );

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

final statsProvider =
    NotifierProvider.family<StatsController, ExerciseStats, Exercise>(
      StatsController.new,
    );

/// Persists [ExerciseStats] per exercise in shared preferences.
class StatsController extends Notifier<ExerciseStats> {
  StatsController(this.exercise);

  final Exercise exercise;

  String get _key => 'stats.${exercise.slug}';

  @override
  ExerciseStats build() {
    final raw = ref.watch(sharedPreferencesProvider).getString(_key);
    if (raw == null) return const ExerciseStats();
    try {
      return ExerciseStats.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on Object {
      return const ExerciseStats();
    }
  }

  Future<void> record(TaskOutcome outcome) => _save(state.add(outcome));

  Future<void> reset() => _save(const ExerciseStats());

  Future<void> _save(ExerciseStats s) async {
    state = s;
    await ref
        .read(sharedPreferencesProvider)
        .setString(_key, jsonEncode(s.toJson()));
  }
}
