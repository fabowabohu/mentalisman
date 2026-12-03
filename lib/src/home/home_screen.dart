import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';
import '../app/router.dart';
import '../modules/module_registry.dart';
import '../modules/training_module.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          IconButton(
            key: const Key('settingsButton'),
            icon: const Icon(Icons.settings),
            tooltip: l10n.settingsTitle,
            onPressed: () => context.push(Routes.settings),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(l10n.homeTitle, style: Theme.of(context).textTheme.titleLarge),
            for (final category in ModuleCategory.values) ...[
              const SizedBox(height: 16),
              Text(
                category.title(l10n),
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              for (final m in moduleRegistry)
                if (m.category == category) ...[
                  _ModuleTile(module: m),
                  const SizedBox(height: 12),
                ],
            ],
          ],
        ),
      ),
    );
  }
}

class _ModuleTile extends StatelessWidget {
  const _ModuleTile({required this.module});

  final TrainingModule module;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final available = module.available;
    final tile = Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: Key('exercise-${module.id}'),
        onTap: available ? () => context.push(Routes.module(module)) : null,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: available
                    ? scheme.primaryContainer
                    : scheme.surfaceContainerHighest,
                foregroundColor: available
                    ? scheme.onPrimaryContainer
                    : scheme.onSurfaceVariant,
                child: Icon(module.icon, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      module.title(l10n),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(module.description(l10n)),
                  ],
                ),
              ),
              if (available)
                const Icon(Icons.chevron_right)
              else
                Chip(
                  key: Key('coming-soon-${module.id}'),
                  label: Text(l10n.comingSoon),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        ),
      ),
    );
    // Planned modules are shown greyed out.
    return available ? tile : Opacity(opacity: 0.55, child: tile);
  }
}
