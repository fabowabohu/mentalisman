# Calcul éclair

Le calcul mental de niveau spectacle est surtout une question de technique : on décompose le problème pour ne garder en tête que de petits résultats intermédiaires. Voici les outils essentiels pour chaque opération de l'application.

## Addition

- **De gauche à droite**, comme on prononce le nombre : 487 + 356 = 700 + 130 + 13 = 843.
- **Arrondir et compenser :** 487 + 296 = 487 + 300 − 4 = 783.

## Soustraction

- **Compenser :** 812 − 397 = 812 − 400 + 3 = 415.
- **Compléments :** 1000 − 637 : compléter chaque chiffre à 9, le dernier à 10 → 363.
- **Compter en montant :** 523 − 478 : de 478 à 500 il y a 22, jusqu'à 523 encore 23 → 45.

## Multiplication

- **Décomposer :** 47 × 6 = 40 × 6 + 7 × 6 = 240 + 42 = 282.
- **En croix (2 × 2 chiffres) :** 23 × 41
  1. Unités : 3 × 1 = 3
  2. Croix : 2 × 1 + 3 × 4 = 14 → 4, retenue 1
  3. Dizaines : 2 × 4 + 1 = 9 → **943**
- **Près de 100 :** 97 × 94 : écarts 3 et 6. 97 − 6 = 91, 3 × 6 = 18 → **9118**.
- **Fois 11 (deux chiffres) :** placer la somme des chiffres au milieu : 53 × 11 → 5 | 8 | 3 = 583.
- **Identité remarquable :** 49 × 51 = 50² − 1 = 2499.

## Division

Les divisions de l'application tombent toujours juste.

- Estimer le premier chiffre, multiplier en retour, continuer avec le reste : 3456 ÷ 8 → 400 (reste 256) → 30 (reste 16) → 2 → **432**.
- **Preuve par 9 :** la somme des chiffres du quotient multipliée par celle du diviseur doit donner (modulo 9) celle du dividende.

## Puissances

- **Carrés :** (a + b)² = a² + 2ab + b² → 43² = 1600 + 240 + 9 = 1849.
- **Près d'un nombre rond :** 48² = (50 − 2)² = 2500 − 200 + 4 = 2304.
- **Terminé par 5 :** 65² → 6 × 7 = 42, suivi de 25 → 4225.
- **Cubes :** (a + b)³ = a³ + 3a²b + 3ab² + b³, ou simplement n² × n.

## Racines

Toutes les racines ont un résultat entier : le **dernier chiffre** et l'**ordre de grandeur** suffisent.

### Racine carrée

**Dernier chiffre** du carré → dernier chiffre possible de la racine :

| Le carré finit par | 0 | 1 | 4 | 5 | 6 | 9 |
|---|---|---|---|---|---|---|
| La racine finit par | 0 | 1 ou 9 | 2 ou 8 | 5 | 4 ou 6 | 3 ou 7 |

Chiffre des dizaines : retirer les deux derniers chiffres et chercher le plus grand n tel que n² ≤ reste. n × (n + 1) départage les deux candidats : si le reste est plus petit, prendre le plus petit candidat.

**Exemple √5329 :** finit par 9 → 3 ou 7. 53 → 7 (49 ≤ 53). 7 × 8 = 56 > 53 → plus petit candidat → **73**.

### Racine cubique

Le dernier chiffre est **unique** :

| Le cube finit par | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|---|
| La racine finit par | 0 | 1 | 8 | 7 | 4 | 5 | 6 | 3 | 2 | 9 |

Premiers chiffres : retirer les trois derniers chiffres et chercher le plus grand n tel que n³ ≤ reste. **Exemple ∛148877 :** finit par 7 → 3. 148 → 5 (125 ≤ 148 < 216) → **53**.

### Racine 4e

Dernier chiffre : si le nombre finit par 1 → racine impaire (1, 3, 7, 9). Par 6 → paire (2, 4, 6, 8). Par 5 → 5, par 0 → 0. Premier chiffre : retirer les quatre derniers chiffres et comparer au tableau :

| n | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|
| n⁴ | 1 | 16 | 81 | 256 | 625 | 1296 | 2401 | 4096 | 6561 |

Départagez les candidats restants en encadrant le milieu. **Exemple ⁴√33362176 :** pair, 3336 → 7. Candidats 72, 74, 76, 78. 75⁴ ≈ 31,6 millions est plus petit, 77⁴ ≈ 35,2 millions plus grand → **76**.

### Racine 5e

La plus simple : **n⁵ finit toujours par le même chiffre que n.** Premier chiffre : retirer les cinq derniers chiffres et comparer :

| n | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|
| n⁵ | 1 | 32 | 243 | 1024 | 3125 | 7776 | 16807 | 32768 | 59049 |

**Exemple ⁵√69343957 :** finit par 7 → 7. 693 → 3 (243 ≤ 693 < 1024) → **37**.

## Entraînement dans l'application

- Choisissez les opérations, le nombre de chiffres, les exposants et les types de racines dans les réglages de l'exercice.
- Entraînez une technique isolément jusqu'à ce qu'elle devienne automatique, et mélangez seulement ensuite.
- Votre meilleur temps est enregistré pour chaque réglage, par exemple pour la multiplication à trois chiffres.
