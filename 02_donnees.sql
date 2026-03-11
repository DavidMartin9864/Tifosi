-- ============================================================
-- SCRIPT 2 : PEUPLEMENT DE LA BASE DE DONNÉES TIFOSI
-- Restaurant Le Tifosi - Street-Food Italien
-- ============================================================

USE tifosi;

-- Désactivation temporaire des contraintes FK pour l'insertion
SET FOREIGN_KEY_CHECKS = 0;

-- ============================================================
-- TABLE MARQUE
-- ============================================================
INSERT INTO marque (id_marque, nom_marque, pays_origine) VALUES
(1,  'San Pellegrino',  'Italie'),
(2,  'Coca-Cola',       'États-Unis'),
(3,  'Peroni',          'Italie'),
(4,  'Moretti',         'Italie'),
(5,  'Lurisia',         'Italie'),
(6,  'Fever-Tree',      'Royaume-Uni'),
(7,  'Orangina',        'France');

-- ============================================================
-- TABLE BOISSON
-- ============================================================
INSERT INTO boisson (id_boisson, nom_boisson, volume_ml, prix, id_marque) VALUES
(1,  'San Pellegrino Limonata',      330,    3.50,   1),
(2,  'San Pellegrino Aranciata',     330,    3.50,   1),
(3,  'San Pellegrino Eau gazeuse',   500,    2.50,   1),
(4,  'Coca-Cola',                    330,    3.00,   2),
(5,  'Coca-Cola Zero',               330,    3.00,   2),
(6,  'Peroni Nastro Azzurro',        330,    4.50,   3),
(7,  'Peroni sans alcool',           330,    4.00,   3),
(8,  'Birra Moretti',                330,    4.50,   4),
(9,  'Lurisia Acqua Naturale',       500,    2.50,   5),
(10, 'Lurisia Chinotto',             275,    3.50,   5),
(11, 'Fever-Tree Ginger Beer',       200,    4.00,   6),
(12, 'Orangina',                     330,    3.00,   7);

-- ============================================================
-- TABLE INGREDIENT
-- ============================================================
INSERT INTO ingredient (id_ingredient, nom_ingredient, allergene) VALUES
(1,  'Mozzarella',              1),
(2,  'Tomate',                  0),
(3,  'Basilic',                 0),
(4,  'Jambon cru',              0),
(5,  'Roquette',                0),
(6,  'Parmesan',                1),
(7,  'Champignons',             0),
(8,  'Ail',                     0),
(9,  'Raclette',                1),
(10, 'Pommes de terre',         0),
(11, 'Oignons',                 0),
(12, 'Gorgonzola',              1),
(13, 'Noix',                    1),
(14, 'Poire',                   0),
(15, 'Nduja',                   0),
(16, 'Burrata',                 1),
(17, 'Tomates cerises',         0),
(18, 'Huile de truffe',         0),
(19, 'Anchois',                 0),
(20, 'Câpres',                  0),
(21, 'Olives',                  0),
(22, 'Pesto',                   1),
(23, 'Artichaut',               0),
(24, 'Poivrons grillés',        0),
(25, 'Crème fraîche',           1),
(26, 'Lardons',                 0),
(27, 'Épinards',                0),
(28, 'Ricotta',                 1);

-- ============================================================
-- TABLE FOCACCIA
-- ============================================================
INSERT INTO focaccia (id_focaccia, nom_focaccia, prix, description, disponible) VALUES
(1,  'Margherita',      8.50,   'La classique italienne : tomate, mozzarella et basilic frais',                                 1),
(2,  'Raclaccia',       11.50,  'Focaccia façon raclette avec raclette fondue, pommes de terre et oignons',                    1),
(3,  'Parmaccia',       12.00,  'Focaccia généreuse au jambon cru, roquette et copeaux de parmesan',                           1),
(4,  'Funghi',          10.00,  'Focaccia aux champignons sautés à l\'ail et au persil',                                       1),
(5,  'Gorgonzola',      11.00,  'Focaccia au gorgonzola, noix caramélisées et poire fraîche',                                  1),
(6,  'Calabria',        11.50,  'Focaccia épicée à la nduja calabraise, tomate et mozzarella',                                 1),
(7,  'Burrataccia',     13.00,  'Focaccia à la burrata, tomates cerises rôties et huile de truffe',                            1),
(8,  'Puttanesca',      10.50,  'Focaccia aux anchois, câpres, olives et tomates',                                             1),
(9,  'Verdura',         9.50,   'Focaccia végétarienne aux poivrons grillés, artichaut et pesto',                              1),
(10, 'Carbonara',       11.00,  'Focaccia façon carbonara avec crème fraîche, lardons et parmesan',                            1),
(11, 'Fiorentina',      10.00,  'Focaccia aux épinards, ricotta et ail',                                                       1),
(12, 'Tartufo',         14.00,  'Focaccia aux champignons, huile de truffe et parmesan',                                       1);

-- ============================================================
-- TABLE FOCACCIA_INGREDIENT (associations)
-- ============================================================
INSERT INTO focaccia_ingredient (id_focaccia, id_ingredient) VALUES
-- Margherita : Tomate, Mozzarella, Basilic
(1,  2),
(1,  1),
(1,  3),

-- Raclaccia : Raclette, Pommes de terre, Oignons, Ail
(2,  9),
(2,  10),
(2,  11),
(2,  8),

-- Parmaccia : Jambon cru, Roquette, Parmesan, Tomates cerises
(3,  4),
(3,  5),
(3,  6),
(3,  17),

-- Funghi : Champignons, Ail, Mozzarella
(4,  7),
(4,  8),
(4,  1),

-- Gorgonzola : Gorgonzola, Noix, Poire, Roquette
(5,  12),
(5,  13),
(5,  14),
(5,  5),

-- Calabria : Nduja, Tomate, Mozzarella, Ail
(6,  15),
(6,  2),
(6,  1),
(6,  8),

-- Burrataccia : Burrata, Tomates cerises, Huile de truffe, Basilic
(7,  16),
(7,  17),
(7,  18),
(7,  3),

-- Puttanesca : Anchois, Câpres, Olives, Tomate, Ail
(8,  19),
(8,  20),
(8,  21),
(8,  2),
(8,  8),

-- Verdura : Poivrons grillés, Artichaut, Pesto, Épinards
(9,  24),
(9,  23),
(9,  22),
(9,  27),

-- Carbonara : Crème fraîche, Lardons, Parmesan, Ail
(10, 25),
(10, 26),
(10, 6),
(10, 8),

-- Fiorentina : Épinards, Ricotta, Ail, Mozzarella
(11, 27),
(11, 28),
(11, 8),
(11, 1),

-- Tartufo : Champignons, Huile de truffe, Parmesan, Ail
(12, 7),
(12, 18),
(12, 6),
(12, 8);

-- Réactivation des contraintes FK
SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
-- FIN DU SCRIPT DE PEUPLEMENT
-- ============================================================
