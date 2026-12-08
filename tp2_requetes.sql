tp2_requetes.sql
USE tp_villes;

-- 1. Villes dont la population est supérieure à 1,5 million d'habitants, classées par population décroissante
SELECT ville_nom, ville_population_2012
FROM villes_france_free
WHERE ville_population_2012 > 1500000
ORDER BY ville_population_2012 DESC;

-- 2. Villes d'une superficie supérieure ou égale à 1 000 km² (avec jointure sur departement)
SELECT v.ville_nom, v.ville_surface, d.departement_nom
FROM villes_france_free v
LEFT JOIN departement d ON v.ville_departement = d.departement_code
WHERE v.ville_surface >= 1000
ORDER BY v.ville_surface DESC;

-- 3. Villes dont le nom commence par "SAINT-"
SELECT ville_nom, ville_departement, ville_code_postal
FROM villes_france_free
WHERE ville_nom LIKE 'SAINT-%'
ORDER BY ville_nom;

-- 4. Nombre de villes par département, trié par ordre décroissant
SELECT d.departement_code, d.departement_nom, COUNT(v.ville_id) AS nb_villes
FROM departement d
LEFT JOIN villes_france_free v ON d.departement_code = v.ville_departement
GROUP BY d.departement_code, d.departement_nom
ORDER BY nb_villes DESC;

-- 5. Les 10 départements ayant la plus grande superficie totale (somme de la surface des villes)
SELECT d.departement_code, d.departement_nom, SUM(v.ville_surface) AS superficie_totale
FROM departement d
JOIN villes_france_free v ON d.departement_code = v.ville_departement
GROUP BY d.departement_code, d.departement_nom
ORDER BY superficie_totale DESC
LIMIT 10;

-- 6. Les départements d'outre-mer (codes départementaux commençant par '97')
SELECT departement_code, departement_nom
FROM departement
WHERE departement_code LIKE '97%'
ORDER BY departement_code;

-- 7. Nombre de villes par département en ne gardant que ceux qui ont au moins 500 villes
SELECT d.departement_code, d.departement_nom, COUNT(v.ville_id) AS nb_villes
FROM departement d
JOIN villes_france_free v ON d.departement_code = v.ville_departement
GROUP BY d.departement_code, d.departement_nom
HAVING COUNT(v.ville_id) >= 500
ORDER BY nb_villes DESC;

-- 8. Villes dont la population en 2012 est supérieure à la population moyenne de toutes les villes
SELECT ville_nom, ville_departement, ville_population_2012
FROM villes_france_free
WHERE ville_population_2012 > (
    SELECT AVG(ville_population_2012)
    FROM villes_france_free
)
ORDER BY ville_population_2012 DESC;

-- 9. Villes dont le nom est partagé par plusieurs communes (homonymes), triées par nombre d'occurrences
SELECT ville_nom, COUNT(*) AS nb_occurrences
FROM villes_france_free
GROUP BY ville_nom
HAVING COUNT(*) > 1
ORDER BY nb_occurrences DESC, ville_nom;

-- 10. Moyenne de la population 2012 par département pour les départements dont la moyenne dépasse 10 000 habitants
SELECT d.departement_code, d.departement_nom, AVG(v.ville_population_2012) AS pop_moyenne_2012
FROM departement d
JOIN villes_france_free v ON d.departement_code = v.ville_departement
GROUP BY d.departement_code, d.departement_nom
HAVING AVG(v.ville_population_2012) > 10000
ORDER BY pop_moyenne_2012 DESC;

-- 11. Mise à jour : remplacer "SAINT-" par "Saint-" dans ville_nom
-- (Astuce : exécutez d'abord un SELECT pour vérifier, puis l'UPDATE, et vous pouvez recharger donnees.sql si besoin)
UPDATE villes_france_free
SET ville_nom = REPLACE(ville_nom, 'SAINT-', 'Saint-')
WHERE ville_nom LIKE 'SAINT-%';