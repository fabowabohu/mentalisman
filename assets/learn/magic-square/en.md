# Magic Square

A spectator names any number, and within seconds you fill a square in which **every row, every column and both diagonals** add up to exactly that number. It looks like lightning arithmetic, but it rests on a template you know by heart.

## The basic idea

In every template some cells are fixed and the others depend on the target sum **S**. The variable cells are placed so that **exactly one** of them lies in each row, each column and each diagonal. So for each size you only need to remember the fixed numbers and a few simple subtractions.

## 4 × 4 – the classic

Work out **S − 21** once. The four variable cells are S−21, S−20, S−19 and S−18.

| | | | |
|---|---|---|---|
| S−20 | 1 | 12 | 7 |
| 11 | 8 | S−21 | 2 |
| 5 | 10 | 3 | S−18 |
| 4 | S−19 | 6 | 9 |

**Example S = 50:** S−21 = 29, so 29, 30, 31, 32.

| | | | |
|---|---|---|---|
| 30 | 1 | 12 | 7 |
| 11 | 8 | 29 | 2 |
| 5 | 10 | 3 | 32 |
| 4 | 31 | 6 | 9 |

From S = 34 on, all numbers are different and positive. That is also the smallest sum the app sets for 4 × 4.

**Memory aid:** learn the template row by row and say it out loud until it sticks. The variable cells sit top left, row 2 column 3, row 3 right and bottom row column 2.

## 3 × 3

A 3 × 3 square with different whole numbers only exists if S is divisible by 3. The centre is then always **m = S ÷ 3**, and every other cell is m plus or minus a small number:

| | | |
|---|---|---|
| m+1 | m−4 | m+3 |
| m+2 | m | m−2 |
| m−3 | m+4 | m−1 |

**Example S = 60:** m = 20 → 21, 16, 23 / 22, 20, 18 / 17, 24, 19. The smallest possible sum is 15 (m = 5).

## 5 × 5

Same principle as 4 × 4: 20 fixed numbers (1–20) and five variable cells **S−44 to S−40**.

| | | | | |
|---|---|---|---|---|
| 4 | 15 | S−44 | 7 | 18 |
| 10 | 16 | 2 | 13 | S−41 |
| 11 | S−43 | 8 | 19 | 5 |
| 17 | 3 | 14 | S−40 | 6 |
| S−42 | 9 | 20 | 1 | 12 |

The smallest sum is 65. Then S−44 = 21 and the square holds exactly the numbers 1 to 25.

## Training in the app

- Choose size and sum range in the exercise settings.
- The app checks all rows, columns and both diagonals. Each number may appear only once and must be at least 1.
- There are many correct solutions, so the app shows none and only checks yours.
- Goal: fill in the template without mistakes or hesitation. Watch your time per square in the statistics.

## In performance

Ask for the number, work out the variable cells in your head and fill the square **not** row by row but in a seemingly random order. Finish by showing that the diagonals work too. That is what impresses most.
