
/*
====================================================
PROJET : GESTION DES BOISSONS ET DES BUVEURS
EXERCICE 3 - TP LSQL DAII L2
====================================================

CONTEXTE :
Cette base de donnees permet de gerer les boissons
et leurs consommateurs.

Elle permet d'enregistrer les boissons, leurs
origines, leurs dates de fabrication, leurs
concentrations ainsi que les informations des
buveurs et les quantites consommees.

OBJECTIFS :
- Creer la base de donnees.
- Creer les tables.
- Inserer 25 enregistrements dans chaque table.
- Afficher les structures et les donnees.
- Afficher quelques colonnes.
- Ajouter une colonne dans chaque table.

====================================================
*/

/* 1. CREATION DE LA BASE DE DONNEES */

CREATE DATABASE gestion_boissons;
USE gestion_boissons;


/* 2. CREATION DES TABLES */

CREATE TABLE boisson (
    n_bois INT PRIMARY KEY,
    origine VARCHAR(50),
    date_fab DATE,
    concentration DECIMAL(5,2)
);

CREATE TABLE buveur (
    n_buv INT PRIMARY KEY,
    nom VARCHAR(50),
    adresse VARCHAR(100)
);

CREATE TABLE bus (
    n_buv INT,
    n_bois INT,
    quantite DECIMAL(10,2),
    PRIMARY KEY (n_buv, n_bois),
    FOREIGN KEY (n_buv) REFERENCES buveur(n_buv),
    FOREIGN KEY (n_bois) REFERENCES boisson(n_bois)
);


/* 3. AFFICHAGE DES STRUCTURES */

DESC boisson;
DESC buveur;
DESC bus;


/* 4. CREATION DES 25 NUMEROS */

CREATE TEMPORARY TABLE numeros (
    n INT PRIMARY KEY
);

INSERT INTO numeros VALUES
(1),(2),(3),(4),(5),
(6),(7),(8),(9),(10),
(11),(12),(13),(14),(15),
(16),(17),(18),(19),(20),
(21),(22),(23),(24),(25);


/* 5. INSERTION DES BOISSONS */

INSERT INTO boisson
SELECT
    n,
    CASE
        WHEN MOD(n,3)=0 THEN 'Madagascar'
        WHEN MOD(n,3)=1 THEN 'France'
        ELSE 'Bresil'
    END,
    DATE_ADD('2026-01-01',INTERVAL n DAY),
    n * 1.5
FROM numeros;


/* 6. INSERTION DES BUVEURS */

INSERT INTO buveur
SELECT
    n,
    CONCAT('Buveur',n),
    CONCAT('Adresse',n)
FROM numeros;


/* 7. INSERTION DES CONSOMMATIONS */

INSERT INTO bus
SELECT
    n,
    n,
    n * 0.5
FROM numeros;


/* 8. AFFICHAGE DE TOUTES LES DONNEES */

SELECT * FROM boisson;
SELECT * FROM buveur;
SELECT * FROM bus;


/* 9. AFFICHAGE DE QUELQUES COLONNES */

SELECT origine, date_fab FROM boisson;

SELECT nom, adresse FROM buveur;

SELECT n_buv, quantite FROM bus;


/* 10. MODIFICATION DES TABLES */

ALTER TABLE boisson
ADD nom_commercial VARCHAR(50);

ALTER TABLE buveur
ADD telephone VARCHAR(20);

ALTER TABLE bus
ADD date_consommation DATE;


/* 11. VERIFICATION DES STRUCTURES */

DESC boisson;
DESC buveur;
DESC bus;


/* 12. VERIFICATION DES ENREGISTREMENTS */

SELECT COUNT(*) FROM boisson;
SELECT COUNT(*) FROM buveur;
SELECT COUNT(*) FROM bus;


/* FIN DU PROJET */
