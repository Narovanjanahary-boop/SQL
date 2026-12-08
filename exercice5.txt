
/*
====================================================
PROJET : GESTION UNIVERSITAIRE
EXERCICE 5 - TP LSQL DAII L2
====================================================

CONTEXTE :
Cette base de donnees permet de gerer les activites
d'un etablissement universitaire.

Elle permet de gerer les etudiants, les enseignants,
les facultes, les affectations aux groupes et les
emplois du temps des enseignants.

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

CREATE DATABASE gestion_universitaire;
USE gestion_universitaire;


/* 2. CREATION DES TABLES */

CREATE TABLE faculte (
    nom_fac VARCHAR(50) PRIMARY KEY,
    localite VARCHAR(100),
    recteur VARCHAR(50)
);

CREATE TABLE etudiant (
    nom_etud VARCHAR(50) PRIMARY KEY,
    age_etud INT,
    ville VARCHAR(50)
);

CREATE TABLE enseignant (
    nom_ens VARCHAR(50) PRIMARY KEY,
    age_ens INT,
    nom_fac VARCHAR(50),
    grade VARCHAR(50),
    salaire DECIMAL(10,2),
    FOREIGN KEY (nom_fac) REFERENCES faculte(nom_fac)
);

CREATE TABLE affectation (
    nom_et VARCHAR(50) PRIMARY KEY,
    groupe VARCHAR(30),
    FOREIGN KEY (nom_et) REFERENCES etudiant(nom_etud)
);

CREATE TABLE emploi_temps (
    nom_ens VARCHAR(50),
    groupe VARCHAR(30),
    matiere VARCHAR(50),
    salle VARCHAR(30),
    jour VARCHAR(20),
    heure TIME,
    activite_pedag VARCHAR(100),
    PRIMARY KEY (nom_ens, groupe, matiere, jour, heure),
    FOREIGN KEY (nom_ens) REFERENCES enseignant(nom_ens)
);


/* 3. AFFICHAGE DES STRUCTURES */

DESC faculte;
DESC etudiant;
DESC enseignant;
DESC affectation;
DESC emploi_temps;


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


/* 5. INSERTION DES FACULTES */

INSERT INTO faculte
SELECT
    CONCAT('Faculte',n),
    CONCAT('Localite',n),
    CONCAT('Recteur',n)
FROM numeros;


/* 6. INSERTION DES ETUDIANTS */

INSERT INTO etudiant
SELECT
    CONCAT('Etudiant',n),
    18 + MOD(n,10),
    CONCAT('Ville',n)
FROM numeros;


/* 7. INSERTION DES ENSEIGNANTS */

INSERT INTO enseignant
SELECT
    CONCAT('Enseignant',n),
    30 + MOD(n,20),
    CONCAT('Faculte',n),
    CASE
        WHEN MOD(n,3)=0 THEN 'Professeur'
        WHEN MOD(n,3)=1 THEN 'Maitre de conferences'
        ELSE 'Assistant'
    END,
    500000 + (n * 10000)
FROM numeros;


/* 8. INSERTION DES AFFECTATIONS */

INSERT INTO affectation
SELECT
    CONCAT('Etudiant',n),
    CONCAT('Groupe',n)
FROM numeros;


/* 9. INSERTION DES EMPLOIS DU TEMPS */

INSERT INTO emploi_temps
SELECT
    CONCAT('Enseignant',n),
    CONCAT('Groupe',n),
    CONCAT('Matiere',n),
    CONCAT('Salle',n),
    CASE
        WHEN MOD(n,7)=0 THEN 'Dimanche'
        WHEN MOD(n,7)=1 THEN 'Lundi'
        WHEN MOD(n,7)=2 THEN 'Mardi'
        WHEN MOD(n,7)=3 THEN 'Mercredi'
        WHEN MOD(n,7)=4 THEN 'Jeudi'
        WHEN MOD(n,7)=5 THEN 'Vendredi'
        ELSE 'Samedi'
    END,
    '08:00:00',
    'Cours magistral'
FROM numeros;


/* 10. AFFICHAGE DE TOUTES LES DONNEES */

SELECT * FROM faculte;
SELECT * FROM etudiant;
SELECT * FROM enseignant;
SELECT * FROM affectation;
SELECT * FROM emploi_temps;


/* 11. AFFICHAGE DE QUELQUES COLONNES */

SELECT nom_fac, localite FROM faculte;

SELECT nom_etud, age_etud FROM etudiant;

SELECT nom_ens, grade, salaire FROM enseignant;

SELECT nom_et, groupe FROM affectation;

SELECT nom_ens, matiere, salle, jour
FROM emploi_temps;


/* 12. MODIFICATION DES TABLES */

ALTER TABLE faculte
ADD telephone VARCHAR(20);

ALTER TABLE etudiant
ADD email VARCHAR(100);

ALTER TABLE enseignant
ADD specialite VARCHAR(50);

ALTER TABLE affectation
ADD date_affectation DATE;

ALTER TABLE emploi_temps
ADD duree INT;


/* 13. VERIFICATION DES STRUCTURES */

DESC faculte;
DESC etudiant;
DESC enseignant;
DESC affectation;
DESC emploi_temps;


/* 14. VERIFICATION DES ENREGISTREMENTS */

SELECT COUNT(*) FROM faculte;
SELECT COUNT(*) FROM etudiant;
SELECT COUNT(*) FROM enseignant;
SELECT COUNT(*) FROM affectation;
SELECT COUNT(*) FROM emploi_temps;


/* FIN DU PROJET */
