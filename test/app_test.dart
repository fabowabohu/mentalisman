import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mentalisman/src/app/app.dart';
import 'package:mentalisman/src/results/results.dart';
import 'package:mentalisman/src/settings/locale_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/test_db.dart';

Future<SharedPreferences> _pumpApp(
  WidgetTester tester, {
  Map<String, Object> prefs = const {},
}) async {
  tester.view.physicalSize = const Size(900, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues(prefs);
  final instance = await SharedPreferences.getInstance();
  final db = testDatabase();
  addTearDown(db.close);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(instance),
        databaseProvider.overrideWithValue(db),
      ],
      child: const MentalismanApp(),
    ),
  );
  await tester.pumpAndSettle();
  return instance;
}

void main() {
  testWidgets('first start shows language picker with all four languages', (
    tester,
  ) async {
    await _pumpApp(tester);
    for (final code in supportedLanguages.keys) {
      expect(find.byKey(Key('language-$code')), findsOneWidget);
    }
  });

  testWidgets('picking a language stores it and opens home', (tester) async {
    final prefs = await _pumpApp(tester);
    await tester.tap(find.byKey(const Key('language-de')));
    await tester.pumpAndSettle();

    expect(prefs.getString('locale'), 'de');
    expect(find.text('Was möchtest du üben?'), findsOneWidget);
    expect(find.text('Magisches Quadrat'), findsOneWidget);
    expect(find.text('Kalenderrechnen'), findsOneWidget);
    expect(find.text('Blitzrechnen'), findsOneWidget);
    expect(find.text('Mentales Rechnen'), findsOneWidget);
    expect(find.text('Gedächtnis'), findsOneWidget);
  });

  testWidgets('home lists all six modules, two of them coming soon', (
    tester,
  ) async {
    await _pumpApp(tester, prefs: {'locale': 'de'});
    for (final id in ['giant-memory', 'sequences']) {
      expect(find.byKey(Key('coming-soon-$id')), findsOneWidget);
    }
    expect(find.text('Demnächst'), findsNWidgets(2));
    expect(find.byKey(const Key('coming-soon-magic-square')), findsNothing);

    // Available modules come before the planned ones.
    expect(
      tester.getTopLeft(find.byKey(const Key('exercise-knights-tour'))).dy,
      lessThan(
        tester.getTopLeft(find.byKey(const Key('exercise-giant-memory'))).dy,
      ),
    );

    // Tapping a planned module does nothing.
    await tester.tap(find.byKey(const Key('exercise-sequences')));
    await tester.pumpAndSettle();
    expect(find.text('Was möchtest du üben?'), findsOneWidget);
  });

  testWidgets('stored language skips picker', (tester) async {
    await _pumpApp(tester, prefs: {'locale': 'fr'});
    expect(find.byKey(const Key('language-de')), findsNothing);
    expect(find.text('Calcul éclair'), findsOneWidget);
  });

  Future<void> pumpFor(WidgetTester tester, int ms) async {
    // The task timer ticks, so pumpAndSettle would never settle.
    for (var i = 0; i < ms ~/ 100; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  /// Asset loading is real I/O, so give it real time.
  Future<void> waitForLearnText(WidgetTester tester) async {
    for (var i = 0; i < 50; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
      if (find
          .byKey(const Key('learnView'), skipOffstage: false)
          .evaluate()
          .isNotEmpty) {
        return;
      }
    }
  }

  testWidgets('first visit shows the explanation, later visits train', (
    tester,
  ) async {
    final prefs = await _pumpApp(tester, prefs: {'locale': 'en'});
    await tester.tap(find.byKey(const Key('exercise-mental-math')));
    await pumpFor(tester, 800);
    await waitForLearnText(tester);
    expect(find.text('Lightning Calculation'), findsWidgets);
    expect(find.byKey(const Key('learnView')), findsOneWidget);
    expect(find.textContaining('Cube root', findRichText: true), findsWidgets);
    expect(prefs.getBool('learnSeen.mental-math'), isTrue);

    await tester.scrollUntilVisible(
      find.byKey(const Key('startTraining')),
      600,
      scrollable: find
          .descendant(
            of: find.byKey(const Key('learnView')),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.tap(find.byKey(const Key('startTraining')));
    await pumpFor(tester, 800);
    expect(find.byKey(const Key('mmTask')), findsOneWidget);
    expect(find.byKey(const Key('taskTimer')), findsOneWidget);
  });

  testWidgets('known module opens on the training tab', (tester) async {
    await _pumpApp(
      tester,
      prefs: {'locale': 'en', 'learnSeen.mental-math': true},
    );
    await tester.tap(find.byKey(const Key('exercise-mental-math')));
    await pumpFor(tester, 800);
    expect(find.byKey(const Key('mmTask')), findsOneWidget);

    await tester.tap(find.byKey(const Key('tabLearn')));
    await pumpFor(tester, 800);
    await waitForLearnText(tester);
    // The kept-alive pages confuse the onstage check; compare positions.
    final learn = find.byKey(const Key('learnView'), skipOffstage: false);
    expect(tester.getTopLeft(learn).dx, 0);
  });

  testWidgets('settings: change language, about, copyright', (tester) async {
    final prefs = await _pumpApp(tester, prefs: {'locale': 'en'});
    await tester.tap(find.byKey(const Key('settingsButton')));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);
    expect(
      find.text("© 2026 Let's Get Mental. All rights reserved."),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const Key('settingsLanguage')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('pick-language-es')));
    await tester.pumpAndSettle();
    expect(prefs.getString('locale'), 'es');
    expect(find.text('Ajustes'), findsOneWidget);

    await tester.tap(find.byKey(const Key('settingsAbout')));
    await tester.pumpAndSettle();
    expect(find.text('Acerca de'), findsOneWidget);
    expect(find.text('Versión 0.1.0'), findsOneWidget);
  });
}
