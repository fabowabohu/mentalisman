import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mentalisman/src/exercises/common/task_session.dart';
import 'package:mentalisman/src/results/database.dart';
import 'package:mentalisman/src/results/results.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/test_db.dart';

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
      expect(o.startedAt, DateTime(2026));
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

  group('ResultRepository', () {
    late AppDatabase db;
    late ResultRepository repo;

    setUp(() {
      db = testDatabase();
      repo = ResultRepository(db);
    });
    tearDown(() => db.close());

    TaskOutcome solved(int seconds, {bool firstTry = true}) => TaskOutcome(
      firstTry: firstTry,
      solved: true,
      time: Duration(seconds: seconds),
      startedAt: DateTime(2026, 12, 3),
    );

    test('aggregates per module', () async {
      expect(await repo.watchStats('mental-math').first, const ExerciseStats());
      await repo.record('mental-math', solved(10), variant: 'add-2');
      await repo.record(
        'mental-math',
        solved(20, firstTry: false),
        variant: 'add-2',
      );
      await repo.record(
        'mental-math',
        const TaskOutcome(firstTry: false, solved: false),
        variant: 'add-2',
      );
      await repo.record('magic-square', solved(5), variant: '3x3');

      final st = await repo.watchStats('mental-math').first;
      expect(st.tasks, 3);
      expect(st.firstTry, 1);
      expect(st.solved, 2);
      expect(st.firstTryRate, closeTo(1 / 3, 1e-9));
      expect(st.averageTime, const Duration(seconds: 15));
      expect((await repo.watchStats('magic-square').first).tasks, 1);
    });

    test('best time per variant', () async {
      await repo.record('mental-math', solved(9), variant: 'add-2');
      await repo.record('mental-math', solved(4), variant: 'add-2');
      await repo.record('mental-math', solved(2), variant: 'add-3');
      await repo.record(
        'mental-math',
        const TaskOutcome(firstTry: false, solved: false),
        variant: 'add-2',
      );
      expect(
        await repo.watchBestTime('mental-math', 'add-2').first,
        const Duration(seconds: 4),
      );
      expect(await repo.watchBestTime('mental-math', 'mul-2').first, isNull);
    });

    test('stores variant, start time and metrics', () async {
      await repo.record(
        'giant-memory',
        solved(30),
        variant: '20-nouns',
        metrics: {'score': 17, 'of': 20},
      );
      final r = (await repo.results('giant-memory')).single;
      expect(r.variant, '20-nouns');
      expect(r.startedAt, DateTime(2026, 12, 3));
      expect(r.durationMs, 30000);
      expect(jsonDecode(r.metrics), {'score': 17, 'of': 20});
    });

    test('reset clears only one module', () async {
      await repo.record('mental-math', solved(1));
      await repo.record('magic-square', solved(1));
      await repo.reset('mental-math');
      expect((await repo.watchStats('mental-math').first).tasks, 0);
      expect((await repo.watchStats('magic-square').first).tasks, 1);
    });

    test('migrates statistics of version 0.1', () async {
      SharedPreferences.setMockInitialValues({
        'stats.mental-math': jsonEncode({
          'tasks': 5,
          'firstTry': 2,
          'solved': 3,
          'totalMillis': 10001,
        }),
        'stats.magic-square': 'garbage',
      });
      final prefs = await SharedPreferences.getInstance();
      await repo.migrateLegacyStats(prefs, ['mental-math', 'magic-square']);

      final st = await repo.watchStats('mental-math').first;
      expect(st.tasks, 5);
      expect(st.firstTry, 2);
      expect(st.solved, 3);
      expect(st.totalMillis, 10001);
      expect((await repo.watchStats('magic-square').first).tasks, 0);
      expect(prefs.getString('stats.mental-math'), isNull);
      expect(prefs.getString('stats.magic-square'), isNull);

      // Running again changes nothing.
      await repo.migrateLegacyStats(prefs, ['mental-math']);
      expect((await repo.watchStats('mental-math').first).tasks, 5);
    });
  });
}
