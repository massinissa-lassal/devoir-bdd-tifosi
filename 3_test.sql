-- =============================================================================
-- SCRIPT 3 : EXÉCUTION ET VÉRIFICATION DES 10 REQUÊTES
-- =============================================================================
USE tifosi;

-- 1. Afficher la liste des noms des focaccias par ordre alphabétique croissant
-- Résultat attendu : Classica, Gorgonzolaccia, Raclaccia
SELECT nom_focaccia FROM focaccia ORDER BY nom_focaccia ASC;

-- 2. Afficher le nombre total d'ingrédients
-- Résultat attendu : 25
SELECT COUNT(*) AS total_ingredients FROM ingredient;

-- 3. Afficher le prix moyen des focaccias
-- Résultat attendu : 9.33
SELECT AVG(prix_focaccia) AS prix_moyen FROM focaccia;

-- 4. Afficher la liste des boissons avec leur marque, triée par nom de boisson
-- Résultat attendu : Liste des 12 boissons avec le nom de leur marque associée
SELECT b.nom_boisson, m.nom_marque 
FROM boisson b 
JOIN marque m ON b.id_marque = m.id_marque 
ORDER BY b.nom_boisson ASC;

-- 5. Afficher la liste des ingrédients pour une Raclaccia
-- Résultat attendu : Raclette, Pomme de terre, Jambon fumé, Poivre
SELECT i.nom_ingredient 
FROM ingredient i
JOIN focaccia_contenir_ingredient fci ON i.id_ingredient = fci.id_ingredient
JOIN focaccia f ON fci.id_focaccia = f.id_focaccia
WHERE f.nom_focaccia = 'Raclaccia';

-- 6. Afficher le nom et le nombre d'ingrédients pour chaque focaccia
-- Résultat attendu : Raclaccia (4), Gorgonzolaccia (3), Classica (3)
SELECT f.nom_focaccia, COUNT(fci.id_ingredient) AS nb_ingredients
FROM focaccia f
LEFT JOIN focaccia_contenir_ingredient fci ON f.id_focaccia = fci.id_focaccia
GROUP BY f.id_focaccia;

-- 7. Afficher le nom de la focaccia qui a le plus d'ingrédients
-- Résultat attendu : Raclaccia
SELECT f.nom_focaccia
FROM focaccia f
JOIN focaccia_contenir_ingredient fci ON f.id_focaccia = fci.id_focaccia
GROUP BY f.id_focaccia
ORDER BY COUNT(fci.id_ingredient) DESC
LIMIT 1;

-- 8. Afficher la liste des focaccia qui contiennent de l'ail
-- Résultat attendu : Gorgonzolaccia
SELECT f.nom_focaccia 
FROM focaccia f
JOIN focaccia_contenir_ingredient fci ON f.id_focaccia = fci.id_focaccia
JOIN ingredient i ON fci.id_ingredient = i.id_ingredient
WHERE i.nom_ingredient = 'Ail';

-- 9. Afficher la liste des ingrédients inutilisés
-- Résultat attendu : Liste des ingrédients qui ne sont associés à aucune focaccia (ex: Ananas, Artichaut...)
SELECT i.nom_ingredient 
FROM ingredient i
LEFT JOIN focaccia_contenir_ingredient fci ON i.id_ingredient = fci.id_ingredient
WHERE fci.id_focaccia IS NULL;

-- 10. Afficher la liste des focaccia qui n'ont pas de champignons
-- Résultat attendu : Raclaccia, Classica
SELECT nom_focaccia 
FROM focaccia 
WHERE id_focaccia NOT IN (
    SELECT fci.id_focaccia 
    FROM focaccia_contenir_ingredient fci
    JOIN ingredient i ON fci.id_ingredient = i.id_ingredient
    WHERE i.nom_ingredient = 'Champignon'
);