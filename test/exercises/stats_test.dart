import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mentalisman/src/exercises/common/stats.dart';
import 'package:mentalisman/src/exercises/common/task_session.dart';
import 'package:mentalisman/src/exercises/exercise.dart';
import 'package:mentalisman/src/settings/locale_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('TaskSession', () {
    late DateTime now;
    TaskSession session() => TaskSession(clock: () => now);

    setUp(() => now = DateTime(2026));

    test('first try', () {
      final s = session();
      now = now.add(const Duration(seconds: 7));
      final o = s.correct()!;
      expect(o.firstTry, isTrue);
      expect(o.solved, isTrue);
      expect(o.time, const Duration(seconds: 7));
      expect(s.correct(), isNull, reason: 'only counted once');
    });

    test('after wrong attempts', () {
      final s = session()
        ..wrong()
        ..wrong();
      now = now.add(const Duration(seconds: 3));
      final o = s.correct()!;
      expect(o.firstTry, isFalse);
      expect(o.solved, isTrue);
      expect(s.wrongAttempts, 2);
    });

    test('reveal stops the clock and counts as not solved', () {
      final s = session();
      now = now.add(const Duration(seconds: 4));
      final o = s.reveal()!;
      expect(o.solved, isFalse);
      now = now.add(const Duration(seconds: 10));
      expect(s.elapsed, const Duration(seconds: 4));
      expect(s.correct(), isNull);
    });
  });

  test('ExerciseStats aggregates', () {
    var st = const ExerciseStats();
    expect(st.firstTryRate, isNull);
    expect(st.averageTime, isNull);
    st = st
        .add(
          const TaskOutcome(
            firstTry: true,
            solved: true,
            time: Duration(seconds: 10),
          ),
        )
        .add(
          const TaskOutcome(
            firstTry: false,
            solved: true,
            time: Duration(seconds: 20),
          ),
        )
        .add(const TaskOutcome(firstTry: false, solved: false));
    expect(st.tasks, 3);
    expect(st.firstTryRate, closeTo(1 / 3, 1e-9));
    expect(st.averageTime, const Duration(seconds: 15));
  });

  test('StatsController persists per exercise and resets', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    var c = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    await c
        .read(statsProvider(Exercise.mentalMath).notifier)
        .record(
          const TaskOutcome(
            firstTry: true,
            solved: true,
            time: Duration(seconds: 2),
          ),
        );
    c.dispose();

    c = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    expect(c.read(statsProvider(Exercise.mentalMath)).tasks, 1);
    expect(c.read(statsProvider(Exercise.magicSquare)).tasks, 0);
    await c.read(statsProvider(Exercise.mentalMath).notifier).reset();
    expect(c.read(statsProvider(Exercise.mentalMath)), const ExerciseStats());
    c.dispose();
  });
}
