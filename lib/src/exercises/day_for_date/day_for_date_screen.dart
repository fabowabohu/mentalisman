import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../common/exercise_widgets.dart';
import '../common/json_settings.dart';
import '../../modules/module_registry.dart';
import '../../modules/training_module.dart';
import 'calendar_names.dart';
import 'day_for_date.dart';

final dayForDateSettingsProvider =
    NotifierProvider<DayForDateSettingsController, DayForDateSettings>(
      DayForDateSettingsController.new,
    );

class DayForDateSettingsController
    extends JsonSettingsController<DayForDateSettings> {
  @override
  String get storageKey => 'settings.day-for-date';
  @override
  DayForDateSettings get defaults => const DayForDateSettings();
  @override
  DayForDateSettings fromJson(Map<String, dynamic> json) =>
      DayForDateSettings.fromJson(json);
  @override
  Map<String, Object?> toJson(DayForDateSettings value) => value.toJson();
}

/// Region of the device (not the app language), for the English date order.
final deviceRegionProvider = Provider<String?>(
  (ref) => WidgetsBinding.instance.platformDispatcher.locale.countryCode,
);

class DayForDateScreen extends ConsumerStatefulWidget {
  const DayForDateScreen({super.key});

  @override
  ConsumerState<DayForDateScreen> createState() => _DayForDateScreenState();
}

class _DayForDateScreenState extends ConsumerState<DayForDateScreen>
    with ExerciseTaskState {
  @override
  TrainingModule get module => Modules.dayForDate;

  @override
  String get variant => _variant;

  late CalendarDate _date;
  String _variant = '';
  int? _selected;
  final Set<int> _wrong = {};
  String? _message;
  FeedbackKind _kind = FeedbackKind.info;

  int get _answer => DayForDate.weekday(_date);

  @override
  void initState() {
    super.initState();
    _newTask();
  }

  void _newTask() {
    final (from, to) = ref
        .read(dayForDateSettingsProvider)
        .years(DateTime.now());
    _date = DayForDate.randomDate(from, to, ref.read(randomProvider));
    _variant = '$from-$to';
    _selected = null;
    _wrong.clear();
    _message = null;
    restartSession();
  }

  void _onCheck() {
    final l10n = AppLocalizations.of(context);
    final sel = _selected;
    if (sel == null) return;
    setState(() {
      if (sel == _answer) {
        recordCorrect();
        _message = l10n.correct;
        _kind = FeedbackKind.correct;
      } else {
        recordWrong();
        _wrong.add(sel);
        _message = l10n.wrongTryAgain;
        _kind = FeedbackKind.wrong;
      }
    });
  }

  void _onReveal() {
    final l10n = AppLocalizations.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    setState(() {
      recordReveal();
      _selected = _answer;
      _message = l10n.solutionIs(weekdayName(_answer, lang));
      _kind = FeedbackKind.info;
    });
  }

  Future<void> _openSettings() async {
    final result = await showDialog<DayForDateSettings>(
      context: context,
      builder: (_) => _DayForDateSettingsDialog(
        initial: ref.read(dayForDateSettingsProvider),
      ),
    );
    if (result == null || !mounted) return;
    await ref.read(dayForDateSettingsProvider.notifier).set(result);
    setState(_newTask);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final region = ref.watch(deviceRegionProvider);
    final scheme = Theme.of(context).colorScheme;
    final finished = session.isFinished;

    return ExerciseScaffold(
      module: module,
      variant: variant,
      session: session,
      onOpenSettings: _openSettings,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            l10n.dfdQuestion(formatLongDate(_date, lang, region: region)),
            key: const Key('dfdQuestion'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          RadioGroup<int>(
            groupValue: _selected,
            onChanged: (v) {
              if (finished || v == null) return;
              setState(() {
                _selected = v;
                if (_kind == FeedbackKind.wrong) _message = null;
              });
            },
            child: Column(
              children: [
                for (var wd = 1; wd <= 7; wd++)
                  RadioListTile<int>(
                    key: Key('weekday-$wd'),
                    value: wd,
                    enabled: !finished && !_wrong.contains(wd),
                    title: Text(
                      weekdayName(wd, lang),
                      style: TextStyle(
                        color: _wrong.contains(wd)
                            ? scheme.error
                            : finished && wd == _answer
                            ? Colors.green.shade700
                            : null,
                        decoration: _wrong.contains(wd)
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          FeedbackText(text: _message, kind: _kind),
          const SizedBox(height: 16),
          TaskActions(
            finished: finished,
            onCheck: _onCheck,
            onReveal: _onReveal,
            onNew: () => setState(_newTask),
          ),
        ],
      ),
    );
  }
}

class _DayForDateSettingsDialog extends StatefulWidget {
  const _DayForDateSettingsDialog({required this.initial});

  final DayForDateSettings initial;

  @override
  State<_DayForDateSettingsDialog> createState() =>
      _DayForDateSettingsDialogState();
}

class _DayForDateSettingsDialogState extends State<_DayForDateSettingsDialog> {
  late YearRangePreset _preset = widget.initial.preset;
  late final _from = TextEditingController(
    text: '${widget.initial.customFrom}',
  );
  late final _to = TextEditingController(text: '${widget.initial.customTo}');

  @override
  void dispose() {
    _from.dispose();
    _to.dispose();
    super.dispose();
  }

  DayForDateSettings? get _result {
    final from = int.tryParse(_from.text);
    final to = int.tryParse(_to.text);
    final customOk =
        from != null && to != null && DayForDateSettings.isValidRange(from, to);
    if (_preset == YearRangePreset.custom && !customOk) return null;
    return DayForDateSettings(
      preset: _preset,
      customFrom: customOk ? from : widget.initial.customFrom,
      customTo: customOk ? to : widget.initial.customTo,
    );
  }

  String _label(AppLocalizations l10n, YearRangePreset p) => switch (p) {
    YearRangePreset.currentYear => l10n.dfdCurrentYear,
    YearRangePreset.custom => l10n.dfdCustom,
    _ => '${p.from}–${p.to}',
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final result = _result;
    return AlertDialog(
      title: Text(l10n.exerciseSettings),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.dfdRange, style: Theme.of(context).textTheme.labelLarge),
            RadioGroup<YearRangePreset>(
              groupValue: _preset,
              onChanged: (v) => setState(() => _preset = v!),
              child: Column(
                children: [
                  for (final p in YearRangePreset.values)
                    RadioListTile<YearRangePreset>(
                      key: Key('dfd-preset-${p.name}'),
                      value: p,
                      contentPadding: EdgeInsets.zero,
                      title: Text(_label(l10n, p)),
                    ),
                ],
              ),
            ),
            if (_preset == YearRangePreset.custom) ...[
              Row(
                children: [
                  Expanded(
                    child: IntField(
                      key: const Key('dfd-from'),
                      controller: _from,
                      label: l10n.dfdFromYear,
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: IntField(
                      key: const Key('dfd-to'),
                      controller: _to,
                      label: l10n.dfdToYear,
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                ],
              ),
              if (result == null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    l10n.dfdInvalidRange(
                      DayForDate.minYear,
                      DayForDate.maxYear,
                    ),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          key: const Key('settingsApply'),
          onPressed: result == null
              ? null
              : () => Navigator.of(context).pop(result),
          child: Text(l10n.apply),
        ),
      ],
    );
  }
}
