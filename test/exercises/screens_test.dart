import 'dart:convert';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mentalisman/src/app/app.dart';
import 'package:mentalisman/src/exercises/common/exercise_widgets.dart';
import 'package:mentalisman/src/exercises/day_for_date/calendar_names.dart';
import 'package:mentalisman/src/exercises/day_for_date/day_for_date.dart';
import 'package:mentalisman/src/exercises/day_for_date/day_for_date_screen.dart';
import 'package:mentalisman/src/exercises/knights_tour/knights_tour.dart';
import 'package:mentalisman/src/exercises/magic_square/magic_square.dart';
import 'package:mentalisman/src/exercises/mental_math/mental_math.dart';
import 'package:mentalisman/src/results/database.dart';
import 'package:mentalisman/src/results/results.dart';
import 'package:mentalisman/src/settings/locale_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/test_db.dart';

late AppDatabase _db;

/// Opens [slug] (training tab) in the German app with a seeded random source.
Future<SharedPreferences> _open(
  WidgetTester tester,
  String slug, {
  int seed = 1,
}) async {
  tester.view.physicalSize = const Size(900, 1800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({
    'locale': 'de',
    'learnSeen.$slug': true,
  });
  final prefs = await SharedPreferences.getInstance();
  _db = testDatabase();
  addTearDown(_db.close);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        databaseProvider.overrideWithValue(_db),
        randomProvider.overrideWithValue(Random(seed)),
        deviceRegionProvider.overrideWithValue('DE'),
      ],
      child: const MentalismanApp(),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(Key('exercise-$slug')));
  await _settle(tester);
  return prefs;
}

/// Like pumpAndSettle, but tolerates the ticking task timer.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _tap(WidgetTester tester, String key) async {
  await tester.ensureVisible(find.byKey(Key(key)));
  await tester.tap(find.byKey(Key(key)));
  await _settle(tester);
}

Future<ExerciseStats> _stats(String slug) =>
    ResultRepository(_db).watchStats(slug).first;

void main() {
  testWidgets('mental math: wrong, then right', (tester) async {
    await _open(tester, 'mental-math', seed: 11);
    final task = MentalMath.generate(const MentalMathSettings(), Random(11));

    expect(find.text('Noch keine Daten'), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('mmInput')),
      '${task.result + 1}',
    );
    await _tap(tester, 'checkButton');
    expect(find.text('Leider falsch. Versuch es noch einmal.'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('mmInput')), '${task.result}');
    await _tap(tester, 'checkButton');
    expect(find.text('Richtig!'), findsOneWidget);
    expect((await _stats('mental-math')).tasks, 1);
    expect((await _stats('mental-math')).firstTry, 0);
    expect(find.textContaining('0 % (0 von 1)'), findsOneWidget);
  });

  testWidgets('mental math: settings restrict operations', (tester) async {
    final prefs = await _open(tester, 'mental-math');
    await _tap(tester, 'exerciseSettingsButton');
    for (final op in ['add', 'subtract', 'multiply', 'divide']) {
      await _tap(tester, 'mm-op-$op');
    }
    expect(find.text('Mindestens eine Rechenart wählen.'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(find.byKey(const Key('settingsApply')))
          .onPressed,
      isNull,
    );
    await _tap(tester, 'mm-op-power');
    await _tap(tester, 'mm-exp-2');
    await _tap(tester, 'settingsApply');

    final task = tester.widget<Text>(find.byKey(const Key('mmTask'))).data!;
    expect(task, endsWith('³ ='));
    final stored = jsonDecode(prefs.getString('settings.mental-math')!);
    expect(stored['operations'], ['power']);
    expect(stored['exponents'], [3]);
  });

  testWidgets('day for date: wrong weekday, then right', (tester) async {
    await _open(tester, 'day-for-date', seed: 5);
    final date = DayForDate.randomDate(1900, 2099, Random(5));
    final answer = DayForDate.weekday(date);
    final wrong = answer % 7 + 1;

    expect(
      find.text('Welcher Wochentag ist der ${formatLongDate(date, 'de')}?'),
      findsOneWidget,
    );
    await _tap(tester, 'weekday-$wrong');
    await _tap(tester, 'checkButton');
    expect(find.text('Leider falsch. Versuch es noch einmal.'), findsOneWidget);

    await _tap(tester, 'weekday-$answer');
    await _tap(tester, 'checkButton');
    expect(find.text('Richtig!'), findsOneWidget);
    expect((await _stats('day-for-date')).firstTry, 0);
    expect((await _stats('day-for-date')).solved, 1);
  });

  testWidgets('day for date: reveal names the weekday', (tester) async {
    await _open(tester, 'day-for-date', seed: 6);
    final date = DayForDate.randomDate(1900, 2099, Random(6));
    await _tap(tester, 'revealButton');
    expect(
      find.text('Lösung: ${weekdayName(DayForDate.weekday(date), 'de')}'),
      findsOneWidget,
    );
    expect((await _stats('day-for-date')).solved, 0);
  });

  testWidgets('magic square: incomplete, duplicates, solve; no reveal', (
    tester,
  ) async {
    await _open(tester, 'magic-square', seed: 3);
    final r = Random(3);
    final first = MagicSquare.pickSum(4, 34, 100, r)!;
    final second = MagicSquare.pickSum(4, 34, 100, r)!;
    expect(find.text('Zielsumme $first'), findsOneWidget);

    await _tap(tester, 'checkButton');
    expect(find.text('Bitte alle Felder ausfüllen.'), findsOneWidget);
    expect((await _stats('magic-square')).tasks, 0);

    for (var i = 0; i < 16; i++) {
      await tester.enterText(find.byKey(Key('cell-$i')), '7');
    }
    await _tap(tester, 'checkButton');
    expect(
      find.textContaining('Jede Zahl darf nur einmal vorkommen.'),
      findsOneWidget,
    );

    expect(find.byKey(const Key('revealButton')), findsNothing);
    final sol = MagicSquare.solution(4, first);
    for (var i = 0; i < 16; i++) {
      await tester.enterText(find.byKey(Key('cell-$i')), '${sol[i]}');
    }
    await _tap(tester, 'checkButton');
    expect(find.text('Richtig!'), findsOneWidget);
    expect((await _stats('magic-square')).tasks, 1);
    expect((await _stats('magic-square')).firstTry, 0);

    await _tap(tester, 'newButton');
    expect(find.text('Zielsumme $second'), findsOneWidget);
    final own = MagicSquare.solution(4, second);
    for (var i = 0; i < 16; i++) {
      await tester.enterText(find.byKey(Key('cell-$i')), '${own[i]}');
    }
    await _tap(tester, 'checkButton');
    expect(find.text('Richtig!'), findsOneWidget);
    expect((await _stats('magic-square')).firstTry, 1);
    expect((await _stats('magic-square')).tasks, 2);
  });

  testWidgets('magic square: settings reject impossible range', (tester) async {
    final prefs = await _open(tester, 'magic-square');
    await _tap(tester, 'exerciseSettingsButton');
    await _tap(tester, 'ms-size-3');
    await tester.enterText(find.byKey(const Key('ms-from')), '16');
    await tester.enterText(find.byKey(const Key('ms-to')), '17');
    await _settle(tester);
    expect(
      find.text('Im Bereich liegt keine mögliche Zielsumme.'),
      findsOneWidget,
    );
    await tester.enterText(find.byKey(const Key('ms-to')), '18');
    await _settle(tester);
    await _tap(tester, 'settingsApply');
    expect(find.text('Zielsumme 18'), findsOneWidget);
    expect(find.byKey(const Key('cell-8')), findsOneWidget);
    expect(find.byKey(const Key('cell-9')), findsNothing);
    expect(jsonDecode(prefs.getString('settings.magic-square')!), {
      'size': 3,
      'from': 16,
      'to': 18,
    });
  });

  Future<void> tapSquare(WidgetTester tester, int square) async {
    await tester.tap(
      find.byKey(Key('square-${KnightsTour.squareName(square)}')),
    );
    await tester.pump();
  }

  Finder number(int square) =>
      find.byKey(Key('number-${KnightsTour.squareName(square)}'));

  Future<List<String>> variants() async => [
    for (final r in await ResultRepository(_db).results('knights-tour'))
      r.variant,
  ];

  testWidgets('knights tour: errors, undo and full tour with display', (
    tester,
  ) async {
    await _open(tester, 'knights-tour', seed: 4);
    final tour = KnightsTour.solutionFrom(Random(4).nextInt(64));
    expect(find.text('Feld 1 von 64'), findsOneWidget);
    expect(find.byKey(const Key('exerciseSettingsButton')), findsNothing);

    await tapSquare(tester, tour[2]);
    expect(find.textContaining('ist kein Springerzug'), findsOneWidget);
    await tapSquare(tester, tour[1]);
    expect(number(tour[0]), findsOneWidget);
    expect(number(tour[1]), findsOneWidget);
    await tapSquare(tester, tour[0]);
    expect(find.textContaining('hast du schon besucht'), findsOneWidget);
    // Neither counts while visited squares are shown.
    expect(find.text('Fehler: 0'), findsOneWidget);

    await _tap(tester, 'ktUndo');
    expect(find.text('Fehler: 1'), findsOneWidget);
    expect(find.text('Feld 1 von 64'), findsOneWidget);
    expect(number(tour[1]), findsNothing);

    for (final s in tour.skip(1)) {
      await tapSquare(tester, s);
    }
    await _settle(tester);
    expect(find.textContaining('Geschafft!'), findsOneWidget);
    final stats = await _stats('knights-tour');
    expect((stats.tasks, stats.solved, stats.firstTry), (1, 1, 0));
    expect(await variants(), ['visible']);
  });

  testWidgets('knights tour: hidden mode shows only the knight', (
    tester,
  ) async {
    final prefs = await _open(tester, 'knights-tour', seed: 4);
    final tour = KnightsTour.solutionFrom(Random(4).nextInt(64));
    await _tap(tester, 'ktShowVisited');
    expect(jsonDecode(prefs.getString('settings.knights-tour')!), {
      'showVisited': false,
    });
    for (final s in tour.skip(1).take(62)) {
      await tapSquare(tester, s);
    }
    for (final s in tour) {
      expect(number(s), findsNothing);
    }
    expect(find.byKey(const Key('ktKnight')), findsOneWidget);

    await tapSquare(tester, tour.last);
    await _settle(tester);
    // The finished tour is shown for review.
    expect(number(tour.first), findsOneWidget);
    expect((await _stats('knights-tour')).firstTry, 1);
    expect(await variants(), ['hidden']);
  });

  testWidgets('knights tour: hidden mode counts visited squares only', (
    tester,
  ) async {
    await _open(tester, 'knights-tour', seed: 4);
    final tour = KnightsTour.solutionFrom(Random(4).nextInt(64));
    await _tap(tester, 'ktShowVisited');
    await tapSquare(tester, tour[2]);
    expect(find.textContaining('ist kein Springerzug'), findsOneWidget);
    expect(find.text('Fehler: 0'), findsOneWidget);
    await tapSquare(tester, tour[1]);
    await tapSquare(tester, tour[0]);
    expect(find.textContaining('hast du schon besucht'), findsOneWidget);
    expect(find.text('Fehler: 1'), findsOneWidget);
  });

  testWidgets('knights tour: peeking makes it a tour with display', (
    tester,
  ) async {
    await _open(tester, 'knights-tour', seed: 4);
    final tour = KnightsTour.solutionFrom(Random(4).nextInt(64));
    await _tap(tester, 'ktShowVisited');
    await tapSquare(tester, tour[1]);
    await _tap(tester, 'ktShowVisited');
    expect(number(tour[0]), findsOneWidget);
    await _tap(tester, 'ktShowVisited');
    expect(number(tour[0]), findsNothing);
    for (final s in tour.skip(2)) {
      await tapSquare(tester, s);
    }
    await _settle(tester);
    expect(await variants(), ['visible']);
  });

  testWidgets('knights tour: reveal numbers a tour from the start', (
    tester,
  ) async {
    await _open(tester, 'knights-tour', seed: 4);
    final tour = KnightsTour.solutionFrom(Random(4).nextInt(64));
    await _tap(tester, 'revealButton');
    for (final (i, s) in tour.indexed) {
      expect(tester.widget<Text>(number(s)).data, '${i + 1}');
    }
    expect((await _stats('knights-tour')).solved, 0);
    await _tap(tester, 'newButton');
    expect(find.text('Feld 1 von 64'), findsOneWidget);
  });

  testWidgets('stats sheet resets', (tester) async {
    await _open(tester, 'mental-math');
    await _tap(tester, 'revealButton');
    expect((await _stats('mental-math')).tasks, 1);
    await _tap(tester, 'statsButton');
    await _tap(tester, 'statsReset');
    expect((await _stats('mental-math')).tasks, 0);
  });
}
