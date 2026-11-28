import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../common/exercise_widgets.dart';
import '../common/json_settings.dart';
import '../common/number_format.dart';
import '../exercise.dart';
import 'magic_square.dart';

final magicSquareSettingsProvider =
    NotifierProvider<MagicSquareSettingsController, MagicSquareSettings>(
      MagicSquareSettingsController.new,
    );

class MagicSquareSettingsController
    extends JsonSettingsController<MagicSquareSettings> {
  @override
  String get storageKey => 'settings.magic-square';
  @override
  MagicSquareSettings get defaults => const MagicSquareSettings();
  @override
  MagicSquareSettings fromJson(Map<String, dynamic> json) =>
      MagicSquareSettings.fromJson(json);
  @override
  Map<String, Object?> toJson(MagicSquareSettings value) => value.toJson();
}

class MagicSquareScreen extends ConsumerStatefulWidget {
  const MagicSquareScreen({super.key});

  @override
  ConsumerState<MagicSquareScreen> createState() => _MagicSquareScreenState();
}

class _MagicSquareScreenState extends ConsumerState<MagicSquareScreen>
    with ExerciseTaskState {
  @override
  Exercise get exercise => Exercise.magicSquare;

  late int _size;
  late int _target;
  List<TextEditingController> _cells = [];
  MagicCheck? _check;
  String? _message;
  FeedbackKind _kind = FeedbackKind.info;

  @override
  void initState() {
    super.initState();
    _newTask();
  }

  @override
  void dispose() {
    for (final c in _cells) {
      c.dispose();
    }
    super.dispose();
  }

  void _newTask() {
    final s = ref.read(magicSquareSettingsProvider);
    final random = ref.read(randomProvider);
    for (final c in _cells) {
      c.dispose();
    }
    _size = s.size;
    _target =
        MagicSquare.pickSum(s.size, s.from, s.to, random) ??
        MagicSquare.minSum(s.size);
    _cells = List.generate(_size * _size, (_) => TextEditingController());
    _check = null;
    _message = null;
    restartSession();
  }

  List<int?> get _values => [for (final c in _cells) int.tryParse(c.text)];

  void _onCheck() {
    final l10n = AppLocalizations.of(context);
    final check = MagicSquare.check(_size, _target, _values);
    setState(() {
      _check = check;
      if (!check.complete) {
        // Incomplete input is not an attempt.
        _message = l10n.msFillAll;
        _kind = FeedbackKind.info;
        return;
      }
      if (check.solved) {
        recordCorrect();
        _message = l10n.correct;
        _kind = FeedbackKind.correct;
        return;
      }
      recordWrong();
      _kind = FeedbackKind.wrong;
      _message = [
        if (check.invalid.isNotEmpty) l10n.msTooSmall,
        if (check.duplicates.isNotEmpty) l10n.msDuplicates,
        if (check.wrongLines.isNotEmpty) l10n.msWrongSums,
      ].join('\n');
    });
  }

  void _onReveal() {
    final sol = MagicSquare.solution(_size, _target);
    setState(() {
      recordReveal();
      for (var i = 0; i < sol.length; i++) {
        _cells[i].text = '${sol[i]}';
      }
      _check = MagicSquare.check(_size, _target, sol);
      _message = null;
    });
  }

  void _onEdited() {
    if (_check != null || _message != null) {
      setState(() {
        _check = null;
        _message = null;
      });
    }
  }

  Future<void> _openSettings() async {
    final current = ref.read(magicSquareSettingsProvider);
    final result = await showDialog<MagicSquareSettings>(
      context: context,
      builder: (_) => _MagicSquareSettingsDialog(initial: current),
    );
    if (result == null || !mounted) return;
    await ref.read(magicSquareSettingsProvider.notifier).set(result);
    setState(_newTask);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    return ExerciseScaffold(
      exercise: exercise,
      session: session,
      onOpenSettings: _openSettings,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            l10n.msTarget(formatNumber(_target, lang)),
            key: const Key('msTarget'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          _Grid(
            size: _size,
            cells: _cells,
            check: _check,
            readOnly: session.isFinished,
            onEdited: _onEdited,
          ),
          const SizedBox(height: 16),
          FeedbackText(text: _message, kind: _kind),
          const SizedBox(height: 16),
          TaskActions(
            finished: session.isFinished,
            onCheck: _onCheck,
            onReveal: _onReveal,
            onNew: () => setState(_newTask),
          ),
        ],
      ),
    );
  }
}

/// The square plus sum indicators: row sums on the right, column sums
/// below, anti-diagonal (↗) top right, main diagonal (↘) bottom right.
class _Grid extends StatelessWidget {
  const _Grid({
    required this.size,
    required this.cells,
    required this.check,
    required this.readOnly,
    required this.onEdited,
  });

  final int size;
  final List<TextEditingController> cells;
  final MagicCheck? check;
  final bool readOnly;
  final VoidCallback onEdited;

  @override
  Widget build(BuildContext context) {
    final values = [for (final c in cells) int.tryParse(c.text)];
    final showSums = check != null && check!.complete;
    final lines = MagicSquare.lines(size);

    Widget sumOf(MagicLine line, [IconData? arrow]) {
      if (!showSums) return const SizedBox.shrink();
      final sum = line.cells.fold<int>(0, (a, i) => a + values[i]!);
      final wrong = check!.wrongLines.containsKey(line);
      return _SumLabel(
        key: Key('sum-${line.kind.name}-${line.index}'),
        text: '$sum',
        icon: arrow,
        wrong: wrong,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final cell = ((constraints.maxWidth - 8) / (size + 1)).clamp(
          36.0,
          64.0,
        );
        Widget box(Widget child) => SizedBox(
          width: cell,
          height: cell,
          child: Center(child: child),
        );

        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var c = 0; c < size; c++) SizedBox(width: cell),
                  box(sumOf(lines[2 * size + 1], Icons.north_east)),
                ],
              ),
              for (var r = 0; r < size; r++)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var c = 0; c < size; c++)
                      box(
                        _Cell(
                          index: r * size + c,
                          controller: cells[r * size + c],
                          error:
                              check != null &&
                              (check!.duplicates.contains(r * size + c) ||
                                  check!.invalid.contains(r * size + c)),
                          empty:
                              check != null &&
                              check!.empty.contains(r * size + c),
                          readOnly: readOnly,
                          onEdited: onEdited,
                        ),
                      ),
                    box(sumOf(lines[r])),
                  ],
                ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var c = 0; c < size; c++) box(sumOf(lines[size + c])),
                  box(sumOf(lines[2 * size], Icons.south_east)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SumLabel extends StatelessWidget {
  const _SumLabel({
    super.key,
    required this.text,
    required this.wrong,
    this.icon,
  });

  final String text;
  final bool wrong;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = wrong ? scheme.error : Colors.green.shade700;
    return FittedBox(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) Icon(icon, size: 14, color: color),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontWeight: wrong ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({
    required this.index,
    required this.controller,
    required this.error,
    required this.empty,
    required this.readOnly,
    required this.onEdited,
  });

  final int index;
  final TextEditingController controller;
  final bool error;
  final bool empty;
  final bool readOnly;
  final VoidCallback onEdited;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = error
        ? scheme.error
        : empty
        ? scheme.tertiary
        : scheme.outline;
    final border = OutlineInputBorder(
      borderSide: BorderSide(color: color, width: error || empty ? 2 : 1),
    );
    return Padding(
      padding: const EdgeInsets.all(2),
      child: TextField(
        key: Key('cell-$index'),
        controller: controller,
        readOnly: readOnly,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.next,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(4),
        ],
        style: const TextStyle(fontSize: 18),
        decoration: InputDecoration(
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
          enabledBorder: border,
          focusedBorder: border.copyWith(
            borderSide: BorderSide(color: scheme.primary, width: 2),
          ),
          border: border,
          filled: readOnly,
        ),
        onChanged: (_) => onEdited(),
      ),
    );
  }
}

class _MagicSquareSettingsDialog extends StatefulWidget {
  const _MagicSquareSettingsDialog({required this.initial});

  final MagicSquareSettings initial;

  @override
  State<_MagicSquareSettingsDialog> createState() =>
      _MagicSquareSettingsDialogState();
}

class _MagicSquareSettingsDialogState
    extends State<_MagicSquareSettingsDialog> {
  late int _size = widget.initial.size;
  late final _from = TextEditingController(text: '${widget.initial.from}');
  late final _to = TextEditingController(text: '${widget.initial.to}');

  @override
  void dispose() {
    _from.dispose();
    _to.dispose();
    super.dispose();
  }

  MagicSquareSettings? get _result {
    final from = int.tryParse(_from.text);
    final to = int.tryParse(_to.text);
    if (from == null || to == null) return null;
    final s = MagicSquareSettings(size: _size, from: from, to: to);
    return s.isValid ? s : null;
  }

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
            Text(l10n.msSize, style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            SegmentedButton<int>(
              segments: [
                for (final s in MagicSquare.sizes)
                  ButtonSegment(
                    value: s,
                    label: Text('$s×$s', key: Key('ms-size-$s')),
                  ),
              ],
              selected: {_size},
              onSelectionChanged: (v) => setState(() => _size = v.first),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.msSumRange,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: IntField(
                    key: const Key('ms-from'),
                    controller: _from,
                    label: l10n.msFrom,
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: IntField(
                    key: const Key('ms-to'),
                    controller: _to,
                    label: l10n.msTo,
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(l10n.msMinHint(MagicSquare.minSum(_size))),
            if (_size == 3) Text(l10n.msDivisibleBy3),
            if (result == null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  l10n.msNoValidSum,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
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
