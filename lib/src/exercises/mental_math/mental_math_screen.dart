import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../common/exercise_widgets.dart';
import '../common/json_settings.dart';
import '../common/number_format.dart';
import '../../modules/module_registry.dart';
import '../../modules/training_module.dart';
import 'mental_math.dart';

final mentalMathSettingsProvider =
    NotifierProvider<MentalMathSettingsController, MentalMathSettings>(
      MentalMathSettingsController.new,
    );

class MentalMathSettingsController
    extends JsonSettingsController<MentalMathSettings> {
  @override
  String get storageKey => 'settings.mental-math';
  @override
  MentalMathSettings get defaults => const MentalMathSettings();
  @override
  MentalMathSettings fromJson(Map<String, dynamic> json) =>
      MentalMathSettings.fromJson(json);
  @override
  Map<String, Object?> toJson(MentalMathSettings value) => value.toJson();
}

/// "47 + 86", "4042 : 47", "47³", "³√493039".
String formatTask(MathTask t, String lang) {
  String f(int n) => formatNumber(n, lang);
  const sup = {2: '²', 3: '³', 4: '⁴', 5: '⁵'};
  return switch (t.operation) {
    MathOperation.add => '${f(t.a)} + ${f(t.b)}',
    MathOperation.subtract => '${f(t.a)} − ${f(t.b)}',
    MathOperation.multiply => '${f(t.a)} × ${f(t.b)}',
    MathOperation.divide => '${f(t.a)} : ${f(t.b)}',
    MathOperation.power => '${f(t.a)}${sup[t.b]}',
    MathOperation.root => '${t.b == 2 ? '' : sup[t.b]}√${f(t.a)}',
  };
}

class MentalMathScreen extends ConsumerStatefulWidget {
  const MentalMathScreen({super.key});

  @override
  ConsumerState<MentalMathScreen> createState() => _MentalMathScreenState();
}

class _MentalMathScreenState extends ConsumerState<MentalMathScreen>
    with ExerciseTaskState {
  @override
  TrainingModule get module => Modules.mentalMath;

  @override
  String get variant => _variant;

  late MathTask _task;
  String _variant = '';
  final _input = TextEditingController();
  final _focus = FocusNode();
  String? _message;
  FeedbackKind _kind = FeedbackKind.info;

  @override
  void initState() {
    super.initState();
    _newTask();
  }

  @override
  void dispose() {
    _input.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _newTask() {
    final settings = ref.read(mentalMathSettingsProvider);
    _task = MentalMath.generate(settings, ref.read(randomProvider));
    // e.g. "multiply-3", "root3-2": operation (+ degree) and digit count.
    final op = _task.operation;
    final degree = op == MathOperation.power || op == MathOperation.root
        ? '${_task.b}'
        : '';
    _variant = '${op.name}$degree-${settings.digits}';
    _input.clear();
    _message = null;
    restartSession();
    _focus.requestFocus();
  }

  void _onCheck() {
    final l10n = AppLocalizations.of(context);
    final value = int.tryParse(_input.text);
    if (value == null) return;
    setState(() {
      if (value == _task.result) {
        recordCorrect();
        _message = l10n.correct;
        _kind = FeedbackKind.correct;
      } else {
        recordWrong();
        _message = l10n.wrongTryAgain;
        _kind = FeedbackKind.wrong;
        _input.selection = TextSelection(
          baseOffset: 0,
          extentOffset: _input.text.length,
        );
        _focus.requestFocus();
      }
    });
  }

  void _onReveal() {
    final l10n = AppLocalizations.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    setState(() {
      recordReveal();
      _message = l10n.solutionIs(formatNumber(_task.result, lang));
      _kind = FeedbackKind.info;
    });
  }

  Future<void> _openSettings() async {
    final result = await showDialog<MentalMathSettings>(
      context: context,
      builder: (_) => _MentalMathSettingsDialog(
        initial: ref.read(mentalMathSettingsProvider),
      ),
    );
    if (result == null || !mounted) return;
    await ref.read(mentalMathSettingsProvider.notifier).set(result);
    setState(_newTask);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final finished = session.isFinished;
    final text = Theme.of(context).textTheme;

    return ExerciseScaffold(
      module: module,
      variant: variant,
      session: session,
      onOpenSettings: _openSettings,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 16),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '${formatTask(_task, lang)} =',
              key: const Key('mmTask'),
              style: text.displaySmall,
            ),
          ),
          const SizedBox(height: 24),
          TextField(
            key: const Key('mmInput'),
            controller: _input,
            focusNode: _focus,
            autofocus: true,
            readOnly: finished,
            textAlign: TextAlign.center,
            style: text.headlineMedium,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(13),
            ],
            decoration: InputDecoration(
              labelText: l10n.mmAnswer,
              border: const OutlineInputBorder(),
            ),
            onChanged: (_) {
              if (_kind == FeedbackKind.wrong && _message != null) {
                setState(() => _message = null);
              }
            },
            // Enter checks; after a finished task it starts the next one.
            onSubmitted: (_) => finished ? setState(_newTask) : _onCheck(),
          ),
          const SizedBox(height: 16),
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

class _MentalMathSettingsDialog extends StatefulWidget {
  const _MentalMathSettingsDialog({required this.initial});

  final MentalMathSettings initial;

  @override
  State<_MentalMathSettingsDialog> createState() =>
      _MentalMathSettingsDialogState();
}

class _MentalMathSettingsDialogState extends State<_MentalMathSettingsDialog> {
  late MentalMathSettings _s = widget.initial;

  String _opLabel(AppLocalizations l10n, MathOperation op) => switch (op) {
    MathOperation.add => l10n.mmAdd,
    MathOperation.subtract => l10n.mmSubtract,
    MathOperation.multiply => l10n.mmMultiply,
    MathOperation.divide => l10n.mmDivide,
    MathOperation.power => l10n.mmPower,
    MathOperation.root => l10n.mmRoot,
  };

  Set<T> _toggle<T>(Set<T> set, T v, bool on) =>
      on ? {...set, v} : ({...set}..remove(v));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final label = Theme.of(context).textTheme.labelLarge;
    final error = TextStyle(color: Theme.of(context).colorScheme.error);
    final ops = _s.operations;

    return AlertDialog(
      title: Text(l10n.exerciseSettings),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.mmOperations, style: label),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final op in MathOperation.values)
                  FilterChip(
                    key: Key('mm-op-${op.name}'),
                    label: Text(_opLabel(l10n, op)),
                    selected: ops.contains(op),
                    onSelected: (on) => setState(
                      () => _s = _s.copyWith(operations: _toggle(ops, op, on)),
                    ),
                  ),
              ],
            ),
            if (ops.isEmpty) Text(l10n.mmNeedOperation, style: error),
            const SizedBox(height: 16),
            Text(l10n.mmDigits, style: label),
            const SizedBox(height: 8),
            SegmentedButton<int>(
              segments: [
                for (final d in MentalMath.digitOptions)
                  ButtonSegment(value: d, label: Text('$d')),
              ],
              selected: {_s.digits},
              onSelectionChanged: (v) =>
                  setState(() => _s = _s.copyWith(digits: v.first)),
            ),
            if (ops.contains(MathOperation.power)) ...[
              const SizedBox(height: 16),
              Text(l10n.mmExponents, style: label),
              Wrap(
                spacing: 8,
                children: [
                  for (final e in MentalMath.exponentOptions)
                    FilterChip(
                      key: Key('mm-exp-$e'),
                      label: Text(e == 2 ? 'x²' : 'x³'),
                      selected: _s.exponents.contains(e),
                      onSelected: (on) => setState(
                        () => _s = _s.copyWith(
                          exponents: _toggle(_s.exponents, e, on),
                        ),
                      ),
                    ),
                ],
              ),
              if (_s.exponents.isEmpty) Text(l10n.mmNeedExponent, style: error),
            ],
            if (ops.contains(MathOperation.root)) ...[
              const SizedBox(height: 16),
              Text(l10n.mmRoots, style: label),
              Wrap(
                spacing: 8,
                children: [
                  for (final k in MentalMath.rootOptions)
                    FilterChip(
                      key: Key('mm-root-$k'),
                      label: Text(switch (k) {
                        2 => l10n.mmSquareRoot,
                        3 => l10n.mmCubeRoot,
                        _ => l10n.mmNthRoot(k),
                      }),
                      selected: _s.roots.contains(k),
                      onSelected: MentalMath.rootFits(_s.digits, k)
                          ? (on) => setState(
                              () => _s = _s.copyWith(
                                roots: _toggle(_s.roots, k, on),
                              ),
                            )
                          : null,
                    ),
                ],
              ),
              if (!MentalMath.rootFits(_s.digits, 5))
                Text(l10n.mmFifthRootLimit),
              if (_s.effectiveRoots.isEmpty)
                Text(l10n.mmNeedRoot, style: error),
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
          onPressed: _s.isValid ? () => Navigator.of(context).pop(_s) : null,
          child: Text(l10n.apply),
        ),
      ],
    );
  }
}
