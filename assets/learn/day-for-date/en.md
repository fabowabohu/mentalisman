# A Day for Any Date

A spectator names a date and you instantly name the weekday. The best-known method is John Conway's **Doomsday method**. It only uses small numbers and works entirely in your head.

## Weekdays as numbers

| Sun | Mon | Tue | Wed | Thu | Fri | Sat |
|---|---|---|---|---|---|---|
| 0 | 1 | 2 | 3 | 4 | 5 | 6 |

Everything is calculated "modulo 7": you may drop multiples of 7 at any time.

## 1. The doomsdays of a year

In every year certain easy-to-remember days fall on **the same** weekday, the year's "doomsday":

- 4/4, 6/6, 8/8, 10/10, 12/12 (even months, day = month)
- 9/5 and 5/9, 11/7 and 7/11 (mnemonic: "I work 9 to 5 at the 7-Eleven")
- the last day of February (28th, in leap years 29th) and therefore also 14 March
- 3 January (in leap years 4 January)

The pairs work in both the day/month and the month/day reading.

## 2. The century anchor

| Century | 1600 | 1700 | 1800 | 1900 | 2000 | 2100 |
|---|---|---|---|---|---|---|
| Anchor | Tue (2) | Sun (0) | Fri (5) | Wed (3) | Tue (2) | Sun (0) |

The pattern Tue – Sun – Fri – Wed repeats every 400 years.

## 3. The year's doomsday

For the last two digits **y** of the year:

1. a = y ÷ 12 (whole number)
2. b = remainder of y ÷ 12
3. c = b ÷ 4 (whole number)
4. Doomsday = anchor + a + b + c (modulo 7)

**Example 2026:** y = 26 → a = 2, b = 2, c = 0 → 2 + 2 + 2 + 0 = 6 → **Saturday**.

## 4. From doomsday to the date

Take the nearest doomsday in the same month and count the difference in days (modulo 7).

**Example 3 December 2026:** the December doomsday is 12/12 = Saturday. The 3rd is 9 days earlier, 9 ≡ 2 → Saturday − 2 = **Thursday**.

**Example 20 July 1969 (moon landing):** anchor 1900 = Wed (3). y = 69 → a = 5, b = 9, c = 2 → 3 + 5 + 9 + 2 = 19 ≡ 5 → Friday. The July doomsday is 11 July, the 20th is 9 days later → Friday + 2 = **Sunday**.

## Leap years

A year is a leap year if it is divisible by 4, except full centuries not divisible by 400 (1900 no, 2000 yes). This only affects January and February (see the doomsdays above).

## Training in the app

- Set the date range in the exercise settings: the current year only, fixed ranges such as 1800–2000, or your own.
- Start with the current year. Then you only need step 4 and the doomsday stays fixed.
- Then one century, then several. Learn the doomsdays of common years by heart to skip step 3.
- The app always uses the Gregorian calendar (from 1583).
