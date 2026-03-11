-- ============================================================
-- SCRIPT 1 : CRÉATION DU SCHÉMA DE LA BASE DE DONNÉES TIFOSI
-- Restaurant Le Tifosi - Street-Food Italien
-- ============================================================

-- Suppression et recréation de la base de données
DROP DATABASE IF EXISTS tifosi;
CREATE DATABASE tifosi
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

-- ============================================================
-- CRÉATION DE L'UTILISATEUR ET ATTRIBUTION DES DROITS
-- ============================================================

-- Suppression de l'utilisateur s'il existe déjà
DROP USER IF EXISTS 'tifosi'@'localhost';

-- Création de l'utilisateur avec mot de passe sécurisé
CREATE USER 'tifosi'@'localhost' IDENTIFIED BY 'Tifosi@2024!';

-- Attribution des droits d'administration sur la base tifosi
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';

-- Application des droits
FLUSH PRIVILEGES;

-- Sélection de la base de données
USE tifosi;

-- ============================================================
-- CRÉATION DES TABLES
-- ============================================================

-- -------------------------------------------------------------
-- Table MARQUE
-- Marques des boissons proposées au restaurant
-- -------------------------------------------------------------
CREATE TABLE marque (
    id_marque       INT             NOT NULL AUTO_INCREMENT,
    nom_marque      VARCHAR(100)    NOT NULL,
    pays_origine    VARCHAR(100)    NOT NULL DEFAULT 'Italie',
    CONSTRAINT pk_marque        PRIMARY KEY (id_marque),
    CONSTRAINT uq_marque_nom    UNIQUE (nom_marque)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Table BOISSON
-- Boissons disponibles à la carte
-- -------------------------------------------------------------
CREATE TABLE boisson (
    id_boisson      INT             NOT NULL AUTO_INCREMENT,
    nom_boisson     VARCHAR(150)    NOT NULL,
    volume_ml       INT             NOT NULL CHECK (volume_ml > 0),
    prix            DECIMAL(5,2)    NOT NULL CHECK (prix >= 0),
    id_marque       INT             NOT NULL,
    CONSTRAINT pk_boisson           PRIMARY KEY (id_boisson),
    CONSTRAINT uq_boisson_nom       UNIQUE (nom_boisson),
    CONSTRAINT fk_boisson_marque    FOREIGN KEY (id_marque)
        REFERENCES marque(id_marque)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Table INGREDIENT
-- Ingrédients utilisables dans les focaccias
-- -------------------------------------------------------------
CREATE TABLE ingredient (
    id_ingredient   INT             NOT NULL AUTO_INCREMENT,
    nom_ingredient  VARCHAR(150)    NOT NULL,
    allergene       TINYINT(1)      NOT NULL DEFAULT 0,
    CONSTRAINT pk_ingredient        PRIMARY KEY (id_ingredient),
    CONSTRAINT uq_ingredient_nom    UNIQUE (nom_ingredient)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Table FOCACCIA
-- Focaccias proposées à la carte
-- -------------------------------------------------------------
CREATE TABLE focaccia (
    id_focaccia     INT             NOT NULL AUTO_INCREMENT,
    nom_focaccia    VARCHAR(150)    NOT NULL,
    prix            DECIMAL(5,2)    NOT NULL CHECK (prix >= 0),
    description     TEXT,
    disponible      TINYINT(1)      NOT NULL DEFAULT 1,
    CONSTRAINT pk_focaccia          PRIMARY KEY (id_focaccia),
    CONSTRAINT uq_focaccia_nom      UNIQUE (nom_focaccia)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Table de liaison FOCACCIA_INGREDIENT (relation N:N)
-- Association entre les focaccias et leurs ingrédients
-- -------------------------------------------------------------
CREATE TABLE focaccia_ingredient (
    id_focaccia     INT     NOT NULL,
    id_ingredient   INT     NOT NULL,
    CONSTRAINT pk_focaccia_ingredient
        PRIMARY KEY (id_focaccia, id_ingredient),
    CONSTRAINT fk_fi_focaccia
        FOREIGN KEY (id_focaccia)
        REFERENCES focaccia(id_focaccia)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_fi_ingredient
        FOREIGN KEY (id_ingredient)
        REFERENCES ingredient(id_ingredient)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- FIN DU SCRIPT DE CRÉATION DU SCHÉMA
-- ============================================================
