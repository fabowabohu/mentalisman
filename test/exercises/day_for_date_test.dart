import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:mentalisman/src/exercises/day_for_date/calendar_names.dart';
import 'package:mentalisman/src/exercises/day_for_date/day_for_date.dart';

void main() {
  group('weekday', () {
    test('known dates', () {
      expect(DayForDate.weekday(const CalendarDate(1984, 5, 3)), 4); // Thu
      expect(DayForDate.weekday(const CalendarDate(2000, 1, 1)), 6); // Sat
      expect(DayForDate.weekday(const CalendarDate(1583, 1, 1)), 6); // Sat
      expect(DayForDate.weekday(const CalendarDate(1752, 9, 14)), 4); // Thu
      expect(DayForDate.weekday(const CalendarDate(2026, 11, 28)), 6); // Sat
      expect(DayForDate.weekday(const CalendarDate(9999, 12, 31)), 5); // Fri
    });

    test('matches Zeller over the whole range', () {
      int zeller(int y, int m, int d) {
        if (m < 3) {
          m += 12;
          y -= 1;
        }
        final k = y % 100, j = y ~/ 100;
        final h = (d + 13 * (m + 1) ~/ 5 + k + k ~/ 4 + j ~/ 4 + 5 * j) % 7;
        return (h + 5) % 7 + 1; // 0 = Saturday -> ISO
      }

      final r = Random(7);
      for (var i = 0; i < 5000; i++) {
        final d = DayForDate.randomDate(1583, 9999, r);
        expect(
          DayForDate.weekday(d),
          zeller(d.year, d.month, d.day),
          reason: '$d',
        );
      }
    });
  });

  group('randomDate', () {
    test('stays inside the years and hits Feb 29', () {
      final r = Random(3);
      var leap = false;
      for (var i = 0; i < 20000; i++) {
        final d = DayForDate.randomDate(2000, 2003, r);
        expect(d.year, inInclusiveRange(2000, 2003));
        if (d.month == 2 && d.day == 29) {
          expect(d.year, 2000);
          leap = true;
        }
      }
      expect(leap, isTrue);
    });

    test('single year covers Jan 1 and Dec 31', () {
      final r = Random(5);
      final seen = <CalendarDate>{};
      for (var i = 0; i < 5000; i++) {
        seen.add(DayForDate.randomDate(1900, 1900, r));
      }
      expect(seen, hasLength(365)); // 1900 is no leap year
    });

    test('rejects years out of range', () {
      expect(
        () => DayForDate.randomDate(1582, 1600, Random()),
        throwsRangeError,
      );
      expect(
        () => DayForDate.randomDate(2000, 1999, Random()),
        throwsRangeError,
      );
    });
  });

  group('formatting', () {
    const d = CalendarDate(1984, 5, 3);
    test('per language', () {
      expect(formatLongDate(d, 'de'), '3. Mai 1984');
      expect(formatLongDate(d, 'en', region: 'GB'), '3 May 1984');
      expect(formatLongDate(d, 'en', region: 'US'), 'May 3, 1984');
      expect(formatLongDate(d, 'en'), '3 May 1984');
      expect(formatLongDate(d, 'fr'), '3 mai 1984');
      expect(
        formatLongDate(const CalendarDate(1984, 5, 1), 'fr'),
        '1er mai 1984',
      );
      expect(formatLongDate(d, 'es'), '3 de mayo de 1984');
    });

    test('weekday names Monday first', () {
      expect(weekdayName(1, 'de'), 'Montag');
      expect(weekdayName(7, 'es'), 'domingo');
    });
  });

  group('settings', () {
    test('presets and current year', () {
      final now = DateTime(2026, 11, 28);
      expect(const DayForDateSettings().years(now), (1900, 2099));
      expect(
        const DayForDateSettings(preset: YearRangePreset.currentYear)
            .years(now),
        (2026, 2026),
      );
      expect(
        const DayForDateSettings(
          preset: YearRangePreset.custom,
          customFrom: 1600,
          customTo: 1700,
        ).years(now),
        (1600, 1700),
      );
    });

    test('json roundtrip and validation', () {
      const s = DayForDateSettings(
        preset: YearRangePreset.custom,
        customFrom: 1700,
        customTo: 1800,
      );
      final back = DayForDateSettings.fromJson(s.toJson());
      expect(
        (back.preset, back.customFrom, back.customTo),
        (YearRangePreset.custom, 1700, 1800),
      );
      expect(DayForDateSettings.isValidRange(1582, 1600), isFalse);
      expect(DayForDateSettings.isValidRange(1600, 10000), isFalse);
      expect(
        DayForDateSettings.fromJson({'preset': 'x'}).preset,
        YearRangePreset.y1900to2099,
      );
    });
  });
}
