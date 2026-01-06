import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class OdooService {
  // Configuration - Modifiez selon votre setup
  // Pour Flutter Web, utilisez le proxy pour éviter les problèmes CORS
  // Si vous utilisez le proxy, lancez d'abord: python proxy_server.py
  // Le proxy essaiera les ports 8080, 8081, 8082, 3000, 5000 - utilisez celui affiché
  static const String baseUrl = 'http://localhost:8081';  // Proxy CORS (changez selon le port affiché par le proxy)
  // static const String baseUrl = 'http://127.0.0.1:8069';  // Direct (si CORS est configuré dans Odoo)
  static const String dbName = 'db1'; // Changez selon votre base de données
  
  int? _uid;
  String? _password;
  String? _sessionId;

  // Authentification JSON-RPC
  Future<Map<String, dynamic>> authenticate(String username, String password) async {
    try {
      final url = Uri.parse('$baseUrl/jsonrpc');
      
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'service': 'common',
            'method': 'authenticate',
            'args': [dbName, username, password, {}],
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        if (data['result'] != null && data['result'] is int) {
          _uid = data['result'] as int;
          _password = password;
          
          // Sauvegarder l'UID
          final prefs = await SharedPreferences.getInstance();
          await prefs.setInt('odoo_uid', _uid!);
          await prefs.setString('odoo_username', username);
          await prefs.setString('odoo_password', password);
          
          return {'success': true, 'uid': _uid};
        } else {
          return {'success': false, 'error': 'Identifiants invalides'};
        }
      } else {
        return {'success': false, 'error': 'Erreur de connexion: ${response.statusCode}'};
      }
    } catch (e) {
      return {'success': false, 'error': 'Erreur: $e'};
    }
  }

  // Récupérer l'UID depuis le stockage
  Future<void> _loadCredentials() async {
    if (_uid != null && _password != null) return;
    
    final prefs = await SharedPreferences.getInstance();
    _uid = prefs.getInt('odoo_uid');
    _password = prefs.getString('odoo_password');
    
    if (_uid == null || _password == null) {
      // Ré-authentification si nécessaire
      final username = prefs.getString('odoo_username');
      final password = prefs.getString('odoo_password');
      
      if (username != null && password != null) {
        await authenticate(username, password);
      }
    }
  }

  // Appel JSON-RPC générique
  Future<dynamic> _rpcCall(String model, String method, List<dynamic> args) async {
    await _loadCredentials();
    
    if (_uid == null || _password == null) {
      throw Exception('Non authentifié');
    }

    try {
      final url = Uri.parse('$baseUrl/jsonrpc');
      
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'jsonrpc': '2.0',
          'method': 'call',
          'params': {
            'service': 'object',
            'method': 'execute_kw',
            'args': [
              dbName,
              _uid,
              _password, // Utiliser le mot de passe stocké
              model,
              method,
              args,
            ],
          },
          'id': 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        if (data['error'] != null) {
          throw Exception(data['error']['message'] ?? 'Erreur Odoo');
        }
        
        return data['result'];
      } else {
        throw Exception('Erreur HTTP: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erreur RPC: $e');
    }
  }

  // Récupérer la liste des produits
  Future<List<Map<String, dynamic>>> getProducts() async {
    try {
      final result = await _rpcCall(
        'simple.product',
        'search_read',
        [
          [], // Domain (vide = tous les produits)
          ['id', 'name', 'description', 'quantity', 'min_quantity', 'alert_triggered'], // Champs
        ],
      );
      
      return List<Map<String, dynamic>>.from(result);
    } catch (e) {
      throw Exception('Erreur lors de la récupération des produits: $e');
    }
  }

  // Créer un produit
  Future<int> createProduct({
    required String name,
    String? description,
    double minQuantity = 5.0,
  }) async {
    try {
      final result = await _rpcCall(
        'simple.product',
        'create',
        [
          {
            'name': name,
            'description': description ?? '',
            'min_quantity': minQuantity,
          },
        ],
      );
      
      return result as int;
    } catch (e) {
      throw Exception('Erreur lors de la création du produit: $e');
    }
  }

  // Déconnexion
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('odoo_uid');
    await prefs.remove('odoo_username');
    await prefs.remove('odoo_password');
    _uid = null;
    _password = null;
    _sessionId = null;
  }
}

