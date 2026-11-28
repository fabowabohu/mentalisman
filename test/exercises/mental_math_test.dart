import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:mentalisman/src/exercises/common/number_format.dart';
import 'package:mentalisman/src/exercises/mental_math/mental_math.dart';

int digitsOf(int n) => n.toString().length;

void main() {
  const all = MentalMathSettings(operations: {...MathOperation.values});

  for (final n in MentalMath.digitOptions) {
    test('$n digits: all operations follow the rules', () {
      final r = Random(n);
      final seen = <MathOperation>{};
      for (var i = 0; i < 3000; i++) {
        final t = MentalMath.generate(all.copyWith(digits: n), r);
        seen.add(t.operation);
        switch (t.operation) {
          case MathOperation.add:
            expect([digitsOf(t.a), digitsOf(t.b)], [n, n]);
            expect(t.result, t.a + t.b);
          case MathOperation.subtract:
            expect([digitsOf(t.a), digitsOf(t.b)], [n, n]);
            expect(t.result, t.a - t.b);
            expect(t.result, greaterThanOrEqualTo(0));
          case MathOperation.multiply:
            expect([digitsOf(t.a), digitsOf(t.b)], [n, n]);
            expect(t.result, t.a * t.b);
          case MathOperation.divide:
            expect([digitsOf(t.b), digitsOf(t.result)], [n, n]);
            expect(t.a % t.b, 0);
            expect(t.a ~/ t.b, t.result);
          case MathOperation.power:
            expect(digitsOf(t.a), n);
            expect(t.a % 10, isNot(0));
            expect([2, 3], contains(t.b));
            expect(t.result, t.b == 2 ? t.a * t.a : t.a * t.a * t.a);
          case MathOperation.root:
            expect(digitsOf(t.result), n);
            expect(t.result % 10, isNot(0));
            final p = t.b == 2
                ? t.result * t.result
                : t.result * t.result * t.result;
            expect(t.a, p);
        }
      }
      expect(seen, MathOperation.values.toSet());
    });
  }

  test('only selected exponents and roots', () {
    final r = Random(9);
    const s = MentalMathSettings(
      operations: {MathOperation.power, MathOperation.root},
      exponents: {3},
      roots: {2},
    );
    for (var i = 0; i < 500; i++) {
      final t = MentalMath.generate(s, r);
      expect(t.b, t.operation == MathOperation.power ? 3 : 2);
    }
  });

  test('largest result fits (4 digits cubed)', () {
    expect(9999 * 9999 * 9999, 999700029999);
  });

  test('settings validation and json', () {
    expect(const MentalMathSettings(operations: {}).isValid, isFalse);
    expect(
      const MentalMathSettings(
        operations: {MathOperation.power},
        exponents: {},
      ).isValid,
      isFalse,
    );
    final s = MentalMathSettings.fromJson(
      all.copyWith(digits: 3, roots: {3}).toJson(),
    );
    expect(s.digits, 3);
    expect(s.roots, {3});
    expect(s.operations, MathOperation.values.toSet());
    expect(MentalMathSettings.fromJson({'digits': 7}).digits, 2);
  });

  test('number formatting', () {
    expect(formatNumber(4042, 'de'), '4042');
    expect(formatNumber(493039, 'de'), '493.039');
    expect(formatNumber(493039, 'en'), '493,039');
    expect(formatNumber(493039, 'fr'), '493 039');
    expect(formatNumber(493039, 'es'), '493.039');
    expect(formatNumber(999700029999, 'en'), '999,700,029,999');
    expect(formatNumber(12345, 'de'), '12.345');
  });

  test('seconds formatting', () {
    expect(formatSeconds(const Duration(milliseconds: 12345), 'de'), '12,3 s');
    expect(formatSeconds(const Duration(milliseconds: 65200), 'en'), '1:05.2');
  });
}
