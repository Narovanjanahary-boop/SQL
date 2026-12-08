
/*
====================================================
PROJET : GESTION DU TRANSPORT FERROVIAIRE
EXERCICE 4 - TP LSQL DAII L2
====================================================

CONTEXTE :
Cette base de donnees permet de gerer les activites
d'une entreprise de transport ferroviaire.

Elle concerne le transport des marchandises,
les gares, les reseaux, les lignes ferroviaires,
les trafics, les trains et les wagons.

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

CREATE DATABASE gestion_ferroviaire;
USE gestion_ferroviaire;


/* 2. CREATION DES TABLES */

CREATE TABLE wagon (
    n_wagon INT PRIMARY KEY,
    type_wagon VARCHAR(50),
    poids_vide DECIMAL(10,2),
    capacite DECIMAL(10,2),
    etat VARCHAR(30),
    gare VARCHAR(50)
);

CREATE TABLE ligne (
    n_ligne INT,
    rang INT,
    gare VARCHAR(50),
    PRIMARY KEY (n_ligne, rang)
);

CREATE TABLE train (
    n_train INT PRIMARY KEY,
    n_wagon INT,
    FOREIGN KEY (n_wagon) REFERENCES wagon(n_wagon)
);

CREATE TABLE reseau (
    gare_origine VARCHAR(50),
    gare_destination VARCHAR(50),
    gare_suivante VARCHAR(50),
    n_ligne INT,
    PRIMARY KEY (
        gare_origine,
        gare_destination,
        gare_suivante,
        n_ligne
    )
);

CREATE TABLE trafic (
    n_train INT,
    n_ligne INT,
    jour VARCHAR(20),
    PRIMARY KEY (n_train, n_ligne, jour),
    FOREIGN KEY (n_train) REFERENCES train(n_train),
    FOREIGN KEY (n_ligne) REFERENCES ligne(n_ligne)
);

CREATE TABLE transport (
    client VARCHAR(50),
    gare_origine VARCHAR(50),
    gare_destination VARCHAR(50),
    n_wagon INT,
    type_marchandise VARCHAR(50),
    poids_marchandise DECIMAL(10,2),
    date_chargement DATE,
    PRIMARY KEY (client, date_chargement),
    FOREIGN KEY (n_wagon) REFERENCES wagon(n_wagon)
);


/* 3. AFFICHAGE DES STRUCTURES */

DESC wagon;
DESC ligne;
DESC train;
DESC reseau;
DESC trafic;
DESC transport;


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


/* 5. INSERTION DES WAGONS */

INSERT INTO wagon
SELECT
    n,
    CASE
        WHEN MOD(n,2)=0 THEN 'Marchandise'
        ELSE 'Citerne'
    END,
    n * 500,
    n * 1000,
    'Disponible',
    CONCAT('Gare',n)
FROM numeros;


/* 6. INSERTION DES LIGNES */

INSERT INTO ligne
SELECT
    n,
    1,
    CONCAT('Gare',n)
FROM numeros;


/* 7. INSERTION DES TRAINS */

INSERT INTO train
SELECT
    n,
    n
FROM numeros;


/* 8. INSERTION DES RESEAUX */

INSERT INTO reseau
SELECT
    CONCAT('Gare',n),
    CONCAT('Gare',n+1),
    CONCAT('Gare',n+2),
    n
FROM numeros;


/* 9. INSERTION DES TRAFICS */

INSERT INTO trafic
SELECT
    n,
    n,
    CASE
        WHEN MOD(n,7)=0 THEN 'Dimanche'
        WHEN MOD(n,7)=1 THEN 'Lundi'
        WHEN MOD(n,7)=2 THEN 'Mardi'
        WHEN MOD(n,7)=3 THEN 'Mercredi'
        WHEN MOD(n,7)=4 THEN 'Jeudi'
        WHEN MOD(n,7)=5 THEN 'Vendredi'
        ELSE 'Samedi'
    END
FROM numeros;


/* 10. INSERTION DES TRANSPORTS */

INSERT INTO transport
SELECT
    CONCAT('Client',n),
    CONCAT('Gare',n),
    CONCAT('Gare',n+1),
    n,
    CASE
        WHEN MOD(n,2)=0 THEN 'Materiaux'
        ELSE 'Produits agricoles'
    END,
    n * 100,
    DATE_ADD('2026-01-01',INTERVAL n DAY)
FROM numeros;


/* 11. AFFICHAGE DE TOUTES LES DONNEES */

SELECT * FROM wagon;
SELECT * FROM ligne;
SELECT * FROM train;
SELECT * FROM reseau;
SELECT * FROM trafic;
SELECT * FROM transport;


/* 12. AFFICHAGE DE QUELQUES COLONNES */

SELECT n_wagon, type_wagon, capacite FROM wagon;

SELECT n_ligne, rang, gare FROM ligne;

SELECT n_train, n_wagon FROM train;

SELECT gare_origine, gare_destination FROM reseau;

SELECT n_train, jour FROM trafic;

SELECT client, type_marchandise, poids_marchandise
FROM transport;


/* 13. MODIFICATION DES TABLES */

ALTER TABLE wagon
ADD date_maintenance DATE;

ALTER TABLE ligne
ADD distance_km DECIMAL(10,2);

ALTER TABLE train
ADD marque VARCHAR(50);

ALTER TABLE reseau
ADD longueur_km DECIMAL(10,2);

ALTER TABLE trafic
ADD observation VARCHAR(100);

ALTER TABLE transport
ADD prix_transport DECIMAL(10,2);


/* 14. VERIFICATION DES STRUCTURES */

DESC wagon;
DESC ligne;
DESC train;
DESC reseau;
DESC trafic;
DESC transport;


/* 15. VERIFICATION DES ENREGISTREMENTS */

SELECT COUNT(*) FROM wagon;
SELECT COUNT(*) FROM ligne;
SELECT COUNT(*) FROM train;
SELECT COUNT(*) FROM reseau;
SELECT COUNT(*) FROM trafic;
SELECT COUNT(*) FROM transport;


/* FIN DU PROJET */
