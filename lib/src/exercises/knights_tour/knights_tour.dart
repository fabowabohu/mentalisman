/// Outcome of tapping a square.
enum TourMove { ok, illegal, visited }

/// A knight's tour in progress: every square of the 8×8 board exactly once.
///
/// Squares are row-major indices from the top left (a8 = 0, h1 = 63).
class KnightsTour {
  KnightsTour(int start) : _path = [start] {
    RangeError.checkValidIndex(start, _allSquares, 'start');
  }

  static const size = 8;
  static const squares = size * size;
  static final List<int> _allSquares = List.generate(squares, (i) => i);

  final List<int> _path;

  /// Visited squares in order, including the start.
  List<int> get path => List.unmodifiable(_path);
  int get start => _path.first;
  int get current => _path.last;
  int get visitedCount => _path.length;

  bool isVisited(int square) => _path.contains(square);
  bool get isComplete => _path.length == squares;

  /// Squares the knight can still move to.
  Iterable<int> get openMoves =>
      _allSquares.where((s) => isKnightMove(current, s) && !isVisited(s));

  /// No unvisited square is in reach although the tour is not complete.
  bool get isDeadEnd => !isComplete && openMoves.isEmpty;

  /// Moves to [square] if the rules allow it; otherwise nothing changes.
  TourMove move(int square) {
    if (!isKnightMove(current, square)) return TourMove.illegal;
    if (isVisited(square)) return TourMove.visited;
    _path.add(square);
    return TourMove.ok;
  }

  /// Takes back the last move; the start square stays.
  bool undo() {
    if (_path.length == 1) return false;
    _path.removeLast();
    return true;
  }

  static bool isKnightMove(int a, int b) {
    final dr = (a ~/ size - b ~/ size).abs();
    final dc = (a % size - b % size).abs();
    return dr * dc == 2;
  }

  /// Algebraic name, e.g. `e4`.
  static String squareName(int square) =>
      '${String.fromCharCode(0x61 + square % size)}${size - square ~/ size}';

  /// The closed tour taught in the "Learn" tab (Roget's quadrant method):
  /// all L squares quadrant by quadrant, then E, P and A. Being closed, it
  /// works from every start square.
  static const closedTour = [
    17, 0, 10, 27, 21, 4, 14, 31, 46, 63, 53, 36, 42, 59, 49, 32, //
    26, 16, 1, 11, 5, 15, 30, 20, 37, 47, 62, 52, 58, 48, 33, 43,
    28, 13, 7, 22, 39, 54, 60, 45, 35, 50, 56, 41, 24, 9, 3, 18,
    8, 25, 19, 2, 12, 6, 23, 29, 44, 38, 55, 61, 51, 57, 40, 34,
  ];

  /// A complete tour beginning on [start].
  static List<int> solutionFrom(int start) {
    final i = closedTour.indexOf(start);
    return [...closedTour.skip(i), ...closedTour.take(i)];
  }
}

class KnightsTourSettings {
  const KnightsTourSettings({this.showVisited = true});

  factory KnightsTourSettings.fromJson(Map<String, dynamic> json) =>
      KnightsTourSettings(showVisited: json['showVisited'] as bool? ?? true);

  /// Mark visited squares on the board; off = keep track from memory.
  final bool showVisited;

  Map<String, Object?> toJson() => {'showVisited': showVisited};
}
