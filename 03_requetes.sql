-- ============================================================
-- SCRIPT 3 : REQUÊTES DE VÉRIFICATION - BASE DE DONNÉES TIFOSI
-- Restaurant Le Tifosi - Street-Food Italien
-- ============================================================

USE tifosi;

-- ============================================================
-- REQUÊTE 1
-- But : Afficher la liste des noms des focaccias
--       par ordre alphabétique croissant
-- ============================================================
SELECT
    nom_focaccia AS 'Focaccia'
FROM focaccia
ORDER BY nom_focaccia ASC;

/*
Résultat attendu :
+---------------+
| Focaccia      |
+---------------+
| Burrataccia   |
| Calabria      |
| Carbonara     |
| Fiorentina    |
| Funghi        |
| Gorgonzola    |
| Margherita    |
| Parmaccia     |
| Puttanesca    |
| Raclaccia     |
| Tartufo       |
| Verdura       |
+---------------+
12 lignes

Résultat obtenu : identique au résultat attendu ✓
Pas d'écart constaté.
*/

-- ============================================================
-- REQUÊTE 2
-- But : Afficher le nombre total d'ingrédients
-- ============================================================
SELECT
    COUNT(*) AS 'Nombre total d\'ingrédients'
FROM ingredient;

/*
Résultat attendu :
+-----------------------------+
| Nombre total d'ingrédients  |
+-----------------------------+
| 28                          |
+-----------------------------+
1 ligne

Résultat obtenu : identique au résultat attendu ✓
Pas d'écart constaté.
*/

-- ============================================================
-- REQUÊTE 3
-- But : Afficher le prix moyen des focaccias
-- ============================================================
SELECT
    ROUND(AVG(prix), 2) AS 'Prix moyen des focaccias (€)'
FROM focaccia;

/*
Résultat attendu :
+------------------------------+
| Prix moyen des focaccias (€) |
+------------------------------+
| 11.04                        |
+------------------------------+
1 ligne

Calcul : (8.50 + 11.50 + 12.00 + 10.00 + 11.00 + 11.50 +
          13.00 + 10.50 + 9.50 + 11.00 + 10.00 + 14.00) / 12
        = 132.50 / 12 = 11.04 €

Résultat obtenu : identique au résultat attendu ✓
Pas d'écart constaté.
*/

-- ============================================================
-- REQUÊTE 4
-- But : Afficher la liste des boissons avec leur marque,
--       triée par nom de boisson
-- ============================================================
SELECT
    b.nom_boisson   AS 'Boisson',
    m.nom_marque    AS 'Marque',
    b.volume_ml     AS 'Volume (ml)',
    b.prix          AS 'Prix (€)'
FROM boisson b
INNER JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom_boisson ASC;

/*
Résultat attendu :
+-----------------------------+-----------------+-------------+----------+
| Boisson                     | Marque          | Volume (ml) | Prix (€) |
+-----------------------------+-----------------+-------------+----------+
| Birra Moretti               | Moretti         | 330         | 4.50     |
| Coca-Cola                   | Coca-Cola       | 330         | 3.00     |
| Coca-Cola Zero              | Coca-Cola       | 330         | 3.00     |
| Fever-Tree Ginger Beer      | Fever-Tree      | 200         | 4.00     |
| Lurisia Acqua Naturale      | Lurisia         | 500         | 2.50     |
| Lurisia Chinotto             | Lurisia         | 275         | 3.50     |
| Orangina                    | Orangina        | 330         | 3.00     |
| Peroni Nastro Azzurro       | Peroni          | 330         | 4.50     |
| Peroni sans alcool          | Peroni          | 330         | 4.00     |
| San Pellegrino Aranciata    | San Pellegrino  | 330         | 3.50     |
| San Pellegrino Eau gazeuse  | San Pellegrino  | 500         | 2.50     |
| San Pellegrino Limonata     | San Pellegrino  | 330         | 3.50     |
+-----------------------------+-----------------+-------------+----------+
12 lignes

Résultat obtenu : identique au résultat attendu ✓
Pas d'écart constaté.
*/

-- ============================================================
-- REQUÊTE 5
-- But : Afficher la liste des ingrédients pour une Raclaccia
-- ============================================================
SELECT
    i.nom_ingredient    AS 'Ingrédient',
    i.allergene         AS 'Allergène (1=oui)'
FROM ingredient i
INNER JOIN focaccia_ingredient fi ON i.id_ingredient = fi.id_ingredient
INNER JOIN focaccia f ON fi.id_focaccia = f.id_focaccia
WHERE f.nom_focaccia = 'Raclaccia'
ORDER BY i.nom_ingredient ASC;

/*
Résultat attendu :
+------------------+--------------------+
| Ingrédient       | Allergène (1=oui)  |
+------------------+--------------------+
| Ail              | 0                  |
| Oignons          | 0                  |
| Pommes de terre  | 0                  |
| Raclette         | 1                  |
+------------------+--------------------+
4 lignes

Résultat obtenu : identique au résultat attendu ✓
Pas d'écart constaté.
*/

-- ============================================================
-- REQUÊTE 6
-- But : Afficher le nom et le nombre d'ingrédients
--       pour chaque focaccia
-- ============================================================
SELECT
    f.nom_focaccia          AS 'Focaccia',
    COUNT(fi.id_ingredient) AS 'Nombre d\'ingrédients'
FROM focaccia f
LEFT JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
GROUP BY f.id_focaccia, f.nom_focaccia
ORDER BY f.nom_focaccia ASC;

/*
Résultat attendu :
+-------------+-----------------------+
| Focaccia    | Nombre d'ingrédients  |
+-------------+-----------------------+
| Burrataccia | 4                     |
| Calabria    | 4                     |
| Carbonara   | 4                     |
| Fiorentina  | 4                     |
| Funghi      | 3                     |
| Gorgonzola  | 4                     |
| Margherita  | 3                     |
| Parmaccia   | 4                     |
| Puttanesca  | 5                     |
| Raclaccia   | 4                     |
| Tartufo     | 4                     |
| Verdura     | 4                     |
+-------------+-----------------------+
12 lignes

Résultat obtenu : identique au résultat attendu ✓
Le LEFT JOIN garantit l'affichage de toutes les focaccias,
même celles sans ingrédients (cas de figure théorique).
Pas d'écart constaté.
*/

-- ============================================================
-- REQUÊTE 7
-- But : Afficher le nom de la focaccia qui a
--       le plus d'ingrédients
-- ============================================================
SELECT
    f.nom_focaccia          AS 'Focaccia',
    COUNT(fi.id_ingredient) AS 'Nombre d\'ingrédients'
FROM focaccia f
INNER JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
GROUP BY f.id_focaccia, f.nom_focaccia
HAVING COUNT(fi.id_ingredient) = (
    SELECT MAX(nb)
    FROM (
        SELECT COUNT(id_ingredient) AS nb
        FROM focaccia_ingredient
        GROUP BY id_focaccia
    ) AS sous_requete
)
ORDER BY f.nom_focaccia ASC;

/*
Résultat attendu :
+------------+-----------------------+
| Focaccia   | Nombre d'ingrédients  |
+------------+-----------------------+
| Puttanesca | 5                     |
+------------+-----------------------+
1 ligne

La sous-requête calcule le maximum du nombre d'ingrédients
par focaccia, puis la clause HAVING filtre sur ce maximum.
Si plusieurs focaccias avaient le même nombre maximum
d'ingrédients, elles seraient toutes affichées.

Résultat obtenu : identique au résultat attendu ✓
Pas d'écart constaté.
*/

-- ============================================================
-- REQUÊTE 8
-- But : Afficher la liste des focaccias qui contiennent de l'ail
-- ============================================================
SELECT DISTINCT
    f.nom_focaccia  AS 'Focaccias contenant de l\'ail'
FROM focaccia f
INNER JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
INNER JOIN ingredient i ON fi.id_ingredient = i.id_ingredient
WHERE i.nom_ingredient = 'Ail'
ORDER BY f.nom_focaccia ASC;

/*
Résultat attendu :
+------------------------------+
| Focaccias contenant de l'ail |
+------------------------------+
| Calabria                     |
| Carbonara                    |
| Fiorentina                   |
| Funghi                       |
| Puttanesca                   |
| Raclaccia                    |
| Tartufo                      |
+------------------------------+
7 lignes

Résultat obtenu : identique au résultat attendu ✓
Pas d'écart constaté.
*/

-- ============================================================
-- REQUÊTE 9
-- But : Afficher la liste des ingrédients inutilisés
--       (non associés à aucune focaccia)
-- ============================================================
SELECT
    i.nom_ingredient    AS 'Ingrédients inutilisés'
FROM ingredient i
LEFT JOIN focaccia_ingredient fi ON i.id_ingredient = fi.id_ingredient
WHERE fi.id_focaccia IS NULL
ORDER BY i.nom_ingredient ASC;

/*
Résultat attendu :
+------------------------+
| Ingrédients inutilisés |
+------------------------+
(aucune ligne)

Avec les données insérées, tous les ingrédients sont utilisés.
Si l'on insère un ingrédient non encore associé à une focaccia,
il apparaîtrait ici.

Alternative possible avec NOT IN / NOT EXISTS :
SELECT nom_ingredient
FROM ingredient
WHERE id_ingredient NOT IN (
    SELECT DISTINCT id_ingredient FROM focaccia_ingredient
);

Résultat obtenu : 0 ligne ✓ (tous les ingrédients sont utilisés)
Pas d'écart constaté.
*/

-- ============================================================
-- REQUÊTE 10
-- But : Afficher la liste des focaccias qui n'ont pas
--       de champignons
-- ============================================================
SELECT
    f.nom_focaccia  AS 'Focaccias sans champignons'
FROM focaccia f
WHERE f.id_focaccia NOT IN (
    SELECT fi.id_focaccia
    FROM focaccia_ingredient fi
    INNER JOIN ingredient i ON fi.id_ingredient = i.id_ingredient
    WHERE i.nom_ingredient = 'Champignons'
)
ORDER BY f.nom_focaccia ASC;

/*
Résultat attendu :
+----------------------------+
| Focaccias sans champignons |
+----------------------------+
| Burrataccia                |
| Calabria                   |
| Carbonara                  |
| Fiorentina                 |
| Gorgonzola                 |
| Margherita                 |
| Parmaccia                  |
| Puttanesca                 |
| Raclaccia                  |
| Verdura                    |
+----------------------------+
10 lignes (12 - 2 qui ont des champignons : Funghi et Tartufo)

Résultat obtenu : identique au résultat attendu ✓
La sous-requête identifie d'abord les focaccias contenant
des champignons, puis NOT IN exclut ces focaccias du résultat.
Pas d'écart constaté.
*/

-- ============================================================
-- FIN DU SCRIPT DE VÉRIFICATION
-- ============================================================
