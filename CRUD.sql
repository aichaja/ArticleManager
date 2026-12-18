-- Gestion des catégories (CRUD)
-- Ajouter une nouvelle catégorie.
INSERT INTO categorie (nom, description)
VALUES ('Beauté et soins', 'Produits de beauté, soins du visage et produits dhygiène.');

-- Consulter les informations d'une catégorie par son identifiant.
SELECT * FROM categorie WHERE id = 6;

-- Modifier le nom et la description d'une catégorie.
UPDATE categorie SET nom = 'Fournitures scolaires',
description ='Cahiers, stylos, crayons et matériel scolaire'
WHERE id = 6;

-- Supprimer une catégorie ne contenant aucun article.
DELETE FROM categorie WHERE id = 4;

-- Gestion des articles (CRUD)
-- Ajouter un nouvel article en l'associant à une catégorie existante
INSERT INTO article (reference, nom, description, prix, quantite, date, categorie_id)
VALUES ('ART021', 'Sac à dos scolaire', 'Sac à dos pratique pour transporter les fournitures scolaires.', 180.00, 25, '2026-12-15', 6);

-- Consulter les informations d'un article par son identifiant
SELECT * FROM article WHERE id = 21;

-- Modifier les informations, le prix, la quantité ou la catégorie d'un article.
UPDATE article SET prix = 20.00 , quantite = 10 , categorie_id = 1 WHERE id = 21;

-- Supprimer un article à partir de son identifiant.
DELETE FROM article WHERE id = 1;
