import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

enum Exercise {
  magicSquare('magic-square', Icons.grid_on),
  dayForDate('day-for-date', Icons.calendar_month),
  mentalMath('mental-math', Icons.bolt);

  const Exercise(this.slug, this.icon);

  final String slug;
  final IconData icon;

  static Exercise? fromSlug(String? slug) {
    for (final e in values) {
      if (e.slug == slug) return e;
    }
    return null;
  }

  String title(AppLocalizations l10n) => switch (this) {
        magicSquare => l10n.exerciseMagicSquare,
        dayForDate => l10n.exerciseDayForDate,
        mentalMath => l10n.exerciseMentalMath,
      };

  String description(AppLocalizations l10n) => switch (this) {
        magicSquare => l10n.exerciseMagicSquareDescription,
        dayForDate => l10n.exerciseDayForDateDescription,
        mentalMath => l10n.exerciseMentalMathDescription,
      };
}
