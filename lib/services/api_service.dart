// lib/services/api_service.dart
// ─────────────────────────────────────────────────────────────
//  General API service — all non-auth HTTP calls.
//  Replace [baseUrl] to point to your backend.
// ─────────────────────────────────────────────────────────────
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/plat_model.dart';
import '../models/commande_model.dart';

class ApiService {
  static const String _baseUrl = 'https://your-api.example.com/api';

  final http.Client _client;
  final String? _token;

  ApiService({http.Client? client, String? token})
      : _client = client ?? http.Client(),
        _token = token;

  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Accept':       'application/json',
    if (_token != null) 'Authorization': 'Bearer $_token',
  };

  // ════════════════════════════════════════════════════════════
  //  Categories
  // ════════════════════════════════════════════════════════════
  Future<List<CategorieModel>> fetchCategories() async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/categories'),
      headers: _headers,
    );
    _assertOk(response);
    final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map((e) => CategorieModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // ════════════════════════════════════════════════════════════
  //  Plats (menu items)
  // ════════════════════════════════════════════════════════════
  Future<List<PlatModel>> fetchPlatsByCategorie(int categorieId) async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/categories/$categorieId/plats'),
      headers: _headers,
    );
    _assertOk(response);
    final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map((e) => PlatModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<PlatModel>> fetchPlatsByRestaurant(int restaurantId) async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/restaurants/$restaurantId/plats'),
      headers: _headers,
    );
    _assertOk(response);
    final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map((e) => PlatModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // ════════════════════════════════════════════════════════════
  //  Commandes (Orders)
  // ════════════════════════════════════════════════════════════
  Future<CommandeModel> createCommande(CommandeModel commande) async {
    final response = await _client.post(
      Uri.parse('$_baseUrl/commandes'),
      headers: _headers,
      body: jsonEncode(commande.toJson()),
    );
    _assertOk(response);
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return CommandeModel.fromJson(json['commande'] as Map<String, dynamic>? ?? json);
  }

  Future<List<CommandeModel>> fetchCommandesByCustomer(int customerId) async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/customers/$customerId/commandes'),
      headers: _headers,
    );
    _assertOk(response);
    final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map((e) => CommandeModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<CommandeModel>> fetchCommandesByLivreur(int livreurId) async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/livreurs/$livreurId/commandes'),
      headers: _headers,
    );
    _assertOk(response);
    final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map((e) => CommandeModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<CommandeModel> updateCommandeStatus(
      int commandeId, CommandeStatus status) async {
    final response = await _client.patch(
      Uri.parse('$_baseUrl/commandes/$commandeId/status'),
      headers: _headers,
      body: jsonEncode({'status': status.apiValue}),
    );
    _assertOk(response);
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return CommandeModel.fromJson(json['commande'] as Map<String, dynamic>? ?? json);
  }

  // ── Private helpers ─────────────────────────────────────────
  void _assertOk(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      Map<String, dynamic> body = {};
      try { body = jsonDecode(response.body) as Map<String, dynamic>; } catch (_) {}
      throw ApiException(
        statusCode: response.statusCode,
        message: body['message'] as String? ?? 'API Error ${response.statusCode}',
      );
    }
  }
}

class ApiException implements Exception {
  final int statusCode;
  final String message;

  const ApiException({required this.statusCode, required this.message});

  @override
  String toString() => 'ApiException($statusCode): $message';
}
