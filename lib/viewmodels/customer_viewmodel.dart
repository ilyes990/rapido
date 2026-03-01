// lib/viewmodels/customer_viewmodel.dart
// ─────────────────────────────────────────────────────────────
//  Handles GPS location capture for the mandatory setup screen.
// ─────────────────────────────────────────────────────────────
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import '../viewmodels/auth_viewmodel.dart';

enum LocationStatus { idle, loading, success, error, permissionDenied }

class CustomerViewModel extends ChangeNotifier {
  final AuthViewModel _authViewModel;

  CustomerViewModel(this._authViewModel);

  // ── State ───────────────────────────────────────────────────
  LocationStatus _locationStatus = LocationStatus.idle;
  String? _locationError;

  // Staging area — user pans map to confirm before saving
  double _stagedLat = 36.7538; // default: Algiers
  double _stagedLng = 3.0588;

  // ── Getters ─────────────────────────────────────────────────
  LocationStatus get locationStatus => _locationStatus;
  String? get locationError => _locationError;
  double get stagedLat => _stagedLat;
  double get stagedLng => _stagedLng;
  bool get isLocating => _locationStatus == LocationStatus.loading;

  /// Returns "lat,lng" string for the staged pin
  String get stagedLocationString =>
      '$_stagedLat,$_stagedLng';

  // ── Auto-locate (GPS) ───────────────────────────────────────
  Future<void> autoLocate() async {
    _locationStatus = LocationStatus.loading;
    _locationError  = null;
    notifyListeners();

    try {
      final permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        final req = await Geolocator.requestPermission();
        if (req == LocationPermission.denied ||
            req == LocationPermission.deniedForever) {
          _locationStatus = LocationStatus.permissionDenied;
          _locationError  = 'Permission de localisation refusée.';
          notifyListeners();
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        _locationStatus = LocationStatus.permissionDenied;
        _locationError  = 'Activez la localisation dans les paramètres.';
        notifyListeners();
        return;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      _stagedLat      = pos.latitude;
      _stagedLng      = pos.longitude;
      _locationStatus = LocationStatus.success;
      notifyListeners();
    } catch (e) {
      _locationStatus = LocationStatus.error;
      _locationError  = 'Impossible d\'obtenir votre position.';
      notifyListeners();
    }
  }

  // ── Manual pin update (map camera move) ────────────────────
  void updateStagedPin(double lat, double lng) {
    _stagedLat = lat;
    _stagedLng = lng;
    notifyListeners();
  }

  // ── Confirm & persist ───────────────────────────────────────
  /// Call when the user taps "Confirmer ma position".
  void confirmLocation() {
    _authViewModel.setCustomerLocation(stagedLocationString);
    _locationStatus = LocationStatus.success;
    notifyListeners();
  }

  void clearError() {
    _locationError  = null;
    _locationStatus = LocationStatus.idle;
    notifyListeners();
  }
}
