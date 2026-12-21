import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mentalisman/src/modules/module_registry.dart';
import 'package:mentalisman/src/modules/training_module.dart';
import 'package:mentalisman/src/settings/locale_controller.dart';

void main() {
  test('registry holds the seven modules of the Lastenheft', () {
    expect(moduleRegistry, hasLength(7));
    expect(moduleRegistry.map((m) => m.id).toSet(), hasLength(7));
    expect(moduleRegistry.where((m) => m.available).map((m) => m.id), [
      ModuleIds.magicSquare,
      ModuleIds.dayForDate,
      ModuleIds.mentalMath,
      ModuleIds.knightsTour,
    ]);
    expect(
      moduleRegistry.where((m) => m.category == ModuleCategory.memory),
      hasLength(4),
    );
    expect(moduleById('knights-tour'), Modules.knightsTour);
    expect(moduleById('nope'), isNull);
  });

  test('every available module has an explanation in every language', () {
    for (final m in moduleRegistry.where((m) => m.available)) {
      for (final lang in supportedLanguages.keys) {
        final f = File(m.learnAsset(lang));
        expect(f.existsSync(), isTrue, reason: f.path);
        expect(f.readAsStringSync(), startsWith('# '), reason: f.path);
      }
    }
  });

  test('explanation assets are declared in pubspec.yaml', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    for (final m in moduleRegistry.where((m) => m.available)) {
      expect(pubspec, contains('- assets/learn/${m.id}/'));
    }
  });
}
