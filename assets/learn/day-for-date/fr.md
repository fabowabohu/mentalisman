# A Day for Any Date

Un spectateur donne une date et vous annoncez aussitôt le jour de la semaine. La méthode la plus connue est la **méthode Doomsday** de John Conway. Elle n'utilise que de petits nombres et se fait entièrement de tête.

## Les jours en nombres

| Dim | Lun | Mar | Mer | Jeu | Ven | Sam |
|---|---|---|---|---|---|---|
| 0 | 1 | 2 | 3 | 4 | 5 | 6 |

On calcule toujours « modulo 7 » : on peut supprimer les multiples de 7 à tout moment.

## 1. Les doomsdays d'une année

Chaque année, certains jours faciles à retenir tombent **le même** jour de la semaine, le « doomsday » de l'année :

- 4/4, 6/6, 8/8, 10/10, 12/12 (mois pairs, jour = mois)
- 9/5 et 5/9, 11/7 et 7/11 (moyen mnémotechnique : « je travaille de 9 à 5 au 7-Eleven »)
- le dernier jour de février (28, ou 29 les années bissextiles) et donc aussi le 14 mars
- le 3 janvier (le 4 janvier les années bissextiles)

## 2. Le jour d'ancrage du siècle

| Siècle | 1600 | 1700 | 1800 | 1900 | 2000 | 2100 |
|---|---|---|---|---|---|---|
| Ancrage | mar (2) | dim (0) | ven (5) | mer (3) | mar (2) | dim (0) |

La suite mar – dim – ven – mer se répète tous les 400 ans.

## 3. Le doomsday de l'année

Pour les deux derniers chiffres **y** de l'année :

1. a = y ÷ 12 (partie entière)
2. b = reste de y ÷ 12
3. c = b ÷ 4 (partie entière)
4. Doomsday = ancrage + a + b + c (modulo 7)

**Exemple 2026 :** y = 26 → a = 2, b = 2, c = 0 → 2 + 2 + 2 + 0 = 6 → **samedi**.

## 4. Du doomsday à la date

Prenez le doomsday le plus proche dans le même mois et comptez l'écart en jours (modulo 7).

**Exemple 3 décembre 2026 :** le doomsday de décembre est le 12/12 = samedi. Le 3 est 9 jours plus tôt, 9 ≡ 2 → samedi − 2 = **jeudi**.

**Exemple 20 juillet 1969 (premiers pas sur la Lune) :** ancrage 1900 = mer (3). y = 69 → a = 5, b = 9, c = 2 → 3 + 5 + 9 + 2 = 19 ≡ 5 → vendredi. Le doomsday de juillet est le 11/7, le 20 est 9 jours plus tard → vendredi + 2 = **dimanche**.

## Années bissextiles

Une année est bissextile si elle est divisible par 4, sauf les siècles entiers non divisibles par 400 (1900 non, 2000 oui). Cela ne concerne que janvier et février (voir les doomsdays plus haut).

## Entraînement dans l'application

- Réglez la période dans les réglages de l'exercice : l'année en cours seulement, des intervalles fixes comme 1800–2000, ou le vôtre.
- Commencez par l'année en cours : seule l'étape 4 est nécessaire et le doomsday reste fixe.
- Puis un siècle, puis plusieurs. Apprenez par cœur les doomsdays des années fréquentes pour sauter l'étape 3.
- L'application utilise toujours le calendrier grégorien (à partir de 1583).
