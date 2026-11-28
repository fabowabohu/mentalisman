/// Formats [n] with the thousands separator of [languageCode].
///
/// Numbers below 10 000 stay ungrouped ("4042"), as usual in
/// French and Spanish typography and easier to read in arithmetic.
String formatNumber(int n, String languageCode) {
  final digits = n.abs().toString();
  if (digits.length <= 4) return n.toString();
  final sep = switch (languageCode) {
    'en' => ',',
    'fr' => ' ', // narrow no-break space
    _ => '.',
  };
  final buf = StringBuffer(n < 0 ? '-' : '');
  final lead = digits.length % 3;
  if (lead > 0) buf.write(digits.substring(0, lead));
  for (var i = lead; i < digits.length; i += 3) {
    if (buf.isNotEmpty && buf.toString() != '-') buf.write(sep);
    buf.write(digits.substring(i, i + 3));
  }
  return buf.toString();
}

/// "12.3 s" / "12,3 s" / "1:05.2" style duration for statistics and timer.
String formatSeconds(Duration d, String languageCode) {
  final tenths = d.inMilliseconds ~/ 100;
  final dec = languageCode == 'en' ? '.' : ',';
  final minutes = tenths ~/ 600;
  final secTenths = tenths % 600;
  final sec = secTenths ~/ 10;
  final frac = secTenths % 10;
  if (minutes == 0) return '$sec$dec$frac s';
  return '$minutes:${sec.toString().padLeft(2, '0')}$dec$frac';
}
