import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../exercises/exercise.dart';
import '../exercises/day_for_date/day_for_date_screen.dart';
import '../exercises/magic_square/magic_square_screen.dart';
import '../exercises/mental_math/mental_math_screen.dart';
import '../home/home_screen.dart';
import '../onboarding/language_screen.dart';
import '../settings/about_screen.dart';
import '../settings/locale_controller.dart';
import '../settings/settings_screen.dart';

abstract final class Routes {
  static const home = '/';
  static const language = '/language';
  static const settings = '/settings';
  static const about = '/settings/about';
  static String exercise(Exercise e) => '/exercise/${e.slug}';
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: Routes.home,
    redirect: (context, state) {
      // First start: force language selection until a language is stored.
      final hasLanguage = ref.read(localeProvider) != null;
      if (!hasLanguage && state.matchedLocation != Routes.language) {
        return Routes.language;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: Routes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: Routes.language,
        builder: (context, state) => const LanguageScreen(),
      ),
      GoRoute(
        path: Routes.settings,
        builder: (context, state) => const SettingsScreen(),
        routes: [
          GoRoute(
            path: 'about',
            builder: (context, state) => const AboutScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/exercise/:slug',
        redirect: (context, state) =>
            Exercise.fromSlug(state.pathParameters['slug']) == null
            ? Routes.home
            : null,
        builder: (context, state) =>
            switch (Exercise.fromSlug(state.pathParameters['slug'])!) {
              Exercise.magicSquare => const MagicSquareScreen(),
              Exercise.dayForDate => const DayForDateScreen(),
              Exercise.mentalMath => const MentalMathScreen(),
            },
      ),
    ],
  );
});
