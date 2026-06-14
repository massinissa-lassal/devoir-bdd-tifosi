-- =============================================================================
-- SCRIPT 2 : PEUPLEMENT DES DONNÉES DE TEST
-- =============================================================================
USE tifosi;

-- 1. INSERTION DES MARQUES
INSERT INTO marque (id_marque, nom_marque) VALUES
(1, 'Coca-cola'),
(2, 'Cristalline'),
(3, 'Monster'),
(4, 'Pepsico');

-- 2. INSERTION DES BOISSONS
INSERT INTO boisson (id_boisson, nom_boisson, id_marque) VALUES
(1, 'Coca-cola zéro', 1),
(2, 'Coca-cola original', 1),
(3, 'Fanta citron', 1),
(4, 'Fanta orange', 1),
(5, 'Capri-sun', 1),
(6, 'Pepsi', 4),
(7, 'Pepsi Max Zéro', 4),
(8, 'Lipton zéro citron', 4),
(9, 'Lipton Peach', 4),
(10, 'Monster energy ultra gold', 3),
(11, 'Monster energy ultra blue', 3),
(12, 'Eau de source', 2);

-- 3. INSERTION DES INGRÉDIENTS (25 extraits de ton image)
INSERT INTO ingredient (id_ingredient, nom_ingredient) VALUES
(1, 'Ail'), (2, 'Ananas'), (3, 'Artichaut'), (4, 'Bacon'), (5, 'Base Tomate'),
(6, 'Base crème'), (7, 'Champignon'), (8, 'Chèvre'), (9, 'Cresson'), (10, 'Emmental'),
(11, 'Gorgonzola'), (12, 'Jambon cuit'), (13, 'Jambon fumé'), (14, 'Œuf'), (15, 'Oignon'),
(16, 'Olive noire'), (17, 'Olive verte'), (18, 'Parmesan'), (19, 'Piment'), (20, 'Poivre'),
(21, 'Pomme de terre'), (22, 'Raclette'), (23, 'Salami'), (24, 'Tomate cerise'), (25, 'Mozarella');

-- 4. INSERTION DES FOCACCIAS (Exemples pour le test)
INSERT INTO focaccia (id_focaccia, nom_focaccia, prix_focaccia) VALUES
(1, 'Raclaccia', 10.50),
(2, 'Gorgonzolaccia', 9.50),
(3, 'Classica', 8.00);

-- 5. LIAISON FOCACCIAS / INGRÉDIENTS
-- La Raclaccia (id 1) contient de la raclette, des pommes de terre, du jambon fumé (pas d'ail, pas de champignon)
INSERT INTO focaccia_contenir_ingredient (id_focaccia, id_ingredient) VALUES
(1, 22), (1, 21), (1, 13), (1, 20),
-- La Gorgonzolaccia (id 2) contient du gorgonzola, de l'ail et des champignons
(2, 11), (2, 1), (2, 7),
-- La Classica (id 3) contient base tomate, jambon cuit, emmental
(3, 5), (3, 12), (3, 10);