import 'dart:math';

/// Rules of "A Day for Any Date": proleptic Gregorian calendar, 1583..9999.
abstract final class DayForDate {
  static const minYear = 1583;
  static const maxYear = 9999;

  /// ISO weekday, 1 = Monday .. 7 = Sunday.
  ///
  /// Dart's [DateTime] uses the proleptic Gregorian calendar, which is
  /// exactly what the mental methods (Doomsday, key numbers) assume.
  static int weekday(CalendarDate d) =>
      DateTime.utc(d.year, d.month, d.day).weekday;

  /// A date drawn uniformly from all days of the years [fromYear]..[toYear].
  static CalendarDate randomDate(int fromYear, int toYear, Random random) {
    RangeError.checkValueInInterval(fromYear, minYear, maxYear, 'fromYear');
    RangeError.checkValueInInterval(toYear, fromYear, maxYear, 'toYear');
    final start = DateTime.utc(fromYear);
    final days = DateTime.utc(toYear + 1).difference(start).inDays;
    final d = start.add(Duration(days: random.nextInt(days)));
    return CalendarDate(d.year, d.month, d.day);
  }
}

class CalendarDate {
  const CalendarDate(this.year, this.month, this.day);

  final int year;
  final int month;
  final int day;

  @override
  bool operator ==(Object other) =>
      other is CalendarDate &&
      other.year == year &&
      other.month == month &&
      other.day == day;

  @override
  int get hashCode => Object.hash(year, month, day);

  @override
  String toString() => '$year-$month-$day';
}

enum YearRangePreset {
  currentYear,
  y1900to2099(1900, 2099),
  y1800to2000(1800, 2000),
  y1800to2199(1800, 2199),
  y1600to3000(1600, 3000),
  custom;

  const YearRangePreset([this.from, this.to]);

  final int? from;
  final int? to;
}

/// Settings of the date exercise.
class DayForDateSettings {
  const DayForDateSettings({
    this.preset = YearRangePreset.y1900to2099,
    this.customFrom = 1900,
    this.customTo = 2099,
  });

  final YearRangePreset preset;
  final int customFrom;
  final int customTo;

  static bool isValidRange(int from, int to) =>
      from >= DayForDate.minYear && to <= DayForDate.maxYear && from <= to;

  /// Effective year interval; [now] decides the current year.
  (int, int) years(DateTime now) => switch (preset) {
    YearRangePreset.currentYear => (now.year, now.year),
    YearRangePreset.custom => (customFrom, customTo),
    _ => (preset.from!, preset.to!),
  };

  DayForDateSettings copyWith({
    YearRangePreset? preset,
    int? customFrom,
    int? customTo,
  }) => DayForDateSettings(
    preset: preset ?? this.preset,
    customFrom: customFrom ?? this.customFrom,
    customTo: customTo ?? this.customTo,
  );

  Map<String, Object?> toJson() => {
    'preset': preset.name,
    'from': customFrom,
    'to': customTo,
  };

  factory DayForDateSettings.fromJson(Map<String, dynamic> j) {
    final preset = YearRangePreset.values
        .where((p) => p.name == j['preset'])
        .firstOrNull;
    final from = j['from'] as int? ?? 1900;
    final to = j['to'] as int? ?? 2099;
    if (preset == null || !isValidRange(from, to)) {
      return const DayForDateSettings();
    }
    return DayForDateSettings(preset: preset, customFrom: from, customTo: to);
  }
}
