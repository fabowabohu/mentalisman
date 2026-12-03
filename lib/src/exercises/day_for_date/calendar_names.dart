import 'day_for_date.dart';

const _months = <String, List<String>>{
  'de': [
    'Januar', 'Februar', 'März', 'April', 'Mai', 'Juni', 'Juli', //
    'August', 'September', 'Oktober', 'November', 'Dezember',
  ],
  'en': [
    'January', 'February', 'March', 'April', 'May', 'June', 'July', //
    'August', 'September', 'October', 'November', 'December',
  ],
  'fr': [
    'janvier', 'février', 'mars', 'avril', 'mai', 'juin', 'juillet', //
    'août', 'septembre', 'octobre', 'novembre', 'décembre',
  ],
  'es': [
    'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio', 'julio', //
    'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre',
  ],
};

const _weekdays = <String, List<String>>{
  'de': [
    'Montag', 'Dienstag', 'Mittwoch', 'Donnerstag', 'Freitag', //
    'Samstag', 'Sonntag',
  ],
  'en': [
    'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', //
    'Saturday', 'Sunday',
  ],
  'fr': [
    'lundi', 'mardi', 'mercredi', 'jeudi', 'vendredi', 'samedi', //
    'dimanche',
  ],
  'es': [
    'lunes', 'martes', 'miércoles', 'jueves', 'viernes', 'sábado', //
    'domingo',
  ],
};

/// Countries that write the month before the day in English.
const _monthFirstRegions = {'US', 'PR', 'GU', 'VI', 'AS', 'MP', 'UM', 'PH'};

/// Name of ISO weekday [weekday] (1 = Monday) in [languageCode].
String weekdayName(int weekday, String languageCode) =>
    (_weekdays[languageCode] ?? _weekdays['en']!)[weekday - 1];

/// Long date with the month spelled out, per spec table.
/// [region] only matters for English (US: "May 3, 1984", else "3 May 1984").
String formatLongDate(CalendarDate d, String languageCode, {String? region}) {
  final month = (_months[languageCode] ?? _months['en']!)[d.month - 1];
  return switch (languageCode) {
    'de' => '${d.day}. $month ${d.year}',
    'fr' => '${d.day == 1 ? '1er' : d.day} $month ${d.year}',
    'es' => '${d.day} de $month de ${d.year}',
    _ =>
      _monthFirstRegions.contains(region?.toUpperCase())
          ? '$month ${d.day}, ${d.year}'
          : '${d.day} $month ${d.year}',
  };
}
