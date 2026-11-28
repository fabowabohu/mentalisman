import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mentalisman/src/app/app.dart';
import 'package:mentalisman/src/settings/locale_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<SharedPreferences> _pumpApp(
  WidgetTester tester, {
  Map<String, Object> prefs = const {},
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final instance = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(instance)],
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
    expect(find.text('A Day for Any Date'), findsOneWidget);
    expect(find.text('Blitzrechnen'), findsOneWidget);
  });

  testWidgets('stored language skips picker', (tester) async {
    await _pumpApp(tester, prefs: {'locale': 'fr'});
    expect(find.byKey(const Key('language-de')), findsNothing);
    expect(find.text('Calcul éclair'), findsOneWidget);
  });

  testWidgets('exercise tile opens its screen', (tester) async {
    await _pumpApp(tester, prefs: {'locale': 'en'});
    await tester.tap(find.byKey(const Key('exercise-mental-math')));
    // The task timer ticks, so pumpAndSettle would never settle.
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Lightning Calculation'), findsOneWidget);
    expect(find.byKey(const Key('mmTask')), findsOneWidget);
    expect(find.byKey(const Key('taskTimer')), findsOneWidget);
  });

  testWidgets('settings: change language, about, copyright', (tester) async {
    final prefs = await _pumpApp(tester, prefs: {'locale': 'en'});
    await tester.tap(find.byKey(const Key('settingsButton')));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);
    expect(
      find.text('© 2026 How to become mental. All rights reserved.'),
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
