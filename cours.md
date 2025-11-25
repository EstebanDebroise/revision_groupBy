
## Rôle du GROUP BY

Le but du GROUP BY est principalement de pouvoir **regrouper des informations par catégorie**, ne plus voir les données comme un ensemble mais comme plusieurs sous-ensembles en fonction du type.

---

## Exemple concret

Je vais prendre en exemple un cas concret que j'ai eu à effectuer durant un stage : on a une table mesures avec comme colonnes :

```uml
class mesures {
  time (1) : datetime
  nom_camion (1) : varchar
  type_carburant : varchar
  oxyde_azote : float
  consomation_carburant : float
}
```

je peux vouloir faire :
* une liste des différents carburants utilisés
* une liste des camions
* une moyenne de la consommation de carburant


Tout cela est possible sans GROUP BY, on fait des requêtes sur **l'ensemble des éléments**. 


Mais essayer de connaître :
* quel est le camion qui consomme le plus en moyenne
* quel est le type de carburant qui émet le plus d'oxyde d'azote


Sans GROUP BY c'est impossible (normalement vous pouvez essayer si vous voulez)

## 🧠 Conclusion

GROUP BY permet donc de :

* regrouper des lignes par catégorie ;
* effectuer des calculs par groupe ;
* comparer ces groupes entre eux ;
* produire des analyses impossibles sans cette étape.

basiquement, le GROUP BY va donc permettre de regrouper par catégorie pour pouvoir faire des comparaisons ou des traitements plus poussés.

## HAVING

C'est tout simplement pour pouvoir faire des restrictions sur les groupes. Par exemple, si je veux que les camions dont la consommation est supérieure à 30 L/100 figurent dans le résultat, on ajoute une **clause HAVING**.