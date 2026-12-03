import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Languages offered by the app, with their name in their own language.
const supportedLanguages = <String, String>{
  'de': 'Deutsch',
  'en': 'English',
  'fr': 'Français',
  'es': 'Español',
};

/// Must be overridden in [ProviderScope] with a loaded instance.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPreferencesProvider not overridden'),
);

/// The user's chosen locale, or `null` until a language was picked
/// on first start.
final localeProvider = NotifierProvider<LocaleController, Locale?>(
  LocaleController.new,
);

class LocaleController extends Notifier<Locale?> {
  static const _key = 'locale';

  @override
  Locale? build() {
    final code = ref.watch(sharedPreferencesProvider).getString(_key);
    return supportedLanguages.containsKey(code) ? Locale(code!) : null;
  }

  Future<void> setLanguage(String code) async {
    assert(supportedLanguages.containsKey(code));
    state = Locale(code);
    await ref.read(sharedPreferencesProvider).setString(_key, code);
  }
}
