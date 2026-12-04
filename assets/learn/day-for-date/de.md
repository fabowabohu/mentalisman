# Kalenderrechnen

Ein Zuschauer nennt ein Datum, und du sagst sofort den Wochentag. Die bekannteste Methode dafür ist die **Doomsday-Methode** von John Conway. Sie braucht nur kleine Zahlen und lässt sich vollständig im Kopf rechnen.

## Wochentage als Zahlen

| So | Mo | Di | Mi | Do | Fr | Sa |
|---|---|---|---|---|---|---|
| 0 | 1 | 2 | 3 | 4 | 5 | 6 |

Gerechnet wird immer „modulo 7“: Vielfache von 7 darfst du jederzeit weglassen.

## 1. Die Doomsdays eines Jahres

In jedem Jahr fallen bestimmte, leicht merkbare Tage auf **denselben** Wochentag, den „Doomsday“ des Jahres:

- 4.4., 6.6., 8.8., 10.10., 12.12. (gerade Monate, Tag = Monat)
- 9.5. und 5.9., 11.7. und 7.11. (Merksatz: „Ich arbeite von 9 bis 5 im 7-Eleven“)
- der letzte Februartag (28.2., im Schaltjahr 29.2.) und damit auch der 14.3.
- 3.1. (im Schaltjahr 4.1.)

## 2. Der Ankertag des Jahrhunderts

| Jahrhundert | 1600 | 1700 | 1800 | 1900 | 2000 | 2100 |
|---|---|---|---|---|---|---|
| Ankertag | Di (2) | So (0) | Fr (5) | Mi (3) | Di (2) | So (0) |

Das Muster Di – So – Fr – Mi wiederholt sich alle 400 Jahre.

## 3. Doomsday des Jahres berechnen

Für die letzten beiden Ziffern **y** des Jahres:

1. a = y ÷ 12 (ganzzahlig)
2. b = Rest von y ÷ 12
3. c = b ÷ 4 (ganzzahlig)
4. Doomsday = Ankertag + a + b + c (modulo 7)

**Beispiel 2026:** y = 26 → a = 2, b = 2, c = 0 → 2 + 2 + 2 + 0 = 6 → **Samstag**.

## 4. Vom Doomsday zum Datum

Nimm den nächstgelegenen Doomsday im selben Monat und zähle die Differenz in Tagen (modulo 7).

**Beispiel 3.12.2026:** Doomsday im Dezember ist der 12.12. = Samstag. Der 3.12. liegt 9 Tage davor, 9 ≡ 2 → Samstag − 2 = **Donnerstag**.

**Beispiel 20.7.1969 (Mondlandung):** Anker 1900 = Mi (3). y = 69 → a = 5, b = 9, c = 2 → 3 + 5 + 9 + 2 = 19 ≡ 5 → Freitag. Doomsday im Juli ist der 11.7., der 20.7. liegt 9 Tage später → Freitag + 2 = **Sonntag**.

## Schaltjahre

Ein Jahr ist Schaltjahr, wenn es durch 4 teilbar ist, außer volle Jahrhunderte, die nicht durch 400 teilbar sind (1900 nein, 2000 ja). Das betrifft nur Januar und Februar (siehe Doomsdays oben).

## Training in der App

- Stelle in den Übungseinstellungen den Zeitraum ein: nur das aktuelle Jahr, feste Bereiche wie 1800–2000 oder einen eigenen.
- Fang mit dem aktuellen Jahr an. Dann brauchst du nur Schritt 4, und der Doomsday ist fest.
- Danach ein Jahrhundert, dann mehrere. Lerne die Doomsdays häufiger Jahre auswendig, das spart den Schritt 3.
- Die App rechnet durchgehend mit dem gregorianischen Kalender (ab 1583).
