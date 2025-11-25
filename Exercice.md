## Quelques exercices

Pour essayer de mieux comprendre les GROUP BY, autant faire des exercices. J'ai récupéré les TP de ma 1re année de BUT (https://math-ridard.fr/iut-depuis-2016/iut-1-exploitation-dune-base-de-donnees-tp/) et recréé un script de création de tables pour poser ces questions. Les questions permettent d'aller de la requête la plus basique du GROUP BY à l'utilisation de sous-requêtes pour résoudre des requêtes "complexes".

Le script de création des tables est le fichier `scripte_creat.sql`. Il suffit de lancer le script dans MariaDB ou MySQL.

Une correction des exercices se trouve dans le fichier `correction_exercice.sql`.

Voici les questions :

1. Afficher le(s) pilote(s) ayant au moins deux qualifications.
2. Afficher le(s) pilote(s) ayant le plus grand nombre de qualifications.
3. Afficher le(s) pilote(s) ayant le plus petit nombre de qualifications, éventuellement 0.
4. Pour chaque compagnie désignée par son nom (triée dans l’ordre alphabétique), afficher le nombre d’heures de vol moyen des pilotes.
5. Afficher la compagnie ayant le plus grand nombre de places.
6. Les noms du/des pilotes ayant travaillé pour toutes les compagnies.