import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

/// Groups shown as sections on the home screen.
enum ModuleCategory {
  calculation,
  memory;

  String title(AppLocalizations l10n) => switch (this) {
    calculation => l10n.categoryCalculation,
    memory => l10n.categoryMemory,
  };
}

/// One training area: explanation ("learn") plus practice ("train").
///
/// Adding a module = a folder under `lib/src/exercises/<id>/`, an entry in
/// [moduleRegistry] and the texts `assets/learn/<id>/<lang>.md`. Router,
/// home screen and result storage only work with this interface.
class TrainingModule {
  const TrainingModule({
    required this.id,
    required this.category,
    required this.icon,
    required this.titleOf,
    required this.descriptionOf,
    this.trainer,
  });

  /// Stable slug; used in routes, storage keys and asset paths.
  final String id;
  final ModuleCategory category;
  final IconData icon;
  final String Function(AppLocalizations) titleOf;
  final String Function(AppLocalizations) descriptionOf;

  /// Builds the practice part; null while the module is "coming soon".
  final WidgetBuilder? trainer;

  bool get available => trainer != null;

  String title(AppLocalizations l10n) => titleOf(l10n);
  String description(AppLocalizations l10n) => descriptionOf(l10n);

  /// Markdown explanation for [languageCode].
  String learnAsset(String languageCode) => 'assets/learn/$id/$languageCode.md';

  @override
  bool operator ==(Object other) => other is TrainingModule && other.id == id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'TrainingModule($id)';
}
