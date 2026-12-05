import 'dart:math';

/// Rules of the lightning calculation exercise (see spec "Blitzrechnen").
enum MathOperation { add, subtract, multiply, divide, power, root }

class MathTask {
  const MathTask(this.operation, this.a, this.b, this.result);

  final MathOperation operation;

  /// First operand; base for powers, radicand for roots.
  final int a;

  /// Second operand; exponent for powers, degree for roots.
  final int b;
  final int result;

  @override
  String toString() => '$operation($a, $b) = $result';
}

abstract final class MentalMath {
  static const digitOptions = [2, 3, 4];
  static const exponentOptions = [2, 3];
  static const rootOptions = [2, 3, 4, 5];

  /// Largest radicand we generate: it must be an exact `int`. Native that is
  /// 2^63 - 1; on the web (`int` is a JS double) 2^53 - 1.
  static final _maxValue = identical(0, 0.0)
      ? BigInt.from(9007199254740991)
      : BigInt.parse('9223372036854775807');

  /// Whether a [degree]-th root with a [digits]-digit result stays exact.
  /// Native: false only for the 5th root of a 4-digit result; on the web
  /// also for the 4th root of a 4-digit result.
  static bool rootFits(int digits, int degree) =>
      BigInt.from(maxOf(digits)).pow(degree) <= _maxValue;

  static int minOf(int digits) => _pow(10, digits - 1);
  static int maxOf(int digits) => _pow(10, digits) - 1;

  static int _pow(int base, int exp) {
    var r = 1;
    for (var i = 0; i < exp; i++) {
      r *= base;
    }
    return r;
  }

  static int _number(int digits, Random random, {bool noTrailingZero = false}) {
    while (true) {
      final n =
          minOf(digits) + random.nextInt(maxOf(digits) - minOf(digits) + 1);
      if (!noTrailingZero || n % 10 != 0) return n;
    }
  }

  /// Creates a task. Division and roots are built backwards from the
  /// result, so they are always exact.
  static MathTask generate(MentalMathSettings s, Random random) {
    assert(s.isValid);
    final ops = s.operations.toList()..sort((x, y) => x.index - y.index);
    final op = ops[random.nextInt(ops.length)];
    final n = s.digits;
    switch (op) {
      case MathOperation.add:
        final a = _number(n, random), b = _number(n, random);
        return MathTask(op, a, b, a + b);
      case MathOperation.subtract:
        final x = _number(n, random), y = _number(n, random);
        final a = max(x, y), b = min(x, y);
        return MathTask(op, a, b, a - b);
      case MathOperation.multiply:
        final a = _number(n, random), b = _number(n, random);
        return MathTask(op, a, b, a * b);
      case MathOperation.divide:
        final divisor = _number(n, random), result = _number(n, random);
        return MathTask(op, divisor * result, divisor, result);
      case MathOperation.power:
        final exps = s.exponents.toList()..sort();
        final e = exps[random.nextInt(exps.length)];
        final base = _number(n, random, noTrailingZero: true);
        return MathTask(op, base, e, _pow(base, e));
      case MathOperation.root:
        final degs = s.effectiveRoots.toList()..sort();
        final k = degs[random.nextInt(degs.length)];
        final root = _number(n, random, noTrailingZero: true);
        return MathTask(op, _pow(root, k), k, root);
    }
  }
}

/// Settings of the lightning calculation exercise.
class MentalMathSettings {
  const MentalMathSettings({
    this.operations = const {
      MathOperation.add,
      MathOperation.subtract,
      MathOperation.multiply,
      MathOperation.divide,
    },
    this.digits = 2,
    this.exponents = const {2, 3},
    this.roots = const {2, 3},
  });

  final Set<MathOperation> operations;
  final int digits;

  /// Exponents used for [MathOperation.power].
  final Set<int> exponents;

  /// Root degrees used for [MathOperation.root].
  final Set<int> roots;

  /// [roots] that fit 64 bits at the chosen [digits].
  Set<int> get effectiveRoots => {
    for (final k in roots)
      if (MentalMath.rootFits(digits, k)) k,
  };

  bool get isValid =>
      operations.isNotEmpty &&
      MentalMath.digitOptions.contains(digits) &&
      (!operations.contains(MathOperation.power) || exponents.isNotEmpty) &&
      (!operations.contains(MathOperation.root) || effectiveRoots.isNotEmpty) &&
      exponents.every(MentalMath.exponentOptions.contains) &&
      roots.every(MentalMath.rootOptions.contains);

  MentalMathSettings copyWith({
    Set<MathOperation>? operations,
    int? digits,
    Set<int>? exponents,
    Set<int>? roots,
  }) => MentalMathSettings(
    operations: operations ?? this.operations,
    digits: digits ?? this.digits,
    exponents: exponents ?? this.exponents,
    roots: roots ?? this.roots,
  );

  Map<String, Object?> toJson() => {
    'operations': [for (final o in operations) o.name],
    'digits': digits,
    'exponents': exponents.toList(),
    'roots': roots.toList(),
  };

  factory MentalMathSettings.fromJson(Map<String, dynamic> j) {
    try {
      final s = MentalMathSettings(
        operations: {
          for (final name in j['operations'] as List)
            MathOperation.values.byName(name as String),
        },
        digits: j['digits'] as int,
        exponents: {for (final e in j['exponents'] as List) e as int},
        roots: {for (final e in j['roots'] as List) e as int},
      );
      return s.isValid ? s : const MentalMathSettings();
    } on Object {
      return const MentalMathSettings();
    }
  }
}
