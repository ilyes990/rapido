// lib/viewmodels/auth_viewmodel.dart
// ─────────────────────────────────────────────────────────────
//  Handles authentication state, role selection, and persistence.
//  Consumed by: LoginView, RegisterView, RoleSelectionView
// ─────────────────────────────────────────────────────────────
import 'package:flutter/foundation.dart';
import '../models/customer_model.dart';
import '../models/livreur_model.dart';
import '../services/auth_service.dart';

enum AuthStatus { idle, loading, success, error }

class AuthViewModel extends ChangeNotifier {
  final AuthService _authService;

  AuthViewModel({AuthService? authService})
      : _authService = authService ?? AuthService();

  // ── State ───────────────────────────────────────────────────
  AuthStatus _status = AuthStatus.idle;
  String? _errorMessage;
  String? _token;
  UserRole? _role;

  // Exactly one of these will be non-null after auth
  CustomerModel? _customer;
  LivreurModel? _livreur;

  // ── Getters ─────────────────────────────────────────────────
  AuthStatus get status       => _status;
  String?    get errorMessage => _errorMessage;
  String?    get token        => _token;
  UserRole?  get role         => _role;
  CustomerModel? get customer => _customer;
  LivreurModel?  get livreur  => _livreur;

  bool get isLoggedIn  => _token != null;
  bool get isCustomer  => _role == UserRole.customer;
  bool get isLivreur   => _role == UserRole.livreur;
  bool get isLoading   => _status == AuthStatus.loading;

  /// Customer has GPS coordinates set
  bool get customerHasLocation =>
      _customer != null && _customer!.hasLocation;

  // ── Register ────────────────────────────────────────────────
  Future<void> register({
    required String nom,
    required String tel,
    required String email,
    required String password,
  }) async {
    _setLoading();
    try {
      final json = await _authService.register(
        nom:      nom,
        tel:      tel,
        email:    email,
        password: password,
      );
      // Server returns a token + user object
      _token    = json['token'] as String?;
      _customer = AuthService.customerFromJson(json);
      _status   = AuthStatus.success;
      _errorMessage = null;
      notifyListeners();
    } on AuthException catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError('Une erreur inattendue s\'est produite.');
    }
  }

  // ── Login ───────────────────────────────────────────────────
  Future<void> login({
    required String email,
    required String password,
  }) async {
    _setLoading();
    try {
      final json = await _authService.login(email: email, password: password);
      _token    = json['token'] as String?;
      _customer = AuthService.customerFromJson(json);
      _status   = AuthStatus.success;
      _errorMessage = null;
      notifyListeners();
    } on AuthException catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError('Une erreur inattendue s\'est produite.');
    }
  }

  // ── Role Selection ──────────────────────────────────────────
  /// Called after login/register — user picks Customer or Livreur.
  Future<void> selectRole(UserRole role) async {
    _role = role;

    // If they chose livreur, convert the user object
    if (role == UserRole.livreur && _customer != null) {
      _livreur = LivreurModel(
        nom:   _customer!.nom,
        tel:   _customer!.tel,
        email: _customer!.email,
      );
      _customer = null;
    }

    // Persist
    await _authService.saveSession(
      token:    _token ?? '',
      role:     role,
      userId:   _customer?.id ?? _livreur?.id ?? 0,
      userJson: _customer?.toJson() ?? _livreur?.toJson() ?? {},
    );
    notifyListeners();
  }

  // ── Restore session ─────────────────────────────────────────
  Future<void> tryRestoreSession() async {
    final session = await _authService.loadSession();
    if (session.token != null && session.role != null && session.userJson != null) {
      _token = session.token;
      _role  = session.role;
      if (_role == UserRole.customer) {
        _customer = CustomerModel.fromJson(session.userJson!);
      } else {
        _livreur = LivreurModel.fromJson(session.userJson!);
      }
      _status = AuthStatus.success;
      notifyListeners();
    }
  }

  // ── Update customer location ────────────────────────────────
  void setCustomerLocation(String latLng) {
    if (_customer == null) return;
    _customer = _customer!.copyWith(location: latLng);
    // Persist updated user
    _authService.saveSession(
      token:    _token ?? '',
      role:     UserRole.customer,
      userId:   _customer!.id ?? 0,
      userJson: _customer!.toJson(),
    );
    // Also push to API
    if (_customer!.id != null && _token != null) {
      _authService.updateCustomerLocation(
        customerId: _customer!.id!,
        location:   latLng,
        token:      _token!,
      ).catchError((_) {}); // best-effort
    }
    notifyListeners();
  }

  // ── Logout ──────────────────────────────────────────────────
  Future<void> logout() async {
    await _authService.clearSession();
    _token    = null;
    _role     = null;
    _customer = null;
    _livreur  = null;
    _status   = AuthStatus.idle;
    notifyListeners();
  }

  // ── Helpers ─────────────────────────────────────────────────
  void clearError() {
    _errorMessage = null;
    _status = AuthStatus.idle;
    notifyListeners();
  }

  void _setLoading() {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();
  }

  void _setError(String msg) {
    _status = AuthStatus.error;
    _errorMessage = msg;
    notifyListeners();
  }
}
