import 'dart:math';

/// Rules of the magic square exercise (see spec "Magisches Quadrat").
///
/// Fields: distinct integers >= 1. Checked: rows, columns, both diagonals.
abstract final class MagicSquare {
  static const sizes = [3, 4, 5];

  /// Smallest reachable sum with distinct values >= 1.
  static int minSum(int size) => switch (size) {
    3 => 15,
    4 => 34,
    5 => 65,
    _ => throw ArgumentError.value(size, 'size'),
  };

  static bool isValidSum(int size, int sum) =>
      sum >= minSum(size) && (size != 3 || sum % 3 == 0);

  /// Smallest valid sum in [from]..[to] (inclusive), or null if none.
  static int? firstValidSum(int size, int from, int to) {
    var s = max(from, minSum(size));
    if (size == 3) s = (s + 2) ~/ 3 * 3;
    return s <= to ? s : null;
  }

  /// Picks a random valid sum from the interval, or null if there is none.
  static int? pickSum(int size, int from, int to, Random random) {
    final first = firstValidSum(size, from, to);
    if (first == null) return null;
    final step = size == 3 ? 3 : 1;
    return first + step * random.nextInt((to - first) ~/ step + 1);
  }

  /// Index lists of all lines to check: rows, columns, main diagonal,
  /// anti-diagonal (row-major cell indices).
  static List<MagicLine> lines(int size) => [
    for (var r = 0; r < size; r++)
      MagicLine(LineKind.row, r, [for (var c = 0; c < size; c++) r * size + c]),
    for (var c = 0; c < size; c++)
      MagicLine(LineKind.column, c, [
        for (var r = 0; r < size; r++) r * size + c,
      ]),
    MagicLine(LineKind.diagonal, 0, [
      for (var i = 0; i < size; i++) i * size + i,
    ]),
    MagicLine(LineKind.antiDiagonal, 0, [
      for (var i = 0; i < size; i++) i * size + (size - 1 - i),
    ]),
  ];

  /// Checks a filled grid (row-major, null = empty).
  static MagicCheck check(int size, int target, List<int?> cells) {
    assert(cells.length == size * size);
    final empty = <int>{
      for (var i = 0; i < cells.length; i++)
        if (cells[i] == null) i,
    };
    final invalid = <int>{
      for (var i = 0; i < cells.length; i++)
        if (cells[i] != null && cells[i]! < 1) i,
    };
    final byValue = <int, List<int>>{};
    for (var i = 0; i < cells.length; i++) {
      final v = cells[i];
      if (v != null) (byValue[v] ??= []).add(i);
    }
    final duplicates = <int>{
      for (final idx in byValue.values)
        if (idx.length > 1) ...idx,
    };
    final wrongLines = <MagicLine, int>{};
    if (empty.isEmpty) {
      for (final line in lines(size)) {
        final sum = line.cells.fold<int>(0, (a, i) => a + cells[i]!);
        if (sum != target) wrongLines[line] = sum;
      }
    }
    return MagicCheck(
      empty: empty,
      invalid: invalid,
      duplicates: duplicates,
      wrongLines: wrongLines,
    );
  }

  /// An example solution for a valid [sum] (row-major).
  ///
  /// Not shown in the app (there are many solutions); it proves that every
  /// sum accepted by [isValidSum] is solvable and is used in tests.
  static List<int> solution(int size, int sum) {
    if (!isValidSum(size, sum)) throw ArgumentError.value(sum, 'sum');
    switch (size) {
      case 3:
        final m = sum ~/ 3;
        return [m + 1, m - 4, m + 3, m + 2, m, m - 2, m - 3, m + 4, m - 1];
      case 4:
        // Classical performer's method: four cells S-18..S-21, rest 1..12.
        final s = sum;
        return [
          s - 20, 1, 12, 7, //
          11, 8, s - 21, 2,
          5, 10, 3, s - 18,
          4, s - 19, 6, 9,
        ];
      default:
        // Base square 1..25 whose values 21..25 hit every row, column and
        // each diagonal exactly once: shift all by q, those five by r more.
        const base = [
          23, 4, 10, 11, 17, //
          12, 18, 24, 5, 6,
          1, 7, 13, 19, 25,
          20, 21, 2, 8, 14,
          9, 15, 16, 22, 3,
        ];
        final q = (sum - 65) ~/ 5;
        final r = (sum - 65) % 5;
        return [for (final v in base) v + q + (v > 20 ? r : 0)];
    }
  }
}

enum LineKind { row, column, diagonal, antiDiagonal }

class MagicLine {
  const MagicLine(this.kind, this.index, this.cells);

  final LineKind kind;
  final int index;
  final List<int> cells;

  @override
  bool operator ==(Object other) =>
      other is MagicLine && other.kind == kind && other.index == index;

  @override
  int get hashCode => Object.hash(kind, index);
}

class MagicCheck {
  const MagicCheck({
    required this.empty,
    required this.invalid,
    required this.duplicates,
    required this.wrongLines,
  });

  final Set<int> empty;

  /// Cells with values < 1.
  final Set<int> invalid;
  final Set<int> duplicates;

  /// Wrong lines with their actual sum. Only evaluated if nothing is empty.
  final Map<MagicLine, int> wrongLines;

  bool get complete => empty.isEmpty;
  bool get solved =>
      complete && invalid.isEmpty && duplicates.isEmpty && wrongLines.isEmpty;
}

/// Settings of the magic square exercise.
class MagicSquareSettings {
  const MagicSquareSettings({this.size = 4, this.from = 34, this.to = 100});

  final int size;
  final int from;
  final int to;

  bool get isValid => MagicSquare.firstValidSum(size, from, to) != null;

  MagicSquareSettings copyWith({int? size, int? from, int? to}) =>
      MagicSquareSettings(
        size: size ?? this.size,
        from: from ?? this.from,
        to: to ?? this.to,
      );

  Map<String, Object?> toJson() => {'size': size, 'from': from, 'to': to};

  factory MagicSquareSettings.fromJson(Map<String, dynamic> j) {
    final s = MagicSquareSettings(
      size: j['size'] as int? ?? 4,
      from: j['from'] as int? ?? 34,
      to: j['to'] as int? ?? 100,
    );
    return MagicSquare.sizes.contains(s.size) && s.isValid
        ? s
        : const MagicSquareSettings();
  }
}
