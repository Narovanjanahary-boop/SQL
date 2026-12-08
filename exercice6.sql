
/*
====================================================
PROJET : GESTION DES VENTES
EXERCICE 6 - TP LSQL DAII L2
====================================================

CONTEXTE :
Cette base de donnees permet de gerer les activites
commerciales et les ventes d'une entreprise.

Elle permet de gerer les clients, les articles,
les commandes, les lignes de commande et les
vendeurs.

Elle facilite le suivi des commandes, des quantites,
des stocks et des informations des vendeurs.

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

CREATE DATABASE gestion_ventes;
USE gestion_ventes;


/* 2. CREATION DES TABLES */

CREATE TABLE client (
    id_cl INT PRIMARY KEY,
    nom VARCHAR(50),
    adresse VARCHAR(100),
    code_post VARCHAR(10),
    ville VARCHAR(50),
    tel VARCHAR(20)
);

CREATE TABLE article (
    id_art INT PRIMARY KEY,
    designation VARCHAR(100),
    prix_unit DECIMAL(10,2),
    qte_stock INT
);

CREATE TABLE vendeur (
    id_vend INT PRIMARY KEY,
    nom_vend VARCHAR(50),
    quantite INT,
    salaire DECIMAL(10,2)
);

CREATE TABLE commande (
    n_cde INT PRIMARY KEY,
    id_cl INT,
    id_vend INT,
    date_cde DATE,
    FOREIGN KEY (id_cl) REFERENCES client(id_cl),
    FOREIGN KEY (id_vend) REFERENCES vendeur(id_vend)
);

CREATE TABLE ligne_cde (
    n_cde INT,
    n_ligne INT,
    id_art INT,
    qte_cde INT,
    PRIMARY KEY (n_cde, n_ligne),
    FOREIGN KEY (n_cde) REFERENCES commande(n_cde),
    FOREIGN KEY (id_art) REFERENCES article(id_art)
);


/* 3. AFFICHAGE DES STRUCTURES */

DESC client;
DESC article;
DESC vendeur;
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
    CONCAT('Adresse',n),
    LPAD(n,5,'0'),
    CONCAT('Ville',n),
    CONCAT('03400000',LPAD(n,2,'0'))
FROM numeros;


/* 6. INSERTION DES ARTICLES */

INSERT INTO article
SELECT
    n,
    CONCAT('Article',n),
    n * 100,
    n * 10
FROM numeros;


/* 7. INSERTION DES VENDEURS */

INSERT INTO vendeur
SELECT
    n,
    CONCAT('Vendeur',n),
    n * 5,
    400000 + (n * 10000)
FROM numeros;


/* 8. INSERTION DES COMMANDES */

INSERT INTO commande
SELECT
    n,
    n,
    n,
    DATE_ADD('2026-01-01',INTERVAL n DAY)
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
SELECT * FROM article;
SELECT * FROM vendeur;
SELECT * FROM commande;
SELECT * FROM ligne_cde;


/* 11. AFFICHAGE DE QUELQUES COLONNES */

SELECT nom, ville, tel FROM client;

SELECT designation, prix_unit FROM article;

SELECT nom_vend, quantite, salaire FROM vendeur;

SELECT n_cde, date_cde FROM commande;

SELECT n_cde, id_art, qte_cde FROM ligne_cde;


/* 12. MODIFICATION DES TABLES */

ALTER TABLE client
ADD email VARCHAR(100);

ALTER TABLE article
ADD categorie VARCHAR(50);

ALTER TABLE vendeur
ADD telephone VARCHAR(20);

ALTER TABLE commande
ADD observation VARCHAR(100);

ALTER TABLE ligne_cde
ADD remise DECIMAL(5,2);


/* 13. VERIFICATION DES STRUCTURES */

DESC client;
DESC article;
DESC vendeur;
DESC commande;
DESC ligne_cde;


/* 14. VERIFICATION DES ENREGISTREMENTS */

SELECT COUNT(*) FROM client;
SELECT COUNT(*) FROM article;
SELECT COUNT(*) FROM vendeur;
SELECT COUNT(*) FROM commande;
SELECT COUNT(*) FROM ligne_cde;


/* FIN DU PROJET */
