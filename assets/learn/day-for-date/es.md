# A Day for Any Date

Un espectador dice una fecha y tú nombras al instante el día de la semana. El método más conocido es el **método Doomsday** de John Conway. Solo usa números pequeños y se hace por completo de cabeza.

## Los días como números

| Dom | Lun | Mar | Mié | Jue | Vie | Sáb |
|---|---|---|---|---|---|---|
| 0 | 1 | 2 | 3 | 4 | 5 | 6 |

Siempre se calcula «módulo 7»: puedes quitar múltiplos de 7 en cualquier momento.

## 1. Los doomsdays de un año

Cada año, ciertos días fáciles de recordar caen en **el mismo** día de la semana, el «doomsday» del año:

- 4/4, 6/6, 8/8, 10/10, 12/12 (meses pares, día = mes)
- 9/5 y 5/9, 11/7 y 7/11 (regla: «trabajo de 9 a 5 en el 7-Eleven»)
- el último día de febrero (28, o 29 en años bisiestos) y por tanto también el 14 de marzo
- el 3 de enero (el 4 de enero en años bisiestos)

## 2. El día ancla del siglo

| Siglo | 1600 | 1700 | 1800 | 1900 | 2000 | 2100 |
|---|---|---|---|---|---|---|
| Ancla | mar (2) | dom (0) | vie (5) | mié (3) | mar (2) | dom (0) |

La secuencia mar – dom – vie – mié se repite cada 400 años.

## 3. El doomsday del año

Para las dos últimas cifras **y** del año:

1. a = y ÷ 12 (parte entera)
2. b = resto de y ÷ 12
3. c = b ÷ 4 (parte entera)
4. Doomsday = ancla + a + b + c (módulo 7)

**Ejemplo 2026:** y = 26 → a = 2, b = 2, c = 0 → 2 + 2 + 2 + 0 = 6 → **sábado**.

## 4. Del doomsday a la fecha

Toma el doomsday más cercano del mismo mes y cuenta la diferencia en días (módulo 7).

**Ejemplo 3 de diciembre de 2026:** el doomsday de diciembre es el 12/12 = sábado. El día 3 está 9 días antes, 9 ≡ 2 → sábado − 2 = **jueves**.

**Ejemplo 20 de julio de 1969 (llegada a la Luna):** ancla 1900 = mié (3). y = 69 → a = 5, b = 9, c = 2 → 3 + 5 + 9 + 2 = 19 ≡ 5 → viernes. El doomsday de julio es el 11/7, el 20 está 9 días después → viernes + 2 = **domingo**.

## Años bisiestos

Un año es bisiesto si es divisible por 4, excepto los siglos completos que no son divisibles por 400 (1900 no, 2000 sí). Solo afecta a enero y febrero (ver los doomsdays arriba).

## Entrenamiento en la app

- Ajusta el periodo en los ajustes del ejercicio: solo el año actual, rangos fijos como 1800–2000 o uno propio.
- Empieza con el año actual: solo necesitas el paso 4 y el doomsday no cambia.
- Después un siglo, luego varios. Aprende de memoria los doomsdays de los años frecuentes para saltarte el paso 3.
- La app usa siempre el calendario gregoriano (desde 1583).
