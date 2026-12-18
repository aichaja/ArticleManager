-- Active: 1797412988831@@127.0.0.1@3306@articlemanager
-- Création de la base de données
CREATE DATABASE articleManager CHARACTER SET utf8mb4; 
USE articleManager;

-- Création de le table
CREATE TABLE categorie (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    description VARCHAR(255) NOT NULL
);
DESCRIBE categorie;


CREATE TABLE article (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    description VARCHAR(255) NOT NULL,
    prix DECIMAL(10,2) NOT NULL,
    quantite INT NOT NULL,
    date DATE,
    categorie_id INT NOT NULL,
    FOREIGN KEY (categorie_id) REFERENCES categorie(id)
);
DESCRIBE article;


INSERT INTO categorie (nom, description)
VALUES ('Informatique', 'Ordinateurs et équipements informatiques'),
('Téléphonie', 'Téléphones et smartphones'),
('Accessoires', 'Accessoires électroniques'),
('Électroménager', 'Appareils électroménagers'),
('Mobilier', 'Meubles et équipements de bureau');


SELECT * FROM categorie;


ALTER TABLE article ADD reference VARCHAR(50) NOT NULL;
DESCRIBE article;



INSERT INTO article (reference, nom, description, prix, quantite, date, categorie_id)
VALUES ('ART001', 'Ordinateur HP', 'Ordinateur portable HP', 6500.00, 10, '2026-12-15', 1),
('ART002', 'Ordinateur Dell', 'Ordinateur portable Dell', 7200.00, 8, '2026-12-15', 1),
('ART003', 'Clavier', 'Clavier USB', 150.00, 20, '2026-12-15', 1),
('ART004', 'Souris', 'Souris sans fil', 80.00, 30, '2026-12-15', 1),

('ART005', 'Samsung A15', 'Smartphone Samsung', 2200.00, 12, '2026-12-15', 2),
('ART006', 'iPhone 13', 'Smartphone Apple', 5500.00, 5, '2026-12-15', 2),
('ART007', 'Redmi Note 13', 'Smartphone Xiaomi', 1800.00, 15, '2026-12-15', 2),
('ART008', 'Samsung S24', 'Smartphone Samsung', 8500.00, 4, '2026-12-15', 2),

('ART009', 'Casque Bluetooth', 'Casque audio sans fil', 300.00, 15, '2026-12-15', 3),
('ART010', 'Écouteurs', 'Écouteurs audio', 120.00, 25, '2026-12-15', 3),
('ART011', 'Chargeur USB', 'Chargeur rapide', 90.00, 40, '2026-12-15', 3),
('ART012', 'Câble HDMI', 'Câble HDMI 2 mètres', 70.00, 20, '2026-12-15', 3),

('ART013', 'Réfrigérateur', 'Réfrigérateur moderne', 4500.00, 6, '2026-12-15', 4),
('ART014', 'Machine à laver', 'Machine à laver automatique', 3800.00, 7, '2026-12-15', 4),
('ART015', 'Micro-ondes', 'Four micro-ondes', 900.00, 10, '2026-12-15', 4),
('ART016', 'Mixeur', 'Mixeur électrique', 350.00, 12, '2026-12-15', 4),

('ART017', 'Chaise', 'Chaise de bureau', 250.00, 20, '2026-12-15', 5),
('ART018', 'Bureau', 'Bureau en bois', 1200.00, 8, '2026-12-15', 5),
('ART019', 'Armoire', 'Armoire de rangement', 2000.00, 5, '2026-12-15', 5),
('ART020', 'Table', 'Table de bureau', 800.00, 10, '2026-12-15', 5);


SELECT * FROM article;

UPDATE article SET quantite = 0 WHERE id = 2;

SELECT * FROM article;

DELETE FROM article WHERE  categorie_id = 4;
SELECT * FROM article;

ALTER TABLE article MODIFY reference VARCHAR(100) UNIQUE NOT NULL ;
ALTER TABLE categorie MODIFY nom VARCHAR(100) UNIQUE NOT NULL ;
ALTER TABLE article MODIFY prix DECIMAL(10,2) NOT NULL CHECK( prix > 0);
ALTER TABLE article MODIFY quantite INT NOT NULL CHECK( quantite >= 0);
