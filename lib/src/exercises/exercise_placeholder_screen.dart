import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import 'exercise.dart';

/// Temporary screen until the individual exercises are implemented.
class ExercisePlaceholderScreen extends StatelessWidget {
  const ExercisePlaceholderScreen({super.key, required this.exercise});

  final Exercise exercise;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(exercise.title(l10n))),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(exercise.icon, size: 64),
              const SizedBox(height: 16),
              Text(l10n.comingSoon, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
