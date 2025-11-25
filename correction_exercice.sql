# 1. Afficher le(s) pilote(s) ayant au moins deux qualifications.
SELECT P.nom, P.prenom, COUNT(*) AS nb_qualifications
FROM Pilote P, Qualification Q
WHERE P.pilote_id = Q.pilote_id
GROUP BY P.pilote_id
HAVING COUNT(*) >= 2;
# 2. Afficher le(s) pilote(s) ayant le plus grand nombre de qualifications.
SELECT P.nom, P.prenom, COUNT(*) AS nb_qualifications
FROM Pilote P, Qualification Q
WHERE P.pilote_id = Q.pilote_id
GROUP BY P.pilote_id
ORDER BY count(*) desc
LIMIT 1;

SELECT P.nom, P.prenom, COUNT(*) AS nb_qualifications
FROM Pilote P, Qualification Q
WHERE P.pilote_id = Q.pilote_id
GROUP BY P.pilote_id
HAVING count(*) >= (
    SELECT COUNT(*) AS nb_qualifications
    FROM Pilote P, Qualification Q
    WHERE P.pilote_id = Q.pilote_id
    GROUP BY P.pilote_id
    ORDER BY count(*) desc
    LIMIT 1
    )


# 3. Afficher le(s) pilote(s) ayant le plus petit nombre de qualifications, éventuellement 0.
SELECT P.nom, P.prenom, COUNT(Q.type_id) AS nb_qualifications
FROM Pilote P
LEFT JOIN Qualification Q ON P.pilote_id = Q.pilote_id
GROUP BY P.pilote_id
HAVING COUNT(Q.type_id) <= ALL (
    SELECT COUNT(Q2.type_id)
    FROM Pilote P2
    LEFT JOIN Qualification Q2 ON P2.pilote_id = Q2.pilote_id
    GROUP BY P2.pilote_id
);
# 4. Pour chaque compagnie désignée par son nom (triée dans l’ordre alphabétique), afficher le nombre d’heures de vol moyen des pilotes.
SELECT C.nom AS compagnie_nom, ROUND(AVG(P.heures_vol) , 2) AS moyenne_heures_vol
FROM Compagnie C
JOIN ATravaillePour ATP ON C.compagnie_id = ATP.compagnie_id
JOIN Pilote P ON ATP.pilote_id = P.pilote_id
GROUP BY C.compagnie_id
ORDER BY C.nom ASC;
# 5. Afficher la compagnie ayant le plus grand nombre de places.
SELECT C.nom, SUM(TA.capacite) AS total_places
FROM Compagnie C
JOIN Avion A ON C.compagnie_id = A.compagnie_id
JOIN TypeAvion TA ON A.type_id = TA.type_id
GROUP BY C.compagnie_id
ORDER BY total_places DESC
LIMIT 1;

#6 Les noms du/des pilotes ayant travaillé pour toutes les compagnies.
SELECT P.nom, P.prenom, COUNT(ATP.compagnie_id) AS nb_compagnies
FROM Pilote P, ATravaillePour ATP
WHERE P.pilote_id = ATP.pilote_id
GROUP BY P.pilote_id
HAVING nb_compagnies = (SELECT COUNT(*) FROM Compagnie);

SELECT P.nom, P.prenom
FROM Pilote P
WHERE NOT EXISTS (
    SELECT C.compagnie_id
    FROM Compagnie C
    WHERE NOT EXISTS (
        SELECT ATP.compagnie_id
        FROM ATravaillePour ATP
        WHERE ATP.pilote_id = P.pilote_id
        AND ATP.compagnie_id = C.compagnie_id
    )
);
