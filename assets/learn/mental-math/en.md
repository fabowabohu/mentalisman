# Lightning Calculation

Show-level mental arithmetic is mostly technique: you break a problem down so that you only ever hold small intermediate results in your head. Here are the key tools for each operation in the app.

## Addition

- **Left to right**, the way you say the number: 487 + 356 = 700 + 130 + 13 = 843.
- **Round and compensate:** 487 + 296 = 487 + 300 − 4 = 783.

## Subtraction

- **Compensate:** 812 − 397 = 812 − 400 + 3 = 415.
- **Complements:** 1000 − 637: take each digit to 9, the last one to 10 → 363.
- **Count up:** 523 − 478: from 478 to 500 is 22, to 523 another 23 → 45.

## Multiplication

- **Split:** 47 × 6 = 40 × 6 + 7 × 6 = 240 + 42 = 282.
- **Criss-cross (2 × 2 digits):** 23 × 41
  1. Units: 3 × 1 = 3
  2. Cross: 2 × 1 + 3 × 4 = 14 → 4, carry 1
  3. Tens: 2 × 4 + 1 = 9 → **943**
- **Near 100:** 97 × 94: distances 3 and 6. 97 − 6 = 91, 3 × 6 = 18 → **9118**.
- **Times 11 (two digits):** put the digit sum in the middle: 53 × 11 → 5 | 8 | 3 = 583.
- **Difference of squares:** 49 × 51 = 50² − 1 = 2499.

## Division

The app's divisions always come out even.

- Estimate the first digit, multiply back, continue with the remainder: 3456 ÷ 8 → 400 (remainder 256) → 30 (remainder 16) → 2 → **432**.
- **Check with digit sums:** the digit sum of the result times that of the divisor must equal (modulo 9) the digit sum of the dividend.

## Powers

- **Squares:** (a + b)² = a² + 2ab + b² → 43² = 1600 + 240 + 9 = 1849.
- **Near a round number:** 48² = (50 − 2)² = 2500 − 200 + 4 = 2304.
- **Ending in 5:** 65² → 6 × 7 = 42, followed by 25 → 4225.
- **Cubes:** (a + b)³ = a³ + 3a²b + 3ab² + b³, or simply n² × n.

## Roots

Every root task has a whole-number result, so the **last digit** and the **order of magnitude** are enough.

### Square root

**Last digit** of the square → possible last digit of the root:

| Square ends in | 0 | 1 | 4 | 5 | 6 | 9 |
|---|---|---|---|---|---|---|
| Root ends in | 0 | 1 or 9 | 2 or 8 | 5 | 4 or 6 | 3 or 7 |

Tens digit: drop the last two digits and find the largest n with n² ≤ what is left. n × (n + 1) decides between the two candidates: if what is left is smaller, take the smaller candidate.

**Example √5329:** ends in 9 → 3 or 7. 53 → 7 (49 ≤ 53). 7 × 8 = 56 > 53 → smaller candidate → **73**.

### Cube root

The last digit is **unique**:

| Cube ends in | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|---|
| Root ends in | 0 | 1 | 8 | 7 | 4 | 5 | 6 | 3 | 2 | 9 |

Leading digits: drop the last three digits and find the largest n with n³ ≤ what is left. **Example ∛148877:** ends in 7 → 3. 148 → 5 (125 ≤ 148 < 216) → **53**.

### 4th root

Last digit: if the number ends in 1 → odd root (1, 3, 7, 9). In 6 → even (2, 4, 6, 8). In 5 → 5, in 0 → 0. Leading digit: drop the last four digits and compare with the table:

| n | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|
| n⁴ | 1 | 16 | 81 | 256 | 625 | 1296 | 2401 | 4096 | 6561 |

Separate the remaining candidates by bracketing the middle. **Example ⁴√33362176:** even, 3336 → 7. Candidates 72, 74, 76, 78. 75⁴ ≈ 31.6 million is smaller, 77⁴ ≈ 35.2 million larger → **76**.

### 5th root

The easiest one: **n⁵ always ends in the same digit as n.** Leading digit: drop the last five digits and compare:

| n | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|
| n⁵ | 1 | 32 | 243 | 1024 | 3125 | 7776 | 16807 | 32768 | 59049 |

**Example ⁵√69343957:** ends in 7 → 7. 693 → 3 (243 ≤ 693 < 1024) → **37**.

## Training in the app

- Choose operations, number of digits, exponents and root types in the exercise settings.
- Practise one technique on its own until it runs automatically, and only then mix.
- Your best time is stored per setting, for example for three-digit multiplication.
