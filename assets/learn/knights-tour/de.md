# Rösselsprung

Ein Zuschauer nennt ein beliebiges Feld, und du führst den Springer von dort über **alle 64 Felder**, ohne eines doppelt zu betreten, am besten mit dem Rücken zum Brett. Das wirkt unmöglich, beruht aber auf einer einzigen Tour, die du auswendig kannst.

## Die Grundidee

Der Springer zieht zwei Felder gerade und eines zur Seite. Die Tour in dieser App ist **geschlossen**: Vom letzten Feld kommt er mit einem Zug wieder auf das erste. Sie ist also ein Kreis, und in einen Kreis kannst du **an jeder Stelle einsteigen**. Eine Tour genügt für alle 64 Startfelder.

## Das Muster L-E-P-A

Teile das Brett in vier Viertel zu 4 × 4 Feldern. In jedem Viertel gilt dasselbe Muster:

| | | | |
|---|---|---|---|
| L | E | A | P |
| A | P | L | E |
| E | L | P | A |
| P | A | E | L |

Die vier Felder mit gleichem Buchstaben bilden jeweils eine kleine Springerrunde: L und P eine Raute, E und A ein schräges Quadrat. So musst du dir statt 64 einzelner Felder nur 16 Vierergruppen merken.

## Die Tour

- Laufe in einem Viertel alle vier Felder eines Buchstabens ab.
- Springe **im Uhrzeigersinn** ins nächste Viertel, zum selben Buchstaben.
- Nach vier Vierteln folgt der nächste Buchstabe: erst **L**, dann **E**, dann **P**, dann **A**.

L, E und A beginnen im Viertel oben links, P beginnt oben rechts. Nach dem letzten A geht es wieder zum ersten L.

| | a | b | c | d | e | f | g | h |
|---|---|---|---|---|---|---|---|---|
| **8** | 2 | 19 | 52 | 47 | 6 | 21 | 54 | 35 |
| **7** | 49 | 46 | 3 | 20 | 53 | 34 | 7 | 22 |
| **6** | 18 | 1 | 48 | 51 | 24 | 5 | 36 | 55 |
| **5** | 45 | 50 | 17 | 4 | 33 | 56 | 23 | 8 |
| **4** | 16 | 31 | 64 | 41 | 12 | 25 | 58 | 37 |
| **3** | 63 | 44 | 13 | 32 | 57 | 40 | 9 | 26 |
| **2** | 30 | 15 | 42 | 61 | 28 | 11 | 38 | 59 |
| **1** | 43 | 62 | 29 | 14 | 39 | 60 | 27 | 10 |

Als Felderliste, je Gruppe vier Felder:

- **L:** b6, a8, c7, d5 · f6, e8, g7, h5 · g3, h1, f2, e4 · c3, d1, b2, a4
- **E:** c5, a6, b8, d7 · f8, h7, g5, e6 · f4, h3, g1, e2 · c1, a2, b4, d3
- **P:** e5, f7, h8, g6 · h4, g2, e1, f3 · d4, c2, a1, b3 · a5, b7, d8, c6
- **A:** a7, b5, d6, c8 · e7, g8, h6, f5 · e3, g4, h2, f1 · d2, b1, a3, c4

**Beispiel Start e4:** e4 ist Nummer 12. Du ziehst weiter zu 13 (c3), 14 (d1) und so fort bis 64 (c4), dann 1 (b6) bis 11 (f2).

## Ohne auswendige Tour: die Warnsdorff-Regel

Ziehe immer auf das Feld, von dem aus es die **wenigsten** freien Weiterzüge gibt. So räumst du Ecken und Ränder früh ab. Die Regel führt meist, aber nicht immer zum Ziel, und du musst dafür die besuchten Felder kennen.

## Training in der App

- Die App setzt den Springer auf ein zufälliges Feld. Tippe Feld für Feld die Tour an.
- **Besuchte Felder anzeigen** an: Die Felder werden markiert und nummeriert. Gut zum Lernen.
- **Besuchte Felder anzeigen** aus: Du siehst nur den Springer. Das ist der Ernstfall.
- Du kannst jederzeit umschalten. Bestzeiten werden getrennt geführt. Waren die Felder während einer Tour einmal sichtbar, zählt sie als Tour mit Anzeige.
- **Zug zurücknehmen** hilft aus einer Sackgasse. Jeder zurückgenommene Zug zählt als Fehler.
- Ein bereits besuchtes Feld zählt nur als Fehler, wenn die besuchten Felder ausgeblendet sind. Tippst du ein Feld an, das kein Springerzug ist, gibt es nur einen Hinweis.
- **Lösung zeigen** nummeriert die Tour von oben ab deinem Startfeld.

## Für die Vorführung

Lerne zuerst die L-Runde, bis sie sitzt, dann E, P und A. Übe danach den Einstieg an beliebigen Stellen. Lass auf der Bühne jedes Feld abhaken, das du ansagst, dann sieht das Publikum, wie sich das Brett füllt.
