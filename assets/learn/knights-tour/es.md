# El salto del caballo

Un espectador nombra una casilla cualquiera y desde ahí llevas el caballo por **las 64 casillas** sin repetir ninguna, a ser posible de espaldas al tablero. Parece imposible, pero se basa en un único recorrido que te sabes de memoria.

## La idea básica

El caballo avanza dos casillas en línea recta y una hacia un lado. El recorrido de esta aplicación es **cerrado**: desde la última casilla, un salto más lleva a la primera. Es un círculo, y en un círculo puedes **entrar por cualquier punto**. Un solo recorrido sirve para las 64 casillas iniciales.

## El patrón L-E-P-A

Divide el tablero en cuatro cuartos de 4 × 4 casillas. Todos los cuartos tienen el mismo patrón:

| | | | |
|---|---|---|---|
| L | E | A | P |
| A | P | L | E |
| E | L | P | A |
| P | A | E | L |

Las cuatro casillas con la misma letra forman un pequeño circuito de caballo: un rombo para L y P, un cuadrado inclinado para E y A. En lugar de 64 casillas sueltas, solo memorizas 16 grupos de cuatro.

## El recorrido

- Dentro de un cuarto, visita las cuatro casillas de una letra.
- Salta **en el sentido de las agujas del reloj** al siguiente cuarto, a la misma letra.
- Tras cuatro cuartos, pasa a la siguiente letra: primero **L**, luego **E**, luego **P** y luego **A**.

L, E y A empiezan en el cuarto superior izquierdo, P empieza en el superior derecho. Tras la última A vuelves a la primera L.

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

Como lista de casillas, en grupos de cuatro:

- **L:** b6, a8, c7, d5 · f6, e8, g7, h5 · g3, h1, f2, e4 · c3, d1, b2, a4
- **E:** c5, a6, b8, d7 · f8, h7, g5, e6 · f4, h3, g1, e2 · c1, a2, b4, d3
- **P:** e5, f7, h8, g6 · h4, g2, e1, f3 · d4, c2, a1, b3 · a5, b7, d8, c6
- **A:** a7, b5, d6, c8 · e7, g8, h6, f5 · e3, g4, h2, f1 · d2, b1, a3, c4

**Ejemplo, inicio en e4:** e4 es el número 12. Sigues con 13 (c3), 14 (d1) y así hasta 64 (c4), después de 1 (b6) a 11 (f2).

## Sin recorrido memorizado: la regla de Warnsdorff

Salta siempre a la casilla que tenga **menos** saltos libres a continuación. Así despejas pronto las esquinas y los bordes. La regla suele funcionar, pero no siempre, y necesitas saber qué casillas has visitado.

## Entrenamiento en la aplicación

- La aplicación coloca el caballo en una casilla al azar. Toca el recorrido casilla a casilla.
- **Mostrar casillas visitadas** activado: las casillas se marcan y numeran. Ideal para aprender.
- **Mostrar casillas visitadas** desactivado: solo ves el caballo, como en una actuación real.
- Puedes cambiar en cualquier momento. Los mejores tiempos se guardan por separado. Si las casillas han estado visibles en algún momento, cuenta como recorrido con ayuda.
- **Deshacer jugada** te saca de un callejón sin salida. Cada jugada deshecha cuenta como error.
- Una casilla ya visitada solo cuenta como error si las casillas visitadas están ocultas. Si tocas una casilla que no está a un salto de caballo, solo recibes un aviso.
- **Ver solución** numera el recorrido de arriba desde tu casilla inicial.

## Para la actuación

Aprende primero el circuito L hasta dominarlo, luego E, P y A. Después practica la entrada por cualquier punto. En el escenario, haz que marquen cada casilla que nombras: el público ve cómo se llena el tablero.
