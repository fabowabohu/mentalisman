import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'src/app/app.dart';
import 'src/modules/module_registry.dart';
import 'src/results/database.dart';
import 'src/results/results.dart';
import 'src/settings/locale_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final db = AppDatabase(
    driftDatabase(
      name: 'lets_get_mental',
      // Web (PWA): Dateien liefert tool/fetch_web_assets.sh nach web/.
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
    ),
  );
  await ResultRepository(db)
      .migrateLegacyStats(prefs, moduleRegistry.map((m) => m.id));
  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        databaseProvider.overrideWithValue(db),
      ],
      child: const MentalismanApp(),
    ),
  );
}
