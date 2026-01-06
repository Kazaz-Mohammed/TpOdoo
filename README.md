# Projet : Intégration Flutter & Odoo - Gestion de Stock

![Odoo](https://img.shields.io/badge/Odoo-19.0-714B67?style=flat&logo=odoo)
![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?style=flat&logo=flutter)
![Docker](https://img.shields.io/badge/Docker-Ready-2496ED?style=flat&logo=docker)

Application Flutter connectée à Odoo 19 pour la gestion de stock via JSON-RPC. Ce projet permet de gérer les produits, consulter les stocks et recevoir des alertes directement depuis une application mobile/web Flutter.

## 📋 Table des matières

- [Vue d'ensemble](#vue-densemble)
- [Fonctionnalités](#fonctionnalités)
- [Architecture](#architecture)
- [Prérequis](#prérequis)
- [Installation](#installation)
- [Configuration](#configuration)
- [Utilisation](#utilisation)
- [Captures d'écran](#captures-décran)
- [Structure du projet](#structure-du-projet)
- [Dépannage](#dépannage)

## 🎯 Vue d'ensemble

Ce projet comprend deux composants principaux :

1. **Module Odoo** (`addons/simple_inventory`) : Module de gestion de stock avec produits, mouvements de stock et alertes
2. **Application Flutter** (`flutter_app`) : Interface mobile/web pour interagir avec Odoo via JSON-RPC

### Fonctionnalités principales

- ✅ **Authentification Odoo** via JSON-RPC
- ✅ **Liste des produits** depuis Odoo avec affichage en temps réel
- ✅ **Ajout de produits** depuis l'application Flutter
- ✅ **Alertes de stock minimum** avec indication visuelle
- ✅ **Interface moderne** avec Material Design 3
- ✅ **Support CORS** pour Flutter Web

## 🏗️ Architecture

```
┌─────────────────┐         JSON-RPC          ┌─────────────────┐
│                 │ ◄─────────────────────────► │                 │
│  Flutter App    │    (Authentification +      │   Odoo 19       │
│  (Web/Mobile)   │     Appels API)            │   (Docker)      │
│                 │                             │                 │
└─────────────────┘                             └─────────────────┘
                                                         │
                                                         ▼
                                                ┌─────────────────┐
                                                │  PostgreSQL     │
                                                │  (Database)      │
                                                └─────────────────┘
```

## 📦 Prérequis

### Pour Odoo
- Docker et Docker Compose
- Port 8069 disponible

### Pour Flutter
- Flutter SDK (>=3.0.0)
- Dart SDK
- Pour Windows Desktop : Visual Studio avec "Desktop development with C++"
- Pour Web : Navigateur moderne

## 🚀 Installation

### 1. Cloner ou télécharger le projet

```bash
cd odoo19
```

### 2. Démarrer Odoo avec Docker

```bash
docker-compose up -d
```

Vérifiez que les conteneurs sont en cours d'exécution :

```bash
docker-compose ps
```

Vous devriez voir deux conteneurs : `odoo19-web-1` et `odoo19-db-1`.

### 3. Accéder à Odoo

Ouvrez votre navigateur et allez sur : `http://localhost:8069`

Créez une nouvelle base de données :
- **Nom de la base** : `db1` (ou votre choix)
- **Email** : Votre email
- **Mot de passe** : Définissez un mot de passe administrateur
- **Langue** : Français (ou votre choix)

### 4. Installer le module Odoo

1. Dans Odoo, activez le **Mode Développeur** :
   - Allez dans **Paramètres** → **Activer le mode développeur**

2. Installez le module :
   - Allez dans **Apps**
   - Recherchez **"inventaire"** ou **"inventory"**
   - Cliquez sur **Installer**

### 5. Installer les dépendances Flutter

```bash
cd flutter_app
flutter pub get
```

## ⚙️ Configuration

### Configuration Odoo

Le module `simple_inventory` est automatiquement disponible dans le chemin des addons :
- Chemin : `./addons:/mnt/extra-addons`

### Configuration Flutter

Ouvrez `flutter_app/lib/services/odoo_service.dart` et modifiez :

```dart
static const String baseUrl = 'http://127.0.0.1:8069';  // URL Odoo
static const String dbName = 'db1';  // Nom de votre base de données
```

**Note pour Flutter Web** : Si vous utilisez Chrome/Web et rencontrez des erreurs CORS, utilisez le proxy Python :

1. Démarrer le proxy :
   ```bash
   python proxy_server.py
   ```

2. Modifier `baseUrl` dans `odoo_service.dart` :
   ```dart
   static const String baseUrl = 'http://localhost:8081';  // Port affiché par le proxy
   ```

## 📱 Utilisation

### Lancer l'application Flutter

#### Option 1 : Chrome Web (avec proxy CORS)

```bash
# Terminal 1 : Démarrer le proxy
python proxy_server.py

# Terminal 2 : Lancer Flutter
cd flutter_app
flutter run -d chrome
```

#### Option 2 : Windows Desktop (recommandé, pas de CORS)

```bash
cd flutter_app
flutter run -d windows
```

### Utilisation de l'application

1. **Connexion** :
   - Entrez vos identifiants Odoo (email et mot de passe)
   - Cliquez sur **"Se connecter"**

2. **Voir les produits** :
   - Cliquez sur **"Voir les produits"**
   - La liste affiche tous les produits avec leur stock
   - Les produits en alerte (stock < minimum) sont affichés en rouge

3. **Ajouter un produit** :
   - Cliquez sur **"Ajouter un produit"**
   - Remplissez le formulaire :
     - **Nom** : Nom du produit (requis)
     - **Description** : Description optionnelle
     - **Stock minimum** : Seuil d'alerte (défaut: 5.0)
   - Cliquez sur **"Créer le produit"**

4. **Vérifier dans Odoo** :
   - Retournez dans Odoo
   - Allez dans **Gestion Stock (Projet 3) → Produits**
   - Le produit créé depuis Flutter apparaît dans la liste

## 📸 Captures d'écran

### Écran de connexion

![Écran de connexion](images/cap1.png)

L'application Flutter affiche un écran de connexion élégant avec :
- Interface moderne avec dégradé violet
- Formulaire de connexion sécurisé
- Gestion des erreurs avec messages clairs
- Indication de la base de données utilisée

### Liste des produits

![Liste des produits](images/cap2.png)

La liste des produits affiche :
- Tous les produits avec leurs informations
- Indicateur visuel pour les alertes de stock
- Affichage du stock actuel et du stock minimum
- Bouton pour ajouter de nouveaux produits
- Possibilité de rafraîchir la liste

## 📁 Structure du projet

```
odoo19/
├── addons/
│   ├── simple_inventory/          # Module Odoo de gestion de stock
│   │   ├── models/
│   │   │   ├── stock.py          # Modèles Product et StockMove
│   │   │   └── ir_http.py        # Support CORS
│   │   ├── controllers/
│   │   │   └── controllers.py   # Contrôleur CORS
│   │   ├── views/
│   │   │   └── stock_views.xml   # Vues Odoo
│   │   └── security/
│   │       └── ir.model.access.csv
│   └── cors_enabler/             # Module CORS (optionnel)
├── config/
│   └── odoo.conf                 # Configuration Odoo
├── flutter_app/                  # Application Flutter
│   ├── lib/
│   │   ├── main.dart             # Point d'entrée
│   │   ├── services/
│   │   │   └── odoo_service.dart # Service JSON-RPC
│   │   └── screens/
│   │       ├── login_screen.dart
│   │       ├── home_screen.dart
│   │       ├── product_list_screen.dart
│   │       └── add_product_screen.dart
│   └── pubspec.yaml
├── images/                        # Captures d'écran
│   ├── cap1.png
│   └── cap2.png
├── docker-compose.yml            # Configuration Docker
├── proxy_server.py               # Proxy CORS pour Flutter Web
└── README.md                     # Ce fichier
```

## 🔧 Dépannage

### Erreur CORS dans Flutter Web

**Symptôme** : `ClientException: Failed to fetch` dans la console du navigateur

**Solution** :
1. Utilisez le proxy Python : `python proxy_server.py`
2. Modifiez `baseUrl` dans `odoo_service.dart` avec le port du proxy
3. Ou utilisez Windows Desktop : `flutter run -d windows`

### Module Odoo non trouvé

**Symptôme** : Le module "inventaire" n'apparaît pas dans Apps

**Solution** :
1. Vérifiez que le module est dans `addons/simple_inventory/`
2. Redémarrez Odoo : `docker-compose restart web`
3. Mettez à jour la liste des Apps dans Odoo

### Erreur de connexion à Odoo

**Symptôme** : "Erreur de connexion" dans Flutter

**Solution** :
1. Vérifiez que Odoo est accessible : `http://localhost:8069`
2. Vérifiez le nom de la base de données dans `odoo_service.dart`
3. Vérifiez vos identifiants Odoo

### Port 8080 déjà utilisé

**Symptôme** : `PermissionError` lors du lancement du proxy

**Solution** :
- Le proxy essaiera automatiquement les ports 8081, 8082, 3000, 5000
- Utilisez le port affiché par le proxy dans `odoo_service.dart`

## 🎓 Fonctionnalités techniques

### Module Odoo (`simple_inventory`)

- **Modèle `simple.product`** :
  - Nom, description
  - Quantité en stock (calculée automatiquement)
  - Stock minimum (alerte)
  - Champ calculé `alert_triggered`

- **Modèle `simple.stock.move`** :
  - Mouvements de stock (entrées/sorties)
  - Mise à jour automatique du stock produit
  - Validation : impossible de sortir plus que le stock disponible

- **Support CORS** :
  - En-têtes CORS ajoutés automatiquement
  - Gestion des requêtes OPTIONS (preflight)

### Application Flutter

- **Authentification** :
  - JSON-RPC avec Odoo
  - Stockage local des identifiants (SharedPreferences)
  - Gestion de session persistante

- **API JSON-RPC** :
  - `authenticate()` : Connexion à Odoo
  - `getProducts()` : Récupération de la liste des produits
  - `createProduct()` : Création d'un produit

- **Interface utilisateur** :
  - Material Design 3
  - Thème moderne avec dégradés
  - Indicateurs visuels pour les alertes
  - Gestion des erreurs avec messages clairs

## 📝 Notes importantes

- Le module Odoo utilise le modèle `simple.product` (pas le modèle standard `product.product`)
- Les identifiants sont stockés localement dans l'application Flutter
- Pour la production, configurez CORS de manière plus restrictive (pas `*`)
- Le proxy Python est uniquement nécessaire pour Flutter Web

## 🤝 Contribution

Ce projet a été développé dans le cadre d'un TP d'intégration Flutter & Odoo.

## 📄 Licence

Ce projet est fourni à des fins éducatives.

---

**Développé avec ❤️ en utilisant Flutter et Odoo**

