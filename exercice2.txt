
/*
====================================================
PROJET : GESTION COMMERCIALE
EXERCICE 2 - TP LSQL DAII L2
====================================================

CONTEXTE :
Ce projet consiste a concevoir une base de donnees
pour la gestion des activites commerciales d'une
entreprise.

Elle permet de gerer les clients, les articles,
les fournisseurs, les commandes et les lignes
de commande.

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

CREATE DATABASE gestion_commerciale;
USE gestion_commerciale;


/* 2. CREATION DES TABLES */

CREATE TABLE client (
    n_cl INT PRIMARY KEY,
    nom_cl VARCHAR(50),
    adresse_cl VARCHAR(100)
);

CREATE TABLE fournisseur (
    n_four INT PRIMARY KEY,
    nom_four VARCHAR(50),
    adresse_four VARCHAR(100)
);

CREATE TABLE article (
    n_art INT PRIMARY KEY,
    nom_art VARCHAR(50),
    prix_achat_art DECIMAL(10,2),
    prix_vente_art DECIMAL(10,2),
    poids_art DECIMAL(10,2),
    coul_art VARCHAR(30)
);

CREATE TABLE commande (
    n_cde INT PRIMARY KEY,
    n_cl INT,
    date_cde DATE,
    n_four INT,
    FOREIGN KEY (n_cl) REFERENCES client(n_cl),
    FOREIGN KEY (n_four) REFERENCES fournisseur(n_four)
);

CREATE TABLE ligne_cde (
    n_cde INT,
    n_ligne INT,
    n_art INT,
    qte_cde INT,
    PRIMARY KEY (n_cde, n_ligne),
    FOREIGN KEY (n_cde) REFERENCES commande(n_cde),
    FOREIGN KEY (n_art) REFERENCES article(n_art)
);


/* 3. AFFICHAGE DES STRUCTURES */

DESC client;
DESC fournisseur;
DESC article;
DESC commande;
DESC ligne_cde;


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


/* 5. INSERTION DES CLIENTS */

INSERT INTO client
SELECT
    n,
    CONCAT('Client',n),
    CONCAT('Adresse',n)
FROM numeros;


/* 6. INSERTION DES FOURNISSEURS */

INSERT INTO fournisseur
SELECT
    n,
    CONCAT('Fournisseur',n),
    CONCAT('AdresseF',n)
FROM numeros;


/* 7. INSERTION DES ARTICLES */

INSERT INTO article
SELECT
    n,
    CONCAT('Article',n),
    n * 100,
    n * 150,
    n * 0.5,
    CASE
        WHEN MOD(n,3)=0 THEN 'Rouge'
        WHEN MOD(n,3)=1 THEN 'Bleu'
        ELSE 'Vert'
    END
FROM numeros;


/* 8. INSERTION DES COMMANDES */

INSERT INTO commande
SELECT
    n,
    n,
    DATE_ADD('2026-01-01',INTERVAL n DAY),
    n
FROM numeros;


/* 9. INSERTION DES LIGNES DE COMMANDE */

INSERT INTO ligne_cde
SELECT
    n,
    1,
    n,
    n * 2
FROM numeros;


/* 10. AFFICHAGE DE TOUTES LES DONNEES */

SELECT * FROM client;
SELECT * FROM fournisseur;
SELECT * FROM article;
SELECT * FROM commande;
SELECT * FROM ligne_cde;


/* 11. AFFICHAGE DE QUELQUES COLONNES */

SELECT nom_cl, adresse_cl FROM client;

SELECT nom_four, adresse_four FROM fournisseur;

SELECT nom_art, prix_vente_art FROM article;

SELECT n_cde, date_cde FROM commande;

SELECT n_art, qte_cde FROM ligne_cde;


/* 12. MODIFICATION DES TABLES */

ALTER TABLE client
ADD tel VARCHAR(20);

ALTER TABLE fournisseur
ADD telephone VARCHAR(20);

ALTER TABLE article
ADD stock INT;

ALTER TABLE commande
ADD observation VARCHAR(100);

ALTER TABLE ligne_cde
ADD remise DECIMAL(5,2);


/* 13. VERIFICATION DES STRUCTURES */

DESC client;
DESC fournisseur;
DESC article;
DESC commande;
DESC ligne_cde;


/* 14. VERIFICATION DES ENREGISTREMENTS */

SELECT COUNT(*) FROM client;
SELECT COUNT(*) FROM fournisseur;
SELECT COUNT(*) FROM article;
SELECT COUNT(*) FROM commande;
SELECT COUNT(*) FROM ligne_cde;


/* FIN DU PROJET */
