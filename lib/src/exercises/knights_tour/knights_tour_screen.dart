import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../modules/module_registry.dart';
import '../../modules/training_module.dart';
import '../common/exercise_widgets.dart';
import '../common/json_settings.dart';
import 'knights_tour.dart';

final knightsTourSettingsProvider =
    NotifierProvider<KnightsTourSettingsController, KnightsTourSettings>(
      KnightsTourSettingsController.new,
    );

class KnightsTourSettingsController
    extends JsonSettingsController<KnightsTourSettings> {
  @override
  String get storageKey => 'settings.knights-tour';
  @override
  KnightsTourSettings get defaults => const KnightsTourSettings();
  @override
  KnightsTourSettings fromJson(Map<String, dynamic> json) =>
      KnightsTourSettings.fromJson(json);
  @override
  Map<String, Object?> toJson(KnightsTourSettings value) => value.toJson();
}

class KnightsTourScreen extends ConsumerStatefulWidget {
  const KnightsTourScreen({super.key});

  @override
  ConsumerState<KnightsTourScreen> createState() => _KnightsTourScreenState();
}

class _KnightsTourScreenState extends ConsumerState<KnightsTourScreen>
    with ExerciseTaskState {
  late KnightsTour _tour;

  /// Visited squares were on display at some point of this tour, so it does
  /// not count as done from memory, even if they are hidden again.
  bool _assisted = false;

  /// Visited square tapped by mistake in hidden mode, marked until the next tap.
  int? _wrongSquare;
  String? _message;
  FeedbackKind _kind = FeedbackKind.info;

  @override
  TrainingModule get module => Modules.knightsTour;

  bool get _showVisited => ref.read(knightsTourSettingsProvider).showVisited;

  @override
  String get variant => _assisted || _showVisited ? 'visible' : 'hidden';

  @override
  void initState() {
    super.initState();
    _newTask();
  }

  void _newTask() {
    final random = ref.read(randomProvider);
    _tour = KnightsTour(random.nextInt(KnightsTour.squares));
    _assisted = false;
    _wrongSquare = null;
    _message = null;
    restartSession();
  }

  void _onTap(int square) {
    if (session.isFinished || square == _tour.current) return;
    final l10n = AppLocalizations.of(context);
    final name = KnightsTour.squareName(square);
    setState(() {
      _wrongSquare = null;
      _message = null;
      switch (_tour.move(square)) {
        case TourMove.illegal:
          // Obvious slip rather than a memory error: hint only.
          _message = l10n.ktIllegal(name);
          _kind = FeedbackKind.info;
        case TourMove.visited:
          _message = l10n.ktVisited(name);
          if (_showVisited) {
            _kind = FeedbackKind.info;
          } else {
            recordWrong();
            _wrongSquare = square;
            _kind = FeedbackKind.wrong;
          }
        case TourMove.ok:
          _assisted |= _showVisited;
          if (_tour.isComplete) {
            recordCorrect();
            _message = l10n.ktSolved;
            _kind = FeedbackKind.correct;
          } else if (_tour.isDeadEnd) {
            _message = l10n.ktDeadEnd;
            _kind = FeedbackKind.wrong;
          }
      }
    });
  }

  void _onUndo() => setState(() {
    // Taking a move back is a correction, so it counts like an error.
    if (_tour.undo()) recordWrong();
    _wrongSquare = null;
    _message = null;
  });

  void _onReveal() => setState(() {
    recordReveal();
    _wrongSquare = null;
    _message = AppLocalizations.of(context).ktSolution;
    _kind = FeedbackKind.info;
  });

  void _onShowVisited(bool show) {
    if (show && _tour.visitedCount > 1) _assisted = true;
    ref
        .read(knightsTourSettingsProvider.notifier)
        .set(KnightsTourSettings(showVisited: show));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final showVisited = ref.watch(knightsTourSettingsProvider).showVisited;
    final finished = session.isFinished;
    final numbered = session.revealed
        ? KnightsTour.solutionFrom(_tour.start)
        : showVisited || finished
        ? _tour.path
        : const <int>[];
    final textTheme = Theme.of(context).textTheme;
    return ExerciseScaffold(
      module: module,
      variant: variant,
      session: session,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          SwitchListTile(
            key: const Key('ktShowVisited'),
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.ktShowVisited),
            subtitle: Text(
              showVisited ? l10n.ktShowVisitedOn : l10n.ktShowVisitedOff,
            ),
            value: showVisited,
            onChanged: _onShowVisited,
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.ktProgress(_tour.visitedCount, KnightsTour.squares),
                  key: const Key('ktProgress'),
                  style: textTheme.titleMedium,
                ),
              ),
              Text(
                l10n.ktErrors(session.wrongAttempts),
                key: const Key('ktErrors'),
                style: textTheme.bodyMedium,
              ),
            ],
          ),
          _Board(
            knight: session.revealed ? _tour.start : _tour.current,
            order: {for (final (i, s) in numbered.indexed) s: i + 1},
            wrong: _wrongSquare,
            onTap: finished ? null : _onTap,
          ),
          const SizedBox(height: 12),
          FeedbackText(
            text: _message ?? l10n.ktHint,
            kind: _message == null ? FeedbackKind.info : _kind,
          ),
          const SizedBox(height: 12),
          Center(
            child: OutlinedButton.icon(
              key: const Key('ktUndo'),
              icon: const Icon(Icons.undo),
              label: Text(l10n.ktUndo),
              onPressed: finished || _tour.visitedCount == 1 ? null : _onUndo,
            ),
          ),
          const SizedBox(height: 8),
          TaskActions(
            finished: finished,
            onReveal: _onReveal,
            onNew: () => setState(_newTask),
          ),
        ],
      ),
    );
  }
}

/// Chess board with coordinates. [order] numbers the squares to be shown as
/// visited; it is empty while they are hidden.
class _Board extends StatelessWidget {
  const _Board({
    required this.knight,
    required this.order,
    required this.wrong,
    required this.onTap,
  });

  static const _label = 16.0;

  final int knight;
  final Map<int, int> order;
  final int? wrong;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    const n = KnightsTour.size;
    final style = Theme.of(context).textTheme.labelSmall;
    return LayoutBuilder(
      builder: (context, constraints) {
        final cell = min((constraints.maxWidth - 2 * _label) / n, 64.0);
        Widget label(String text, double width, double height) => SizedBox(
          width: width,
          height: height,
          child: Center(
            child: Text(text, style: style, textScaler: TextScaler.noScaling),
          ),
        );
        return Column(
          children: [
            for (var r = 0; r < n; r++)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  label('${n - r}', _label, cell),
                  for (var c = 0; c < n; c++)
                    SizedBox.square(
                      dimension: cell,
                      child: _Square(
                        square: r * n + c,
                        number: order[r * n + c],
                        hasKnight: knight == r * n + c,
                        wrong: wrong == r * n + c,
                        onTap: onTap,
                      ),
                    ),
                  // Keeps the board centred.
                  const SizedBox(width: _label),
                ],
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var c = 0; c < n; c++)
                  label(String.fromCharCode(0x61 + c), cell, _label),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _Square extends StatelessWidget {
  const _Square({
    required this.square,
    required this.number,
    required this.hasKnight,
    required this.wrong,
    required this.onTap,
  });

  final int square;
  final int? number;
  final bool hasKnight;
  final bool wrong;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dark = (square ~/ KnightsTour.size + square) % 2 == 1;
    final base = dark ? const Color(0xFFA78BC9) : const Color(0xFFF1EAF8);
    final color = wrong
        ? const Color(0xFFC62828)
        : number != null
        ? Color.alphaBlend(const Color(0xB32E9E6B), base)
        : base;
    final name = KnightsTour.squareName(square);
    return Semantics(
      label: [
        name,
        if (hasKnight) l10n.ktKnight,
        if (number != null) '$number',
      ].join(', '),
      button: onTap != null,
      excludeSemantics: true,
      onTap: onTap == null ? null : () => onTap!(square),
      child: GestureDetector(
        key: Key('square-$name'),
        behavior: HitTestBehavior.opaque,
        onTap: onTap == null ? null : () => onTap!(square),
        child: ColoredBox(
          color: color,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (hasKnight)
                const Padding(
                  padding: EdgeInsets.all(2),
                  child: CustomPaint(
                    key: Key('ktKnight'),
                    painter: _KnightPainter(),
                  ),
                ),
              if (number != null)
                Align(
                  alignment: hasKnight ? Alignment.topRight : Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Text(
                      '$number',
                      key: Key('number-$name'),
                      textScaler: TextScaler.noScaling,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: hasKnight ? 10 : 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The knight as a vector shape: the bundled fonts have no chess glyphs, and
/// the web version must not load a fallback font (offline use).
class _KnightPainter extends CustomPainter {
  const _KnightPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 100, size.height / 100);
    final shape = Path()
      ..moveTo(28, 80)
      ..cubicTo(28, 64, 50, 60, 50, 46)
      ..cubicTo(44, 54, 36, 53, 30, 61)
      ..cubicTo(25, 66, 14, 60, 16, 52)
      ..cubicTo(20, 42, 26, 36, 29, 26)
      ..lineTo(31, 10)
      ..lineTo(43, 19)
      ..cubicTo(70, 18, 82, 44, 77, 80)
      ..close()
      ..addRRect(RRect.fromLTRBR(20, 82, 84, 93, const Radius.circular(3)));
    canvas
      ..drawPath(
        shape,
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6
          ..strokeJoin = StrokeJoin.round,
      )
      ..drawPath(shape, Paint()..color = const Color(0xFF1D1427))
      ..drawCircle(const Offset(37, 32), 3.5, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_KnightPainter oldDelegate) => false;
}
