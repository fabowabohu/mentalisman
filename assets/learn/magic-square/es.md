# Cuadrado mágico

Un espectador dice un número cualquiera y en segundos rellenas un cuadrado en el que **cada fila, cada columna y las dos diagonales** suman exactamente ese número. Parece cálculo relámpago, pero se basa en una plantilla que te sabes de memoria.

## La idea básica

En cada plantilla algunas casillas son fijas y las demás dependen de la suma objetivo **S**. Las casillas variables están colocadas de forma que haya **exactamente una** en cada fila, cada columna y cada diagonal. Así, para cada tamaño solo tienes que recordar los números fijos y unas pocas restas sencillas.

## 4 × 4 – el clásico

Calcula una vez **S − 21**. Las cuatro casillas variables son S−21, S−20, S−19 y S−18.

| | | | |
|---|---|---|---|
| S−20 | 1 | 12 | 7 |
| 11 | 8 | S−21 | 2 |
| 5 | 10 | 3 | S−18 |
| 4 | S−19 | 6 | 9 |

**Ejemplo S = 50:** S−21 = 29, es decir 29, 30, 31, 32.

| | | | |
|---|---|---|---|
| 30 | 1 | 12 | 7 |
| 11 | 8 | 29 | 2 |
| 5 | 10 | 3 | 32 |
| 4 | 31 | 6 | 9 |

A partir de S = 34 todos los números son distintos y positivos. Es también la suma más pequeña que propone la app para 4 × 4.

**Truco para memorizar:** aprende la plantilla fila a fila y recítala en voz alta hasta que la domines. Las casillas variables están arriba a la izquierda, fila 2 columna 3, fila 3 a la derecha y abajo en la columna 2.

## 3 × 3

Un cuadrado de 3 × 3 con números enteros distintos solo existe si S es divisible por 3. El centro es siempre **m = S ÷ 3** y cada una de las demás casillas es m más o menos un número pequeño:

| | | |
|---|---|---|
| m+1 | m−4 | m+3 |
| m+2 | m | m−2 |
| m−3 | m+4 | m−1 |

**Ejemplo S = 60:** m = 20 → 21, 16, 23 / 22, 20, 18 / 17, 24, 19. La suma más pequeña posible es 15 (m = 5).

## 5 × 5

El mismo principio que en 4 × 4: 20 números fijos (1–20) y cinco casillas variables **S−44 a S−40**.

| | | | | |
|---|---|---|---|---|
| 4 | 15 | S−44 | 7 | 18 |
| 10 | 16 | 2 | 13 | S−41 |
| 11 | S−43 | 8 | 19 | 5 |
| 17 | 3 | 14 | S−40 | 6 |
| S−42 | 9 | 20 | 1 | 12 |

La suma más pequeña es 65. Entonces S−44 = 21 y el cuadrado contiene exactamente los números del 1 al 25.

## Entrenamiento en la app

- Elige el tamaño y el rango de sumas en los ajustes del ejercicio.
- La app comprueba todas las filas, columnas y las dos diagonales. Cada número puede aparecer solo una vez y debe ser al menos 1.
- Hay muchas soluciones correctas, por eso la app no muestra ninguna y solo comprueba la tuya.
- Objetivo: rellenar la plantilla sin errores ni dudas. Fíjate en tu tiempo por cuadrado en las estadísticas.

## En la actuación

Pide el número, calcula de cabeza las casillas variables y rellena el cuadrado **no** fila a fila, sino en un orden aparentemente aleatorio. Termina mostrando que también las diagonales cuadran: es lo que más impresiona.
