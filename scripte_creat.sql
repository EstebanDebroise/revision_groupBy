-- TP4_CreationRemplissage_fixed.sql
-- Script corrigé compatible MariaDB (création + remplissage)
DROP DATABASE IF EXISTS GestionCompagniesAeriennes;
CREATE DATABASE IF NOT EXISTS GestionCompagniesAeriennes;
USE GestionCompagniesAeriennes;
DROP TABLE IF EXISTS Qualification;
DROP TABLE IF EXISTS ATravaillePour;
DROP TABLE IF EXISTS Avion;
DROP TABLE IF EXISTS TypeAvion;
DROP TABLE IF EXISTS Pilote;
DROP TABLE IF EXISTS Compagnie;

CREATE TABLE Compagnie (
  compagnie_id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL UNIQUE,
  is_low_cost TINYINT(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB;

CREATE TABLE TypeAvion (
  type_id INT AUTO_INCREMENT PRIMARY KEY,
  constructeur VARCHAR(50) NOT NULL,
  modele VARCHAR(50) NOT NULL,
  capacite INT NOT NULL,
  UNIQUE (constructeur, modele)
) ENGINE=InnoDB;

CREATE TABLE Avion (
  avion_id INT AUTO_INCREMENT PRIMARY KEY,
  immatriculation VARCHAR(30) NOT NULL UNIQUE,
  compagnie_id INT NOT NULL,
  type_id INT NOT NULL,
  FOREIGN KEY (compagnie_id) REFERENCES Compagnie(compagnie_id) ON DELETE CASCADE,
  FOREIGN KEY (type_id) REFERENCES TypeAvion(type_id) ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE Pilote (
  pilote_id INT AUTO_INCREMENT PRIMARY KEY,
  prenom VARCHAR(50) NOT NULL,
  nom VARCHAR(50) NOT NULL,
  heures_vol DECIMAL(7,1) NOT NULL DEFAULT 0,
  UNIQUE(prenom, nom)
) ENGINE=InnoDB;

CREATE TABLE Qualification (
  pilote_id INT NOT NULL,
  type_id INT NOT NULL,
  date_obtention DATE DEFAULT NULL,
  PRIMARY KEY (pilote_id, type_id),
  FOREIGN KEY (pilote_id) REFERENCES Pilote(pilote_id) ON DELETE CASCADE,
  FOREIGN KEY (type_id) REFERENCES TypeAvion(type_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE ATravaillePour (
  pilote_id INT NOT NULL,
  compagnie_id INT NOT NULL,
  date_debut DATE DEFAULT NULL,
  date_fin DATE DEFAULT NULL,
  PRIMARY KEY (pilote_id, compagnie_id),
  FOREIGN KEY (pilote_id) REFERENCES Pilote(pilote_id) ON DELETE CASCADE,
  FOREIGN KEY (compagnie_id) REFERENCES Compagnie(compagnie_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Remplissage : compagnies
INSERT INTO Compagnie (nom, is_low_cost) VALUES
('Air France', 0),
('Ryanair', 1),
('EasyJet', 1),
('Vueling', 1),
('Lufthansa', 0),
('AllAirbusCo', 0);

-- Remplissage : types d'avions
INSERT INTO TypeAvion (constructeur, modele, capacite) VALUES
('Airbus','A320', 180),
('Airbus','A321', 200),
('Airbus','A330', 300),
('Boeing','B737', 189),
('Boeing','B777', 396),
('Airbus','A319', 150);

-- Récupérer les ids dans des variables pour éviter les sous-requêtes répétées
SELECT compagnie_id INTO @AF FROM Compagnie WHERE nom='Air France';
SELECT compagnie_id INTO @RYR FROM Compagnie WHERE nom='Ryanair';
SELECT compagnie_id INTO @EZY FROM Compagnie WHERE nom='EasyJet';
SELECT compagnie_id INTO @VLG FROM Compagnie WHERE nom='Vueling';
SELECT compagnie_id INTO @LH FROM Compagnie WHERE nom='Lufthansa';
SELECT compagnie_id INTO @AAC FROM Compagnie WHERE nom='AllAirbusCo';

SELECT type_id INTO @A320 FROM TypeAvion WHERE constructeur='Airbus' AND modele='A320';
SELECT type_id INTO @A321 FROM TypeAvion WHERE constructeur='Airbus' AND modele='A321';
SELECT type_id INTO @A330 FROM TypeAvion WHERE constructeur='Airbus' AND modele='A330';
SELECT type_id INTO @B737 FROM TypeAvion WHERE constructeur='Boeing' AND modele='B737';
SELECT type_id INTO @B777 FROM TypeAvion WHERE constructeur='Boeing' AND modele='B777';
SELECT type_id INTO @A319 FROM TypeAvion WHERE constructeur='Airbus' AND modele='A319';

-- INSERT Avion en utilisant les variables (une seule commande INSERT multi-lignes sûre)
INSERT INTO Avion (immatriculation, compagnie_id, type_id) VALUES
('AF-001', @AF, @A320),
('AF-002', @AF, @A330),
('AF-003', @AF, @B777),
('RYR-001', @RYR, @A320),
('RYR-002', @RYR, @A321),
('EZY-001', @EZY, @B737),
('VLG-001', @VLG, @A320),
('LH-001', @LH, @A319),
('LH-002', @LH, @B777),
('AAC-001', @AAC, @A320),
('AAC-002', @AAC, @A321),
('AAC-003', @AAC, @A330),
('AAC-004', @AAC, @A319);

-- PILOTES
INSERT INTO Pilote (prenom, nom, heures_vol) VALUES
('Jean','Dupont', 1500.0),
('Marie','Curie', 2500.5),
('Pierre','Durand', 800.0),
('Sophie','Martin', 4000.0),
('Ahmed','Ali', 1200.0),
('Laura','Moreau', 50.0);

-- QUALIFICATIONS
INSERT INTO Qualification (pilote_id, type_id, date_obtention) VALUES
((SELECT pilote_id FROM Pilote WHERE prenom='Jean' AND nom='Dupont'), @A320, '2010-06-01'),
((SELECT pilote_id FROM Pilote WHERE prenom='Jean' AND nom='Dupont'), @A321, '2012-09-15'),
((SELECT pilote_id FROM Pilote WHERE prenom='Marie' AND nom='Curie'), @A320, '2005-03-10'),
((SELECT pilote_id FROM Pilote WHERE prenom='Marie' AND nom='Curie'), @A321, '2006-07-21'),
((SELECT pilote_id FROM Pilote WHERE prenom='Marie' AND nom='Curie'), @A330, '2008-11-05'),
((SELECT pilote_id FROM Pilote WHERE prenom='Marie' AND nom='Curie'), @B737, '2009-01-20'),
((SELECT pilote_id FROM Pilote WHERE prenom='Pierre' AND nom='Durand'), @B737, '2018-02-02'),
((SELECT pilote_id FROM Pilote WHERE prenom='Pierre' AND nom='Durand'), @A320, '2019-03-15'),
((SELECT pilote_id FROM Pilote WHERE prenom='Pierre' AND nom='Durand'), @A321, '2020-05-30'),
((SELECT pilote_id FROM Pilote WHERE prenom='Pierre' AND nom='Durand'), @A330, '2021-08-12'),
((SELECT pilote_id FROM Pilote WHERE prenom='Sophie' AND nom='Martin'), @A330, '2015-05-30'),
((SELECT pilote_id FROM Pilote WHERE prenom='Ahmed' AND nom='Ali'), @A320, '2019-04-01');

-- ATravaillePour (situation actuelle : date_fin IS NULL)
INSERT INTO ATravaillePour (pilote_id, compagnie_id, date_debut, date_fin) VALUES
((SELECT pilote_id FROM Pilote WHERE prenom='Jean' AND nom='Dupont'), @RYR, '2019-01-01', NULL),
((SELECT pilote_id FROM Pilote WHERE prenom='Jean' AND nom='Dupont'), @AF, '2015-03-01', '2018-12-31'),
((SELECT pilote_id FROM Pilote WHERE prenom='Jean' AND nom='Dupont'), @EZY, '2013-07-01', '2015-02-28'),
((SELECT pilote_id FROM Pilote WHERE prenom='Jean' AND nom='Dupont'), @VLG, '2011-05-01', '2013-06-30'),
((SELECT pilote_id FROM Pilote WHERE prenom='Jean' AND nom='Dupont'), @LH, '2009-04-01', '2011-04-30'),
((SELECT pilote_id FROM Pilote WHERE prenom='Jean' AND nom='Dupont'), @AAC, '2007-01-01', '2009-03-31'),
((SELECT pilote_id FROM Pilote WHERE prenom='Marie' AND nom='Curie'), @AF, '2000-05-01', NULL),
((SELECT pilote_id FROM Pilote WHERE prenom='Marie' AND nom='Curie'), @LH, '1995-09-01', '2000-04-30'),
((SELECT pilote_id FROM Pilote WHERE prenom='Pierre' AND nom='Durand'), @EZY, '2021-06-01', NULL),
((SELECT pilote_id FROM Pilote WHERE prenom='Sophie' AND nom='Martin'), @AAC, '2018-09-01', NULL),
((SELECT pilote_id FROM Pilote WHERE prenom='Ahmed' AND nom='Ali'), @RYR, '2020-07-01', NULL),
((SELECT pilote_id FROM Pilote WHERE prenom='Laura' AND nom='Moreau'), @VLG, '2024-01-15', NULL);

