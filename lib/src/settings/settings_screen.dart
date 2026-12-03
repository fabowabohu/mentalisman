import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';
import '../app/router.dart';
import 'app_info.dart';
import 'locale_controller.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final current = ref.watch(localeProvider)?.languageCode;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        children: [
          ListTile(
            key: const Key('settingsLanguage'),
            leading: const Icon(Icons.language),
            title: Text(l10n.settingsLanguage),
            subtitle: Text(supportedLanguages[current] ?? ''),
            onTap: () => _pickLanguage(context, ref, current),
          ),
          ListTile(
            key: const Key('settingsAbout'),
            leading: const Icon(Icons.info_outline),
            title: Text(l10n.settingsAbout),
            onTap: () => context.push(Routes.about),
          ),
          ListTile(
            key: const Key('settingsCopyright'),
            leading: const Icon(Icons.copyright),
            title: Text(l10n.settingsCopyright),
            subtitle: Text(l10n.copyrightText(AppInfo.copyrightYear)),
            onTap: () => showLicensePage(
              context: context,
              applicationName: l10n.appTitle,
              applicationVersion: AppInfo.version,
              applicationLegalese: l10n.copyrightText(AppInfo.copyrightYear),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickLanguage(
    BuildContext context,
    WidgetRef ref,
    String? current,
  ) async {
    final l10n = AppLocalizations.of(context);
    final code = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(l10n.settingsLanguage),
        children: [
          RadioGroup<String>(
            groupValue: current,
            onChanged: (v) => Navigator.of(context).pop(v),
            child: Column(
              children: [
                for (final MapEntry(key: c, value: name)
                    in supportedLanguages.entries)
                  RadioListTile<String>(
                    key: Key('pick-language-$c'),
                    value: c,
                    title: Text(name),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
    if (code != null && code != current) {
      await ref.read(localeProvider.notifier).setLanguage(code);
    }
  }
}
