# ArticleManager

ArticleManager est un projet de gestion de catalogue d'articles permettant de centraliser et d'organiser les informations des articles et de leurs catégories dans une base de données relationnelle.

Ce projet vise à remplacer la gestion des produits sur Excel par une solution structurée utilisant MySQL.

## Fonctionnalités

- Gestion des catégories

    ── Ajouter une nouvelle catégorie.
    ── Consulter une catégorie par son identifiant.
    ── Modifier le nom et la description d'une catégorie.
    ── Supprimer une catégorie ne contenant aucun article.

- Gestion des articles

    ── Ajouter un nouvel article.
    ── Consulter un article par son identifiant.
    ── Modifier les informations d'un article.
    ── Modifier le prix, la quantité et la catégorie d'un article.
    ── Supprimer un article.

- Requêtes SQL

    1. Afficher tous les articles avec leurs catégories.
    2. Filtrer les articles par catégorie.
    3. Afficher les articles dont le prix est entre 100 et 500 DH.
    4. Afficher les articles en rupture de stock.
    5. Rechercher des articles par mot-clé.
    6. Afficher les 5 articles les plus chers.
    7. Compter les articles par catégorie.
    8. Calculer le prix moyen par catégorie.
    9. Calculer la valeur totale du stock par catégorie.
    10. Afficher les catégories contenant plus de 3 articles.

## Technologies
- SQL 
- MySQL
- MERISE
- Draw.io

## Structure du projet

```
ArticleManager/
│
├── MCD.drawio         # le modèle conceptuel de données (MCD)
├── MLD.drawio         # le modèle logique de données (MLD)
├── Basededonnees.sql  # Création de la base de données 
├── CRUD.sql           # Gestion des catégories et des article
├── 10requetes.sql     #  les 10 requêtes SQL
└── README.md 
```