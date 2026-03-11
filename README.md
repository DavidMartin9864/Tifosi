# 🍕 Le Tifosi – Base de données MySQL

Projet de base de données pour le restaurant de Street-Food italien **Le Tifosi**.

---

## 📁 Structure du projet

```
tifosi/
├── 01_schema.sql      → Création de la BDD, de l'utilisateur et des tables
├── 02_donnees.sql     → Insertion des données de test
├── 03_requetes.sql    → 10 requêtes de vérification commentées
└── README.md          → Ce fichier
```

---

## 🗄️ Schéma de la base de données

```
marque (id_marque, nom_marque, pays_origine)
    ↓ 1,N
boisson (id_boisson, nom_boisson, volume_ml, prix, #id_marque)

ingredient (id_ingredient, nom_ingredient, allergene)
    ↓ N,N
focaccia_ingredient (#id_focaccia, #id_ingredient)
    ↑ N,N
focaccia (id_focaccia, nom_focaccia, prix, description, disponible)
```

---

## ⚙️ Installation et exécution

### Prérequis
- MySQL Server 8.0+
- MySQL Workbench ou client CLI

### Étapes d'installation

1. **Connectez-vous à MySQL en tant que root :**
   ```bash
   mysql -u root -p
   ```

2. **Exécutez les scripts dans l'ordre :**
   ```sql
   SOURCE 01_schema.sql;
   SOURCE 02_donnees.sql;
   SOURCE 03_requetes.sql;
   ```

   Ou en ligne de commande :
   ```bash
   mysql -u root -p < 01_schema.sql
   mysql -u root -p < 02_donnees.sql
   mysql -u root -p < 03_requetes.sql
   ```

3. **Vérifiez la connexion avec l'utilisateur tifosi :**
   ```bash
   mysql -u tifosi -p'Tifosi@2024!' tifosi
   ```

---

## 👤 Utilisateur MySQL créé

| Paramètre   | Valeur         |
|-------------|----------------|
| Utilisateur | `tifosi`       |
| Mot de passe| `Tifosi@2024!` |
| Hôte        | `localhost`    |
| Droits      | ALL ON tifosi.*|

---

## 📊 Données insérées

| Table               | Nombre d'enregistrements |
|---------------------|--------------------------|
| marque              | 7                        |
| boisson             | 12                       |
| ingredient          | 28                       |
| focaccia            | 12                       |
| focaccia_ingredient | 47                       |

---

## 🔍 Requêtes de vérification (script 03)

| N° | Description |
|----|-------------|
| 1  | Liste des focaccias par ordre alphabétique |
| 2  | Nombre total d'ingrédients |
| 3  | Prix moyen des focaccias |
| 4  | Boissons avec leur marque, triées par nom |
| 5  | Ingrédients de la Raclaccia |
| 6  | Nombre d'ingrédients par focaccia |
| 7  | Focaccia avec le plus d'ingrédients |
| 8  | Focaccias contenant de l'ail |
| 9  | Ingrédients inutilisés |
| 10 | Focaccias sans champignons |
