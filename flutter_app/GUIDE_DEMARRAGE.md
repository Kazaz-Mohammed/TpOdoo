# Guide de Démarrage Rapide

## 🚀 Étapes pour tester l'application

### 1. Vérifier que Odoo est en cours d'exécution

```bash
docker-compose ps
```

Les deux conteneurs (`web` et `db`) doivent être en cours d'exécution.

### 2. Installer les dépendances Flutter

```bash
cd flutter_app
flutter pub get
```

### 3. Configurer l'URL Odoo

Ouvrez `lib/services/odoo_service.dart` et modifiez si nécessaire :

```dart
static const String baseUrl = 'http://localhost:8069';  // Pour Windows/Mac
// OU pour Android Emulator:
// static const String baseUrl = 'http://10.0.2.2:8069';
// OU pour iOS Simulator:
// static const String baseUrl = 'http://localhost:8069';

static const String dbName = 'odoo19_db';  // Votre nom de base de données
```

### 4. Installer le module Odoo

1. Connectez-vous à Odoo via le navigateur : `http://localhost:8069`
2. Activez le mode développeur : **Paramètres → Activer le mode développeur**
3. Allez dans **Apps**
4. Recherchez "inventaire" ou "inventory"
5. Cliquez sur **Installer**

### 5. Lancer l'application Flutter

```bash
flutter run
```

### 6. Tester la connexion

1. **Écran de connexion** : Entrez vos identifiants Odoo
   - Nom d'utilisateur : (celui créé lors de la création de la base)
   - Mot de passe : (votre mot de passe Odoo)

2. **Vérifier la liste des produits** :
   - Cliquez sur "Voir les produits"
   - La liste devrait s'afficher (vide si aucun produit)

3. **Ajouter un produit** :
   - Cliquez sur "Ajouter un produit"
   - Remplissez le formulaire :
     - Nom : "Ordinateur portable"
     - Description : "PC portable 15 pouces"
     - Stock minimum : 5.0
   - Cliquez sur "Créer le produit"

4. **Vérifier dans Odoo** :
   - Retournez dans Odoo
   - Allez dans **Gestion Stock (Projet 3) → Produits**
   - Vous devriez voir le produit créé depuis Flutter !

## 🔍 Dépannage

### Erreur de connexion

- Vérifiez que Odoo est accessible : `http://localhost:8069`
- Vérifiez le nom de la base de données dans `odoo_service.dart`
- Vérifiez vos identifiants Odoo

### Erreur "Non authentifié"

- Déconnectez-vous et reconnectez-vous
- Vérifiez que le module `simple_inventory` est installé

### Erreur "Model not found"

- Assurez-vous que le module Odoo est installé
- Vérifiez que le modèle `simple.product` existe dans Odoo

### Android Emulator ne peut pas se connecter

- Changez `localhost` par `10.0.2.2` dans `odoo_service.dart`

## ✅ Checklist de test

- [ ] Odoo est en cours d'exécution
- [ ] Le module `simple_inventory` est installé dans Odoo
- [ ] L'application Flutter se lance
- [ ] La connexion à Odoo fonctionne
- [ ] La liste des produits s'affiche
- [ ] L'ajout d'un produit fonctionne
- [ ] Le produit apparaît dans Odoo

## 📱 Fonctionnalités implémentées

✅ Authentification Odoo via JSON-RPC  
✅ Liste des produits depuis Odoo  
✅ Ajout d'un produit depuis Flutter  
✅ Affichage des alertes de stock minimum  
✅ Interface moderne et intuitive  
✅ Gestion de la session (déconnexion)  

