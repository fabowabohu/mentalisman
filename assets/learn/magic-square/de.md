# Magisches Quadrat

Ein Zuschauer nennt eine beliebige Zahl, und du füllst in Sekunden ein Quadrat, in dem **jede Zeile, jede Spalte und beide Diagonalen** genau diese Summe ergeben. Das wirkt wie Rechenkunst, beruht aber auf einer Schablone, die du auswendig kannst.

## Die Grundidee

In jeder Schablone sind einige Felder fest, die übrigen hängen von der Zielsumme **S** ab. Die variablen Felder sind so verteilt, dass in jeder Zeile, jeder Spalte und jeder Diagonale **genau eines** liegt. Deshalb musst du dir pro Größe nur die festen Zahlen und ein paar einfache Subtraktionen merken.

## 4 × 4 – der Klassiker

Rechne einmal **S − 21**. Die vier variablen Felder sind S−21, S−20, S−19 und S−18.

| | | | |
|---|---|---|---|
| S−20 | 1 | 12 | 7 |
| 11 | 8 | S−21 | 2 |
| 5 | 10 | 3 | S−18 |
| 4 | S−19 | 6 | 9 |

**Beispiel S = 50:** S−21 = 29, also 29, 30, 31, 32.

| | | | |
|---|---|---|---|
| 30 | 1 | 12 | 7 |
| 11 | 8 | 29 | 2 |
| 5 | 10 | 3 | 32 |
| 4 | 31 | 6 | 9 |

Ab S = 34 sind alle Zahlen verschieden und positiv. Das ist auch die kleinste Summe, die die App für 4 × 4 vorgibt.

**Merkhilfe:** Präge dir die Schablone zeilenweise ein und sage sie laut auf, bis sie sitzt. Die variablen Felder liegen auf den Positionen oben links, Zeile 2 Spalte 3, Zeile 3 rechts und unten Spalte 2.

## 3 × 3

Ein 3 × 3-Quadrat mit verschiedenen ganzen Zahlen gibt es nur, wenn S durch 3 teilbar ist. Die Mitte ist dann immer **m = S ÷ 3**, alle anderen Felder sind m plus oder minus eine kleine Zahl:

| | | |
|---|---|---|
| m+1 | m−4 | m+3 |
| m+2 | m | m−2 |
| m−3 | m+4 | m−1 |

**Beispiel S = 60:** m = 20 → 21, 16, 23 / 22, 20, 18 / 17, 24, 19. Die kleinste mögliche Summe ist 15 (m = 5).

## 5 × 5

Gleiches Prinzip wie bei 4 × 4: 20 feste Zahlen (1–20) und fünf variable Felder **S−44 bis S−40**.

| | | | | |
|---|---|---|---|---|
| 4 | 15 | S−44 | 7 | 18 |
| 10 | 16 | 2 | 13 | S−41 |
| 11 | S−43 | 8 | 19 | 5 |
| 17 | 3 | 14 | S−40 | 6 |
| S−42 | 9 | 20 | 1 | 12 |

Die kleinste Summe ist 65. Dann ist S−44 = 21, und das Quadrat enthält genau die Zahlen 1 bis 25.

## Training in der App

- Wähle Größe und Summenbereich in den Übungseinstellungen.
- Die App prüft alle Zeilen, Spalten und beide Diagonalen. Jede Zahl darf nur einmal vorkommen und muss mindestens 1 sein.
- Es gibt viele richtige Lösungen. Deshalb zeigt die App keine Lösung an, sondern prüft nur deine.
- Ziel: die Schablone fehlerfrei und ohne Zögern ausfüllen. Achte auf die Zeit pro Quadrat in der Statistik.

## Für die Vorführung

Lass dir die Zahl nennen, rechne die variablen Felder im Kopf und fülle das Quadrat **nicht** zeilenweise, sondern in scheinbar zufälliger Reihenfolge. Am Ende zeigst du, dass auch die Diagonalen stimmen. Das macht den größten Eindruck.
