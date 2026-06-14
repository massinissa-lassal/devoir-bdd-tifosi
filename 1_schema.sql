-- =============================================================================
-- SCRIPT 1 : CRÉATION DU SCHÉMA DE LA BASE DE DONNÉES "TIFOSI"
-- =============================================================================

-- 1. NETTOYAGE ET CRÉATION DE LA BASE
DROP DATABASE IF EXISTS tifosi;
CREATE DATABASE tifosi CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 2. SÉCURITÉ : CRÉATION DE L'UTILISATEUR ADMINISTRATEUR
CREATE USER IF NOT EXISTS 'tifosi'@'localhost' IDENTIFIED BY 'MotDePasseTifosi2026!';
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';
FLUSH PRIVILEGES;

USE tifosi;

-- 3. CRÉATION DES TABLES STRUCTURELLES

-- Table : MARQUE
CREATE TABLE marque (
    id_marque INT AUTO_INCREMENT,
    nom_marque VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_marque)
) ENGINE=InnoDB;

-- Table : BOISSON (Relation 1:N avec Marque)
CREATE TABLE boisson (
    id_boisson INT AUTO_INCREMENT,
    nom_boisson VARCHAR(50) NOT NULL,
    id_marque INT NOT NULL,
    PRIMARY KEY (id_boisson),
    CONSTRAINT fk_boisson_marque FOREIGN KEY (id_marque) REFERENCES marque(id_marque) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Table : INGREDIENT
CREATE TABLE ingredient (
    id_ingredient INT AUTO_INCREMENT,
    nom_ingredient VARCHAR(50) NOT NULL UNIQUE,
    PRIMARY KEY (id_ingredient)
) ENGINE=InnoDB;

-- Table : FOCACCIA
CREATE TABLE focaccia (
    id_focaccia INT AUTO_INCREMENT,
    nom_focaccia VARCHAR(50) NOT NULL,
    prix_focaccia DECIMAL(5,2) NOT NULL,
    PRIMARY KEY (id_focaccia)
) ENGINE=InnoDB;

-- Table de liaison : CONTENIR (Relation N:M entre Focaccia et Ingredient)
CREATE TABLE focaccia_contenir_ingredient (
    id_focaccia INT NOT NULL,
    id_ingredient INT NOT NULL,
    PRIMARY KEY (id_focaccia, id_ingredient),
    CONSTRAINT fk_contenir_focaccia FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia) ON DELETE CASCADE,
    CONSTRAINT fk_contenir_ingredient FOREIGN KEY (id_ingredient) REFERENCES ingredient(id_ingredient) ON DELETE CASCADE
) ENGINE=InnoDB;