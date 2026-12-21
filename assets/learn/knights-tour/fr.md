# La course du cavalier

Un spectateur nomme une case, et de là vous guidez le cavalier sur **les 64 cases** sans jamais passer deux fois sur la même, idéalement le dos tourné à l'échiquier. Cela paraît impossible, mais tout repose sur un seul parcours appris par cœur.

## L'idée de base

Le cavalier avance de deux cases tout droit et d'une case sur le côté. Le parcours de cette application est **fermé** : de la dernière case, un saut ramène à la première. C'est un cercle, et on peut **entrer dans un cercle n'importe où**. Un seul parcours suffit pour les 64 cases de départ.

## Le motif L-E-P-A

Divisez l'échiquier en quatre quarts de 4 × 4 cases. Chaque quart suit le même motif :

| | | | |
|---|---|---|---|
| L | E | A | P |
| A | P | L | E |
| E | L | P | A |
| P | A | E | L |

Les quatre cases d'une même lettre forment un petit circuit de cavalier : un losange pour L et P, un carré incliné pour E et A. Au lieu de 64 cases, vous ne retenez que 16 groupes de quatre.

## Le parcours

- Dans un quart, visitez les quatre cases d'une lettre.
- Sautez **dans le sens des aiguilles d'une montre** vers le quart suivant, sur la même lettre.
- Après quatre quarts, passez à la lettre suivante : d'abord **L**, puis **E**, puis **P**, puis **A**.

L, E et A commencent dans le quart en haut à gauche, P commence en haut à droite. Après le dernier A, vous revenez au premier L.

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

Sous forme de liste, par groupes de quatre cases :

- **L :** b6, a8, c7, d5 · f6, e8, g7, h5 · g3, h1, f2, e4 · c3, d1, b2, a4
- **E :** c5, a6, b8, d7 · f8, h7, g5, e6 · f4, h3, g1, e2 · c1, a2, b4, d3
- **P :** e5, f7, h8, g6 · h4, g2, e1, f3 · d4, c2, a1, b3 · a5, b7, d8, c6
- **A :** a7, b5, d6, c8 · e7, g8, h6, f5 · e3, g4, h2, f1 · d2, b1, a3, c4

**Exemple, départ e4 :** e4 porte le numéro 12. Continuez avec 13 (c3), 14 (d1) et ainsi de suite jusqu'à 64 (c4), puis de 1 (b6) à 11 (f2).

## Sans parcours appris : la règle de Warnsdorff

Allez toujours sur la case qui offre le **moins** de sauts libres ensuite. Vous videz ainsi tôt les coins et les bords. La règle réussit souvent, mais pas toujours, et il faut connaître les cases déjà visitées.

## L'entraînement dans l'application

- L'application place le cavalier sur une case au hasard. Touchez les cases du parcours une à une.
- **Afficher les cases visitées** activé : les cases sont marquées et numérotées. Idéal pour apprendre.
- **Afficher les cases visitées** désactivé : vous ne voyez que le cavalier, comme en conditions réelles.
- Vous pouvez changer à tout moment. Les meilleurs temps sont séparés. Si les cases ont été visibles à un moment du parcours, il compte comme parcours avec affichage.
- **Annuler le coup** vous sort d'une impasse. Chaque coup annulé compte comme une erreur.
- Une case déjà visitée ne compte comme erreur que si les cases visitées sont masquées. Si la case touchée n'est pas à un saut de cavalier, vous recevez seulement une indication.
- **Voir la solution** numérote le parcours ci-dessus depuis votre case de départ.

## Pour la représentation

Apprenez d'abord le circuit L jusqu'à le maîtriser, puis E, P et A. Exercez-vous ensuite à entrer à n'importe quel endroit. Sur scène, faites cocher chaque case annoncée : le public voit l'échiquier se remplir.
