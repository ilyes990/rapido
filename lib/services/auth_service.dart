// lib/services/auth_service.dart
// ─────────────────────────────────────────────────────────────
//  All HTTP auth calls (login, register) live here.
//  Replace [baseUrl] with your actual API endpoint.
// ─────────────────────────────────────────────────────────────
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/customer_model.dart';
import '../models/livreur_model.dart';

/// The role a user selects after authentication.
enum UserRole { customer, livreur }

class AuthService {
  // ── Configuration ──────────────────────────────────────────
  static const String _baseUrl = 'https://your-api.example.com/api';

  static const String _keyToken    = 'sahel_token';
  static const String _keyRole     = 'sahel_role';
  static const String _keyUserId   = 'sahel_user_id';
  static const String _keyUserJson = 'sahel_user_json';

  // ── Internal ────────────────────────────────────────────────
  final http.Client _client;

  AuthService({http.Client? client}) : _client = client ?? http.Client();

  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Accept':       'application/json',
  };

  // ── Register ────────────────────────────────────────────────
  /// Registers a new user. Returns the raw JSON map from the server.
  /// The [tel] field is mandatory for the dialer feature.
  Future<Map<String, dynamic>> register({
    required String nom,
    required String tel,
    required String email,
    required String password,
  }) async {
    final response = await _client.post(
      Uri.parse('$_baseUrl/register'),
      headers: _headers,
      body: jsonEncode({
        'nom':      nom,
        'tel':      tel,
        'email':    email,
        'password': password,
      }),
    );

    final body = _decode(response);
    if (response.statusCode == 200 || response.statusCode == 201) {
      return body;
    }
    throw AuthException(body['message'] as String? ?? 'Erreur d\'inscription');
  }

  // ── Login ───────────────────────────────────────────────────
  /// Logs in with email + password. Returns the raw JSON map.
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await _client.post(
      Uri.parse('$_baseUrl/login'),
      headers: _headers,
      body: jsonEncode({'email': email, 'password': password}),
    );

    final body = _decode(response);
    if (response.statusCode == 200) {
      return body;
    }
    throw AuthException(body['message'] as String? ?? 'Identifiants incorrects');
  }

  // ── Persistence ─────────────────────────────────────────────
  Future<void> saveSession({
    required String token,
    required UserRole role,
    required int userId,
    required Map<String, dynamic> userJson,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyToken,    token);
    await prefs.setString(_keyRole,     role.name);
    await prefs.setInt(_keyUserId,      userId);
    await prefs.setString(_keyUserJson, jsonEncode(userJson));
  }

  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyToken);
    await prefs.remove(_keyRole);
    await prefs.remove(_keyUserId);
    await prefs.remove(_keyUserJson);
  }

  Future<({String? token, UserRole? role, Map<String, dynamic>? userJson})>
      loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final token    = prefs.getString(_keyToken);
    final roleStr  = prefs.getString(_keyRole);
    final userStr  = prefs.getString(_keyUserJson);

    UserRole? role;
    if (roleStr == UserRole.customer.name) role = UserRole.customer;
    if (roleStr == UserRole.livreur.name)  role = UserRole.livreur;

    Map<String, dynamic>? userJson;
    if (userStr != null) {
      userJson = jsonDecode(userStr) as Map<String, dynamic>;
    }

    return (token: token, role: role, userJson: userJson);
  }

  Future<bool> get isLoggedIn async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_keyToken);
  }

  // ── Update location (customer) ──────────────────────────────
  Future<void> updateCustomerLocation({
    required int customerId,
    required String location,
    required String token,
  }) async {
    final response = await _client.patch(
      Uri.parse('$_baseUrl/customers/$customerId/location'),
      headers: {
        ..._headers,
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'location': location}),
    );
    if (response.statusCode != 200) {
      final body = _decode(response);
      throw AuthException(
          body['message'] as String? ?? 'Impossible de sauvegarder la position');
    }
  }

  // ── Factory helpers ─────────────────────────────────────────
  static CustomerModel customerFromJson(Map<String, dynamic> json) =>
      CustomerModel.fromJson(json['customer'] as Map<String, dynamic>? ?? json);

  static LivreurModel livreurFromJson(Map<String, dynamic> json) =>
      LivreurModel.fromJson(json['livreur'] as Map<String, dynamic>? ?? json);

  // ── Private helpers ─────────────────────────────────────────
  Map<String, dynamic> _decode(http.Response response) {
    try {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } catch (_) {
      return {};
    }
  }
}

class AuthException implements Exception {
  final String message;
  const AuthException(this.message);

  @override
  String toString() => 'AuthException: $message';
}
