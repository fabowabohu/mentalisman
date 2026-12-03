import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../home/home_screen.dart';
import '../modules/module_registry.dart';
import '../modules/module_screen.dart';
import '../modules/training_module.dart';
import '../onboarding/language_screen.dart';
import '../settings/about_screen.dart';
import '../settings/locale_controller.dart';
import '../settings/settings_screen.dart';

abstract final class Routes {
  static const home = '/';
  static const language = '/language';
  static const settings = '/settings';
  static const about = '/settings/about';
  static String module(TrainingModule m) => '/module/${m.id}';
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
        path: '/module/:id',
        redirect: (context, state) =>
            moduleById(state.pathParameters['id'])?.available ?? false
            ? null
            : Routes.home,
        builder: (context, state) =>
            ModuleScreen(module: moduleById(state.pathParameters['id'])!),
      ),
      // Links of version 0.1.
      GoRoute(
        path: '/exercise/:id',
        redirect: (context, state) => '/module/${state.pathParameters['id']}',
      ),
    ],
  );
});
