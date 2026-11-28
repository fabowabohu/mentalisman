import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import 'app_info.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsAbout)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(l10n.appTitle, style: text.headlineSmall),
          const SizedBox(height: 4),
          Text(l10n.version(AppInfo.version), style: text.bodySmall),
          const SizedBox(height: 16),
          Text(l10n.aboutText),
          const SizedBox(height: 12),
          Text(l10n.aboutCalendarNote),
          const SizedBox(height: 24),
          Text(
            l10n.copyrightText(AppInfo.copyrightYear),
            style: text.bodySmall,
          ),
        ],
      ),
    );
  }
}
