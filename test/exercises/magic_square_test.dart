import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:mentalisman/src/exercises/magic_square/magic_square.dart';

void main() {
  group('valid sums', () {
    test('minimum sums', () {
      expect(MagicSquare.minSum(3), 15);
      expect(MagicSquare.minSum(4), 34);
      expect(MagicSquare.minSum(5), 65);
    });

    test('3x3 only multiples of 3', () {
      expect(MagicSquare.isValidSum(3, 15), isTrue);
      expect(MagicSquare.isValidSum(3, 16), isFalse);
      expect(MagicSquare.isValidSum(3, 12), isFalse);
      expect(MagicSquare.firstValidSum(3, 16, 17), isNull);
      expect(MagicSquare.firstValidSum(3, 16, 18), 18);
    });

    test('interval is clamped to the minimum', () {
      expect(MagicSquare.firstValidSum(4, 1, 40), 34);
      expect(MagicSquare.firstValidSum(5, 1, 64), isNull);
    });

    test('pickSum stays inside the interval and is valid', () {
      final r = Random(1);
      for (final size in MagicSquare.sizes) {
        for (var i = 0; i < 500; i++) {
          final s = MagicSquare.pickSum(size, 10, 120, r)!;
          expect(s, inInclusiveRange(MagicSquare.minSum(size), 120));
          expect(MagicSquare.isValidSum(size, s), isTrue);
        }
      }
      expect(MagicSquare.pickSum(3, 19, 20, r), isNull);
      expect(MagicSquare.pickSum(4, 50, 50, r), 50);
    });
  });

  group('solution', () {
    for (final size in MagicSquare.sizes) {
      test('${size}x$size is valid for every sum up to 400', () {
        for (var s = MagicSquare.minSum(size); s <= 400; s++) {
          if (!MagicSquare.isValidSum(size, s)) continue;
          final sol = MagicSquare.solution(size, s);
          final check = MagicSquare.check(size, s, sol);
          expect(check.solved, isTrue, reason: 'S=$s: $sol');
        }
      });
    }

    test('4x4 uses the classical S-18..S-21 + 1..12 pattern', () {
      final sol = MagicSquare.solution(4, 50);
      expect(sol.toSet(), {...List.generate(12, (i) => i + 1), 29, 30, 31, 32});
    });

    test('rejects invalid sums', () {
      expect(() => MagicSquare.solution(3, 16), throwsArgumentError);
      expect(() => MagicSquare.solution(5, 64), throwsArgumentError);
    });
  });

  group('check', () {
    test('empty cells prevent line evaluation', () {
      final cells = <int?>[...MagicSquare.solution(3, 15)]..[4] = null;
      final c = MagicSquare.check(3, 15, cells);
      expect(c.complete, isFalse);
      expect(c.empty, {4});
      expect(c.wrongLines, isEmpty);
      expect(c.solved, isFalse);
    });

    test('reports wrong lines with their sums', () {
      // Rows/cols sum to 15 but diagonals do not.
      final cells = [1, 5, 9, 6, 7, 2, 8, 3, 4];
      final c = MagicSquare.check(3, 15, cells);
      expect(c.solved, isFalse);
      expect(c.wrongLines, {
        const MagicLine(LineKind.diagonal, 0, []): 12,
        const MagicLine(LineKind.antiDiagonal, 0, []): 24,
      });
    });

    test('duplicates and values < 1 are flagged', () {
      // Every line sums to 15, but all numbers equal 5.
      final c = MagicSquare.check(3, 15, List.filled(9, 5));
      expect(c.wrongLines, isEmpty);
      expect(c.duplicates, hasLength(9));
      expect(c.solved, isFalse);

      final neg = [...MagicSquare.solution(3, 15)]..[0] = 0;
      expect(MagicSquare.check(3, 15, neg).invalid, {0});
    });

    test('accepts any correct square, not only the example', () {
      // Lo Shu, rotated.
      final c = MagicSquare.check(3, 15, [2, 7, 6, 9, 5, 1, 4, 3, 8]);
      expect(c.solved, isTrue);
    });

    test('lines: 2n + 2 per size', () {
      expect(MagicSquare.lines(4), hasLength(10));
      expect(MagicSquare.lines(5).last.cells, [4, 8, 12, 16, 20]);
    });
  });

  test('settings fall back to defaults on invalid JSON', () {
    expect(
      MagicSquareSettings.fromJson({'size': 3, 'from': 16, 'to': 17}).size,
      const MagicSquareSettings().size,
    );
    final s = MagicSquareSettings.fromJson(
      const MagicSquareSettings(size: 5, from: 70, to: 90).toJson(),
    );
    expect((s.size, s.from, s.to), (5, 70, 90));
  });
}
