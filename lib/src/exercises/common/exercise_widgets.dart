import 'dart:async';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../modules/training_module.dart';
import '../../results/results.dart';
import 'number_format.dart';
import 'task_session.dart';

/// Source of randomness for task generation; overridden in tests.
final randomProvider = Provider<Random>((ref) => Random());

/// Common state of an exercise screen: current [TaskSession] and results.
mixin ExerciseTaskState<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  TrainingModule get module;

  /// Difficulty variant of the current task, e.g. `4x4`; personal bests are
  /// kept per variant.
  String get variant;

  TaskSession session = TaskSession();

  /// Starts timing a fresh task. Call after the new task is set up.
  void restartSession() => session = TaskSession();

  void recordWrong() => session.wrong();

  void recordCorrect() => _record(session.correct());

  void recordReveal() => _record(session.reveal());

  void _record(TaskOutcome? o) {
    if (o == null) return;
    ref.read(resultRepositoryProvider).record(module.id, o, variant: variant);
  }
}

/// Body of a practice tab: timer, statistics and settings above the task.
class ExerciseScaffold extends StatelessWidget {
  const ExerciseScaffold({
    super.key,
    required this.module,
    required this.variant,
    this.onOpenSettings,
    required this.session,
    required this.body,
  });

  final TrainingModule module;
  final String variant;

  /// Null hides the button (settings are part of the exercise itself).
  final VoidCallback? onOpenSettings;
  final TaskSession session;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 4, 0),
          child: Row(
            children: [
              TaskTimer(session: session),
              const SizedBox(width: 12),
              Expanded(child: StatsLine(module: module)),
              IconButton(
                key: const Key('statsButton'),
                icon: const Icon(Icons.bar_chart),
                tooltip: l10n.statsTitle,
                onPressed: () => showStatsSheet(context, module, variant),
              ),
              if (onOpenSettings != null)
                IconButton(
                  key: const Key('exerciseSettingsButton'),
                  icon: const Icon(Icons.tune),
                  tooltip: l10n.exerciseSettings,
                  onPressed: onOpenSettings,
                ),
            ],
          ),
        ),
        Expanded(child: body),
      ],
    );
  }
}

/// Live elapsed time of the current task; freezes when it is finished.
class TaskTimer extends StatefulWidget {
  const TaskTimer({super.key, required this.session});

  final TaskSession session;

  @override
  State<TaskTimer> createState() => _TaskTimerState();
}

class _TaskTimerState extends State<TaskTimer> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      if (!widget.session.isFinished) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    final style = Theme.of(context).textTheme.titleMedium
        ?.copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.timer_outlined, size: 20),
        const SizedBox(width: 4),
        Text(
          formatSeconds(widget.session.elapsed, lang),
          key: const Key('taskTimer'),
          style: style,
        ),
      ],
    );
  }
}

String _percent(double rate) => (rate * 100).round().toString();

/// One-line summary of the exercise statistics.
class StatsLine extends ConsumerWidget {
  const StatsLine({super.key, required this.module});

  final TrainingModule module;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final s = ref.watch(statsProvider(module)).value ?? const ExerciseStats();
    final style = Theme.of(context).textTheme.bodySmall;
    final text = s.tasks == 0
        ? l10n.statsNone
        : l10n.statsSummary(
            l10n.statsRate(_percent(s.firstTryRate!), s.firstTry, s.tasks),
            s.averageTime == null ? '–' : formatSeconds(s.averageTime!, lang),
          );
    return Text(
      text,
      key: const Key('statsLine'),
      style: style,
      textAlign: TextAlign.end,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}

Future<void> showStatsSheet(
  BuildContext context,
  TrainingModule module,
  String variant,
) => showModalBottomSheet<void>(
  context: context,
  showDragHandle: true,
  builder: (context) => Consumer(
    builder: (context, ref, _) {
      final l10n = AppLocalizations.of(context);
      final lang = Localizations.localeOf(context).languageCode;
      final s = ref.watch(statsProvider(module)).value ?? const ExerciseStats();
      final best = ref.watch(bestTimeProvider((module, variant))).value;
      final value = Theme.of(context).textTheme.titleMedium;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '${l10n.statsTitle} · ${module.title(l10n)}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              ListTile(
                title: Text(l10n.statsTasks),
                trailing: Text('${s.tasks}', style: value),
              ),
              ListTile(
                title: Text(l10n.statsFirstTry),
                trailing: Text(
                  s.tasks == 0
                      ? '–'
                      : l10n.statsRate(
                          _percent(s.firstTryRate!),
                          s.firstTry,
                          s.tasks,
                        ),
                ),
              ),
              ListTile(
                title: Text(l10n.statsAvgTime),
                trailing: Text(
                  s.averageTime == null
                      ? '–'
                      : formatSeconds(s.averageTime!, lang),
                ),
              ),
              ListTile(
                title: Text(l10n.statsBestTime),
                subtitle: Text(l10n.statsBestTimeHint),
                trailing: Text(
                  best == null ? '–' : formatSeconds(best, lang),
                  key: const Key('statsBest'),
                ),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                key: const Key('statsReset'),
                icon: const Icon(Icons.restart_alt),
                label: Text(l10n.statsReset),
                onPressed: s.tasks == 0
                    ? null
                    : () => ref.read(resultRepositoryProvider).reset(module.id),
              ),
            ],
          ),
        ),
      );
    },
  ),
);

enum FeedbackKind { info, correct, wrong }

/// Feedback text below a task.
class FeedbackText extends StatelessWidget {
  const FeedbackText({super.key, required this.text, required this.kind});

  final String? text;
  final FeedbackKind kind;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = switch (kind) {
      FeedbackKind.correct => Colors.green.shade700,
      FeedbackKind.wrong => scheme.error,
      FeedbackKind.info => scheme.onSurfaceVariant,
    };
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 150),
      child: Text(
        text ?? '',
        key: ValueKey(text),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(color: color, fontWeight: FontWeight.w600),
      ),
    );
  }
}

/// "Check" (optional), "Show solution" (optional), "New" row shared by all exercises.
class TaskActions extends StatelessWidget {
  const TaskActions({
    super.key,
    required this.finished,
    this.onCheck,
    this.onReveal,
    required this.onNew,
  });

  final bool finished;

  /// Null hides the button (exercises that check every step).
  final VoidCallback? onCheck;

  /// Null hides the button (magic square: many valid solutions).
  final VoidCallback? onReveal;
  final VoidCallback onNew;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 12,
      runSpacing: 8,
      children: [
        if (onCheck != null)
          FilledButton(
            key: const Key('checkButton'),
            onPressed: finished ? null : onCheck,
            child: Text(l10n.check),
          ),
        if (onReveal != null)
          OutlinedButton(
            key: const Key('revealButton'),
            onPressed: finished ? null : onReveal,
            child: Text(l10n.showSolution),
          ),
        FilledButton.tonal(
          key: const Key('newButton'),
          onPressed: onNew,
          child: Text(l10n.newTask),
        ),
      ],
    );
  }
}

/// Integer text field used in settings dialogs.
class IntField extends StatelessWidget {
  const IntField({
    super.key,
    required this.controller,
    required this.label,
    this.onChanged,
  });

  final TextEditingController controller;
  final String label;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    keyboardType: TextInputType.number,
    inputFormatters: [
      FilteringTextInputFormatter.digitsOnly,
      LengthLimitingTextInputFormatter(5),
    ],
    decoration: InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      isDense: true,
    ),
    onChanged: onChanged,
  );
}
