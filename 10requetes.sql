-- Afficher tous les articles avec le nom de leur catégorie.

SELECT p.nom, p.description, p.prix, p.quantite , p.date , p.reference, c.nom AS categorie
FROM article AS p
INNER JOIN categorie AS c ON p.categorie_id = c.id;
-- Afficher les articles appartenant à une catégorie donnée.
SELECT * FROM article WHERE categorie_id = 1 

-- Afficher les articles dont le prix est compris entre 100 et 500 DH.

SELECT * FROM article WHERE Prix BETWEEN 100 AND 500;
-- Afficher les articles en rupture de stock.
SELECT * FROM article WHERE quantite <= 0;

-- Afficher les articles dont le nom contient un mot-clé donné.
SELECT * FROM article WHERE nom LIKE '%vi%'

-- Afficher les 5 articles les plus chers par ordre décroissant.
SELECT * FROM article ORDER BY prix DESC LIMIT 5;
-- Afficher le nombre total d'articles pour chaque catégorie, y compris les catégories vides.
SELECT categorie.nom, COUNT(article.id) AS total 
FROM categorie 
LEFT JOIN article ON categorie.id = article.categorie_id
GROUP BY categorie.id

-- Afficher le prix moyen des articles pour chaque catégorie.
SELECT categorie.nom, AVG(article.prix) AS moyen
FROM categorie
INNER JOIN article ON categorie.id = article.categorie_id
GROUP BY categorie.id
-- Afficher la valeur totale du stock pour chaque catégorie (prix unitaire multiplié par la quantité).

SELECT categorie.nom, SUM(article.prix * article.quantite) AS total
FROM categorie
INNER JOIN article ON categorie.id = article.categorie_id
GROUP BY categorie.id

-- Afficher les catégories contenant plus de 3 articles.

SELECT categorie.nom, COUNT(article.id) AS nbrarticle
FROM categorie
INNER JOIN article ON categorie.id = article.categorie_id
GROUP BY categorie.id
HAVING COUNT(article.id) > 3


