import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../settings/locale_controller.dart';
import 'learn_view.dart';
import 'training_module.dart';

/// A module with its two parts as tabs: "Learn" and "Train".
///
/// The first visit opens "Learn", later visits go straight to "Train".
class ModuleScreen extends ConsumerStatefulWidget {
  const ModuleScreen({super.key, required this.module});

  final TrainingModule module;

  static String seenKey(TrainingModule m) => 'learnSeen.${m.id}';

  @override
  ConsumerState<ModuleScreen> createState() => _ModuleScreenState();
}

class _ModuleScreenState extends ConsumerState<ModuleScreen> {
  late final int _initialTab;

  @override
  void initState() {
    super.initState();
    final prefs = ref.read(sharedPreferencesProvider);
    final key = ModuleScreen.seenKey(widget.module);
    _initialTab = prefs.getBool(key) ?? false ? 1 : 0;
    if (_initialTab == 0) prefs.setBool(key, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final module = widget.module;
    return DefaultTabController(
      length: 2,
      initialIndex: _initialTab,
      child: Scaffold(
        appBar: AppBar(
          title: Text(module.title(l10n)),
          bottom: TabBar(
            tabs: [
              Tab(
                key: const Key('tabLearn'),
                icon: const Icon(Icons.menu_book_outlined),
                text: l10n.tabLearn,
              ),
              Tab(
                key: const Key('tabTrain'),
                icon: const Icon(Icons.fitness_center),
                text: l10n.tabTrain,
              ),
            ],
          ),
        ),
        body: SafeArea(
          child: TabBarView(
            // Swiping would get in the way of the exercises' own gestures.
            physics: const NeverScrollableScrollPhysics(),
            children: [
              LearnView(module: module),
              _KeepAlive(child: Builder(builder: module.trainer!)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Keeps the running task when the user peeks at the explanation.
class _KeepAlive extends StatefulWidget {
  const _KeepAlive({required this.child});

  final Widget child;

  @override
  State<_KeepAlive> createState() => _KeepAliveState();
}

class _KeepAliveState extends State<_KeepAlive>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
