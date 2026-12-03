import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/locale_controller.dart';

/// Base for per-exercise settings stored as JSON in shared preferences.
abstract class JsonSettingsController<T> extends Notifier<T> {
  String get storageKey;
  T get defaults;
  T fromJson(Map<String, dynamic> json);
  Map<String, Object?> toJson(T value);

  @override
  T build() {
    final raw = ref.watch(sharedPreferencesProvider).getString(storageKey);
    if (raw == null) return defaults;
    try {
      return fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on Object {
      return defaults;
    }
  }

  Future<void> set(T value) async {
    state = value;
    await ref
        .read(sharedPreferencesProvider)
        .setString(storageKey, jsonEncode(toJson(value)));
  }
}
