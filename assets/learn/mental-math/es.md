# Cálculo relámpago

El cálculo mental de nivel de espectáculo es sobre todo técnica: se descompone el problema para tener en la cabeza solo resultados intermedios pequeños. Estas son las herramientas clave para cada operación de la app.

## Suma

- **De izquierda a derecha**, como se dice el número: 487 + 356 = 700 + 130 + 13 = 843.
- **Redondear y compensar:** 487 + 296 = 487 + 300 − 4 = 783.

## Resta

- **Compensar:** 812 − 397 = 812 − 400 + 3 = 415.
- **Complementos:** 1000 − 637: completa cada cifra hasta 9 y la última hasta 10 → 363.
- **Contar hacia arriba:** 523 − 478: de 478 a 500 hay 22, hasta 523 otros 23 → 45.

## Multiplicación

- **Descomponer:** 47 × 6 = 40 × 6 + 7 × 6 = 240 + 42 = 282.
- **En cruz (2 × 2 cifras):** 23 × 41
  1. Unidades: 3 × 1 = 3
  2. Cruz: 2 × 1 + 3 × 4 = 14 → 4, llevo 1
  3. Decenas: 2 × 4 + 1 = 9 → **943**
- **Cerca de 100:** 97 × 94: distancias 3 y 6. 97 − 6 = 91, 3 × 6 = 18 → **9118**.
- **Por 11 (dos cifras):** pon la suma de las cifras en medio: 53 × 11 → 5 | 8 | 3 = 583.
- **Suma por diferencia:** 49 × 51 = 50² − 1 = 2499.

## División

Las divisiones de la app siempre son exactas.

- Estima la primera cifra, multiplica de vuelta y sigue con el resto: 3456 ÷ 8 → 400 (resto 256) → 30 (resto 16) → 2 → **432**.
- **Prueba del 9:** la suma de las cifras del cociente por la del divisor debe dar (módulo 9) la del dividendo.

## Potencias

- **Cuadrados:** (a + b)² = a² + 2ab + b² → 43² = 1600 + 240 + 9 = 1849.
- **Cerca de un número redondo:** 48² = (50 − 2)² = 2500 − 200 + 4 = 2304.
- **Terminados en 5:** 65² → 6 × 7 = 42, seguido de 25 → 4225.
- **Cubos:** (a + b)³ = a³ + 3a²b + 3ab² + b³, o simplemente n² × n.

## Raíces

Todas las raíces tienen resultado entero, así que bastan la **última cifra** y el **orden de magnitud**.

### Raíz cuadrada

**Última cifra** del cuadrado → posible última cifra de la raíz:

| El cuadrado termina en | 0 | 1 | 4 | 5 | 6 | 9 |
|---|---|---|---|---|---|---|
| La raíz termina en | 0 | 1 o 9 | 2 u 8 | 5 | 4 o 6 | 3 o 7 |

Cifra de las decenas: quita las dos últimas cifras y busca el mayor n con n² ≤ lo que queda. n × (n + 1) decide entre los dos candidatos: si lo que queda es menor, toma el candidato menor.

**Ejemplo √5329:** termina en 9 → 3 o 7. 53 → 7 (49 ≤ 53). 7 × 8 = 56 > 53 → candidato menor → **73**.

### Raíz cúbica

La última cifra es **única**:

| El cubo termina en | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|---|
| La raíz termina en | 0 | 1 | 8 | 7 | 4 | 5 | 6 | 3 | 2 | 9 |

Primeras cifras: quita las tres últimas cifras y busca el mayor n con n³ ≤ lo que queda. **Ejemplo ∛148877:** termina en 7 → 3. 148 → 5 (125 ≤ 148 < 216) → **53**.

### Raíz cuarta

Última cifra: si el número termina en 1 → raíz impar (1, 3, 7, 9). En 6 → par (2, 4, 6, 8). En 5 → 5, en 0 → 0. Primera cifra: quita las cuatro últimas cifras y compara con la tabla:

| n | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|
| n⁴ | 1 | 16 | 81 | 256 | 625 | 1296 | 2401 | 4096 | 6561 |

Separa los candidatos restantes acotando el centro. **Ejemplo ⁴√33362176:** par, 3336 → 7. Candidatos 72, 74, 76, 78. 75⁴ ≈ 31,6 millones es menor, 77⁴ ≈ 35,2 millones mayor → **76**.

### Raíz quinta

La más fácil: **n⁵ termina siempre en la misma cifra que n.** Primera cifra: quita las cinco últimas cifras y compara:

| n | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|
| n⁵ | 1 | 32 | 243 | 1024 | 3125 | 7776 | 16807 | 32768 | 59049 |

**Ejemplo ⁵√69343957:** termina en 7 → 7. 693 → 3 (243 ≤ 693 < 1024) → **37**.

## Entrenamiento en la app

- Elige operaciones, número de cifras, exponentes y tipos de raíz en los ajustes del ejercicio.
- Practica una técnica por separado hasta que salga sola y solo después mézclalas.
- Tu mejor tiempo se guarda por ajuste, por ejemplo para la multiplicación de tres cifras.
