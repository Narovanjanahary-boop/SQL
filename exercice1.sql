
/*
====================================================
PROJET : GESTION HOSPITALIERE
EXERCICE 1 - TP LSQL DAII L2
====================================================

CONTEXTE :
Ce projet consiste a concevoir une base de donnees
pour la gestion d'un etablissement hospitalier.

Elle permet de gerer les informations des malades,
les chirurgiens, l'occupation des lits et les
interventions chirurgicales effectuees.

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

CREATE DATABASE gestion_hopital;
USE gestion_hopital;


/* 2. CREATION DES TABLES */

CREATE TABLE malade (
    code_mal INT PRIMARY KEY,
    nom VARCHAR(50),
    prenom VARCHAR(50),
    adresse VARCHAR(100),
    tel VARCHAR(20)
);

CREATE TABLE chirurg (
    code_ch INT PRIMARY KEY,
    nom VARCHAR(50),
    specialite VARCHAR(100)
);

CREATE TABLE occupe (
    code_mal INT,
    date_deb DATE,
    date_fin DATE,
    num_lit INT,
    PRIMARY KEY (code_mal, date_deb),
    FOREIGN KEY (code_mal) REFERENCES malade(code_mal)
);

CREATE TABLE opere (
    code_ch INT,
    code_mal INT,
    date_op DATE,
    nature VARCHAR(100),
    heure TIME,
    PRIMARY KEY (code_ch, code_mal, date_op),
    FOREIGN KEY (code_ch) REFERENCES chirurg(code_ch),
    FOREIGN KEY (code_mal) REFERENCES malade(code_mal)
);


/* 3. AFFICHAGE DES STRUCTURES */

DESC malade;
DESC chirurg;
DESC occupe;
DESC opere;


/* 4. CREATION D'UNE TABLE TEMPORAIRE POUR
      GENERER LES 25 ENREGISTREMENTS */

CREATE TEMPORARY TABLE numeros (
    n INT PRIMARY KEY
);

INSERT INTO numeros VALUES
(1),(2),(3),(4),(5),
(6),(7),(8),(9),(10),
(11),(12),(13),(14),(15),
(16),(17),(18),(19),(20),
(21),(22),(23),(24),(25);


/* 5. INSERTION DES 25 MALADES */

INSERT INTO malade
SELECT
    n,
    CONCAT('Nom',n),
    CONCAT('Prenom',n),
    CONCAT('Adresse',n),
    CONCAT('03400000',LPAD(n,2,'0'))
FROM numeros;


/* 6. INSERTION DES 25 CHIRURGIENS */

INSERT INTO chirurg
SELECT
    n,
    CONCAT('Chirurgien',n),
    CASE
        WHEN MOD(n,3)=0 THEN 'Cardiologie'
        WHEN MOD(n,3)=1 THEN 'Orthopedie'
        ELSE 'Neurologie'
    END
FROM numeros;


/* 7. INSERTION DES 25 OCCUPATIONS */

INSERT INTO occupe
SELECT
    n,
    DATE_ADD('2026-01-01',INTERVAL n DAY),
    DATE_ADD('2026-01-05',INTERVAL n DAY),
    n
FROM numeros;


/* 8. INSERTION DES 25 OPERATIONS */

INSERT INTO opere
SELECT
    n,
    n,
    DATE_ADD('2026-02-01',INTERVAL n DAY),
    CONCAT('Operation',n),
    '09:00:00'
FROM numeros;


/* 9. AFFICHAGE DE TOUTES LES DONNEES */

SELECT * FROM malade;
SELECT * FROM chirurg;
SELECT * FROM occupe;
SELECT * FROM opere;


/* 10. AFFICHAGE DE QUELQUES COLONNES */

SELECT nom, prenom FROM malade;

SELECT nom, specialite FROM chirurg;

SELECT code_mal, num_lit FROM occupe;

SELECT code_ch, nature, heure FROM opere;


/* 11. MODIFICATION DES TABLES */

ALTER TABLE malade
ADD email VARCHAR(100);

ALTER TABLE chirurg
ADD telephone VARCHAR(20);

ALTER TABLE occupe
ADD observation VARCHAR(100);

ALTER TABLE opere
ADD cout DECIMAL(10,2);


/* 12. VERIFICATION DES STRUCTURES MODIFIEES */

DESC malade;
DESC chirurg;
DESC occupe;
DESC opere;


/* 13. VERIFICATION DU NOMBRE D'ENREGISTREMENTS */

SELECT COUNT(*) AS total_malades FROM malade;

SELECT COUNT(*) AS total_chirurgiens FROM chirurg;

SELECT COUNT(*) AS total_occupations FROM occupe;

SELECT COUNT(*) AS total_operations FROM opere;


/* FIN DU PROJET */
