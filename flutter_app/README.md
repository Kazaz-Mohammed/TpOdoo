# Application Flutter - Gestion de Stock Odoo

Application Flutter connectée à Odoo pour la gestion de stock via JSON-RPC.

## Fonctionnalités

- ✅ Authentification Odoo via JSON-RPC
- ✅ Liste des produits depuis Odoo
- ✅ Ajout d'un produit depuis Flutter
- ✅ Affichage des alertes de stock minimum
- ✅ Interface moderne et intuitive

## Prérequis

- Flutter SDK (>=3.0.0)
- Odoo 19 en cours d'exécution (via Docker)
- Base de données Odoo configurée

## Configuration

1. **Modifier la configuration Odoo** dans `lib/services/odoo_service.dart`:
   ```dart
   static const String baseUrl = 'http://localhost:8069';
   static const String dbName = 'odoo19_db'; // Votre nom de base de données
   ```

2. **Pour Android Emulator**, utilisez `10.0.2.2` au lieu de `localhost`:
   ```dart
   static const String baseUrl = 'http://10.0.2.2:8069';
   ```

3. **Pour iOS Simulator**, utilisez `localhost` ou l'IP de votre machine.

## Installation

```bash
cd flutter_app
flutter pub get
```

## Exécution

```bash
flutter run
```

## Structure du Projet

```
lib/
├── main.dart                 # Point d'entrée de l'application
├── services/
│   └── odoo_service.dart     # Service JSON-RPC pour Odoo
└── screens/
    ├── login_screen.dart     # Écran de connexion
    ├── home_screen.dart      # Écran d'accueil
    ├── product_list_screen.dart  # Liste des produits
    └── add_product_screen.dart   # Formulaire d'ajout
```

## Test de Connexion

1. Lancez l'application
2. Connectez-vous avec vos identifiants Odoo
3. Vérifiez la liste des produits
4. Ajoutez un nouveau produit
5. Vérifiez dans Odoo que le produit a été créé

## Notes

- L'authentification utilise JSON-RPC
- Les identifiants sont stockés localement (SharedPreferences)
- Le modèle Odoo utilisé est `simple.product`
- Les produits avec stock < minimum sont affichés en rouge avec une alerte

