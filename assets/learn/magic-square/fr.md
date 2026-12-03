# Carré magique

Un spectateur annonce un nombre quelconque et, en quelques secondes, vous remplissez un carré dont **chaque ligne, chaque colonne et les deux diagonales** donnent exactement cette somme. On croit à du calcul éclair, mais tout repose sur un modèle que vous connaissez par cœur.

## Le principe

Dans chaque modèle, certaines cases sont fixes et les autres dépendent de la somme visée **S**. Les cases variables sont placées de sorte qu'il y en ait **exactement une** dans chaque ligne, chaque colonne et chaque diagonale. Pour chaque taille, il suffit donc de retenir les nombres fixes et quelques soustractions simples.

## 4 × 4 – le classique

Calculez une fois **S − 21**. Les quatre cases variables sont S−21, S−20, S−19 et S−18.

| | | | |
|---|---|---|---|
| S−20 | 1 | 12 | 7 |
| 11 | 8 | S−21 | 2 |
| 5 | 10 | 3 | S−18 |
| 4 | S−19 | 6 | 9 |

**Exemple S = 50 :** S−21 = 29, donc 29, 30, 31, 32.

| | | | |
|---|---|---|---|
| 30 | 1 | 12 | 7 |
| 11 | 8 | 29 | 2 |
| 5 | 10 | 3 | 32 |
| 4 | 31 | 6 | 9 |

À partir de S = 34, tous les nombres sont différents et positifs. C'est aussi la plus petite somme que l'application propose en 4 × 4.

**Aide-mémoire :** apprenez le modèle ligne par ligne et récitez-le à voix haute jusqu'à ce qu'il soit acquis. Les cases variables se trouvent en haut à gauche, ligne 2 colonne 3, ligne 3 à droite et en bas colonne 2.

## 3 × 3

Un carré 3 × 3 à nombres entiers différents n'existe que si S est divisible par 3. Le centre vaut alors toujours **m = S ÷ 3**, et chaque autre case vaut m plus ou moins un petit nombre :

| | | |
|---|---|---|
| m+1 | m−4 | m+3 |
| m+2 | m | m−2 |
| m−3 | m+4 | m−1 |

**Exemple S = 60 :** m = 20 → 21, 16, 23 / 22, 20, 18 / 17, 24, 19. La plus petite somme possible est 15 (m = 5).

## 5 × 5

Même principe qu'en 4 × 4 : 20 nombres fixes (1 à 20) et cinq cases variables **S−44 à S−40**.

| | | | | |
|---|---|---|---|---|
| 4 | 15 | S−44 | 7 | 18 |
| 10 | 16 | 2 | 13 | S−41 |
| 11 | S−43 | 8 | 19 | 5 |
| 17 | 3 | 14 | S−40 | 6 |
| S−42 | 9 | 20 | 1 | 12 |

La plus petite somme est 65. Alors S−44 = 21 et le carré contient exactement les nombres de 1 à 25.

## Entraînement dans l'application

- Choisissez la taille et l'intervalle de sommes dans les réglages de l'exercice.
- L'application vérifie toutes les lignes, toutes les colonnes et les deux diagonales. Chaque nombre ne peut apparaître qu'une fois et doit valoir au moins 1.
- Il existe de nombreuses solutions correctes : l'application n'en montre aucune et vérifie seulement la vôtre.
- Objectif : remplir le modèle sans erreur ni hésitation. Suivez votre temps par carré dans les statistiques.

## En spectacle

Faites annoncer le nombre, calculez les cases variables de tête et remplissez le carré **non pas** ligne par ligne, mais dans un ordre apparemment aléatoire. Terminez en montrant que les diagonales fonctionnent aussi : c'est ce qui impressionne le plus.
