# The Knight's Tour

A spectator names any square, and from there you guide the knight across **all 64 squares** without landing on any of them twice, ideally with your back to the board. It looks impossible, but it rests on a single tour that you know by heart.

## The basic idea

The knight moves two squares straight and one to the side. The tour in this app is **closed**: from the last square, one more move leads back to the first. It is a circle, and you can **enter a circle anywhere**. One tour covers all 64 starting squares.

## The L-E-P-A pattern

Divide the board into four quarters of 4 × 4 squares. Every quarter has the same pattern:

| | | | |
|---|---|---|---|
| L | E | A | P |
| A | P | L | E |
| E | L | P | A |
| P | A | E | L |

The four squares sharing a letter form a small knight's circuit: a diamond for L and P, a tilted square for E and A. Instead of 64 single squares you only memorise 16 groups of four.

## The tour

- Within a quarter, visit all four squares of one letter.
- Jump **clockwise** to the next quarter, to the same letter.
- After four quarters, move on to the next letter: first **L**, then **E**, then **P**, then **A**.

L, E and A begin in the top left quarter, P begins top right. After the last A you are back at the first L.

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

As a list of squares, in groups of four:

- **L:** b6, a8, c7, d5 · f6, e8, g7, h5 · g3, h1, f2, e4 · c3, d1, b2, a4
- **E:** c5, a6, b8, d7 · f8, h7, g5, e6 · f4, h3, g1, e2 · c1, a2, b4, d3
- **P:** e5, f7, h8, g6 · h4, g2, e1, f3 · d4, c2, a1, b3 · a5, b7, d8, c6
- **A:** a7, b5, d6, c8 · e7, g8, h6, f5 · e3, g4, h2, f1 · d2, b1, a3, c4

**Example, starting on e4:** e4 is number 12. Continue with 13 (c3), 14 (d1) and so on up to 64 (c4), then 1 (b6) to 11 (f2).

## Without a memorised tour: Warnsdorff's rule

Always move to the square that has the **fewest** free onward moves. This clears corners and edges early. The rule usually works, but not always, and you need to know which squares you have visited.

## Training in the app

- The app places the knight on a random square. Tap your way through the tour square by square.
- **Show visited squares** on: squares are marked and numbered. Good for learning.
- **Show visited squares** off: you only see the knight. This is the real thing.
- You can switch at any time. Best times are kept separately. If the squares were visible at any point of a tour, it counts as a tour with display.
- **Take back move** gets you out of a dead end. Every move taken back counts as an error.
- A square you have already visited only counts as an error while visited squares are hidden. Tapping a square that is not a knight's move away just gives you a hint.
- **Show solution** numbers the tour above from your starting square.

## For the performance

Learn the L circuit first until it is solid, then E, P and A. After that, practise entering at any point. On stage, have every square you call ticked off, so the audience sees the board fill up.
