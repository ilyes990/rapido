// lib/viewmodels/home_viewmodel.dart
// ─────────────────────────────────────────────────────────────
//  Drives the Customer Home screen: categories list.
// ─────────────────────────────────────────────────────────────
import 'package:flutter/foundation.dart';
import '../models/plat_model.dart';
import '../services/api_service.dart';

enum HomeStatus { idle, loading, success, error }

class HomeViewModel extends ChangeNotifier {
  final ApiService _apiService;

  HomeViewModel({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  // ── State ───────────────────────────────────────────────────
  HomeStatus _status = HomeStatus.idle;
  String? _errorMessage;
  List<CategorieModel> _categories = [];
  CategorieModel? _selectedCategorie;

  // ── Getters ─────────────────────────────────────────────────
  HomeStatus get status              => _status;
  String? get errorMessage           => _errorMessage;
  List<CategorieModel> get categories => _categories;
  CategorieModel? get selectedCategorie => _selectedCategorie;
  bool get isLoading => _status == HomeStatus.loading;

  // ── Load categories ─────────────────────────────────────────
  Future<void> loadCategories() async {
    if (_categories.isNotEmpty) return; // already loaded

    _status = HomeStatus.loading;
    notifyListeners();

    try {
      _categories = await _apiService.fetchCategories();
      _status     = HomeStatus.success;
    } catch (_) {
      // Fallback to hard-coded defaults if API is unavailable
      _categories = CategorieModel.defaults;
      _status     = HomeStatus.success;
    }
    notifyListeners();
  }

  // ── Category selection ──────────────────────────────────────
  void selectCategorie(CategorieModel cat) {
    _selectedCategorie = cat;
    notifyListeners();
  }
}
