# Blitzrechnen

Kopfrechnen auf Showniveau ist vor allem Technik: Man zerlegt Aufgaben so, dass nur kleine Zwischenergebnisse im Kopf gehalten werden müssen. Hier sind die wichtigsten Werkzeuge für jede Rechenart der App.

## Addition

- **Von links nach rechts** rechnen, wie man die Zahl auch spricht: 487 + 356 = 700 + 130 + 13 = 843.
- **Runden und ausgleichen:** 487 + 296 = 487 + 300 − 4 = 783.

## Subtraktion

- **Ausgleichen:** 812 − 397 = 812 − 400 + 3 = 415.
- **Ergänzen:** 1000 − 637: jede Ziffer auf 9 ergänzen, die letzte auf 10 → 363.
- **Hochzählen:** 523 − 478: von 478 bis 500 sind 22, bis 523 noch 23 → 45.

## Multiplikation

- **Zerlegen:** 47 × 6 = 40 × 6 + 7 × 6 = 240 + 42 = 282.
- **Überkreuz (2 × 2 Stellen):** 23 × 41
  1. Einer: 3 × 1 = 3
  2. Kreuz: 2 × 1 + 3 × 4 = 14 → 4, Übertrag 1
  3. Zehner: 2 × 4 + 1 = 9 → **943**
- **Nahe 100:** 97 × 94: Abstände 3 und 6. 97 − 6 = 91, 3 × 6 = 18 → **9118**.
- **Mal 11 (zweistellig):** Summe der Ziffern in die Mitte: 53 × 11 → 5 | 8 | 3 = 583.
- **Binomisch:** 49 × 51 = 50² − 1 = 2499.

## Division

Die Aufgaben der App gehen immer glatt auf.

- Schätze die erste Ziffer, multipliziere zurück, rechne mit dem Rest weiter: 3456 ÷ 8 → 400 (Rest 256) → 30 (Rest 16) → 2 → **432**.
- **Probe mit Quersummen:** Die Quersumme des Ergebnisses mal der Quersumme des Divisors muss (modulo 9) die Quersumme des Dividenden ergeben.

## Potenzen

- **Quadrate:** (a + b)² = a² + 2ab + b² → 43² = 1600 + 240 + 9 = 1849.
- **Nahe einer runden Zahl:** 48² = (50 − 2)² = 2500 − 200 + 4 = 2304.
- **Endet auf 5:** 65² → 6 × 7 = 42, dahinter 25 → 4225.
- **Kuben:** (a + b)³ = a³ + 3a²b + 3ab² + b³ oder einfach n² × n.

## Wurzeln

Alle Wurzelaufgaben haben ein ganzzahliges Ergebnis. Deshalb reichen **letzte Ziffer** und **Größenordnung**.

### Quadratwurzel

**Letzte Ziffer** der Quadratzahl → mögliche letzte Ziffer der Wurzel:

| Quadrat endet auf | 0 | 1 | 4 | 5 | 6 | 9 |
|---|---|---|---|---|---|---|
| Wurzel endet auf | 0 | 1 oder 9 | 2 oder 8 | 5 | 4 oder 6 | 3 oder 7 |

Zehnerziffer: die letzten zwei Ziffern streichen, größtes n mit n² ≤ Rest suchen. Zwischen den zwei Kandidaten entscheidet n × (n + 1): Ist der Rest kleiner, nimm den kleineren Kandidaten.

**Beispiel √5329:** endet auf 9 → 3 oder 7. 53 → 7 (49 ≤ 53). 7 × 8 = 56 > 53 → kleinerer Kandidat → **73**.

### Kubikwurzel

Die letzte Ziffer ist **eindeutig**:

| Kubus endet auf | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|---|
| Wurzel endet auf | 0 | 1 | 8 | 7 | 4 | 5 | 6 | 3 | 2 | 9 |

Vordere Ziffern: die letzten drei Ziffern streichen, größtes n mit n³ ≤ Rest suchen. **Beispiel ∛148877:** endet auf 7 → 3. 148 → 5 (125 ≤ 148 < 216) → **53**.

### 4. Wurzel

Letzte Ziffer: endet die Zahl auf 1 → Wurzel ungerade (1, 3, 7, 9). Auf 6 → gerade (2, 4, 6, 8). Auf 5 → 5, auf 0 → 0. Vordere Ziffer: die letzten vier Ziffern streichen und mit der Tabelle vergleichen:

| n | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|
| n⁴ | 1 | 16 | 81 | 256 | 625 | 1296 | 2401 | 4096 | 6561 |

Die verbleibenden Kandidaten trennst du, indem du die Mitte einschachtelst. **Beispiel ⁴√33362176:** gerade, 3336 → 7. Kandidaten 72, 74, 76, 78. 75⁴ ≈ 31,6 Mio. ist kleiner, 77⁴ ≈ 35,2 Mio. größer → **76**.

### 5. Wurzel

Am einfachsten: **n⁵ endet immer auf dieselbe Ziffer wie n.** Vordere Ziffer: die letzten fünf Ziffern streichen und vergleichen:

| n | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|
| n⁵ | 1 | 32 | 243 | 1024 | 3125 | 7776 | 16807 | 32768 | 59049 |

**Beispiel ⁵√69343957:** endet auf 7 → 7. 693 → 3 (243 ≤ 693 < 1024) → **37**.

## Training in der App

- Wähle in den Übungseinstellungen Rechenarten, Stellenzahl, Exponenten und Wurzelarten.
- Übe eine Technik einzeln, bis sie automatisch läuft, und mische erst dann.
- Deine Bestzeit wird pro Einstellung gespeichert, zum Beispiel für dreistellige Multiplikation.
