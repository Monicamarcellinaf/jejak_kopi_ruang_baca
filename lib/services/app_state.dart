import 'package:flutter/foundation.dart';
import '../data/spot_data.dart';
import 'auth_service.dart';

class AppState extends ChangeNotifier {
  final AuthService _authService = AuthService();

  String? _currentUserEmail;
  final Set<String> _visitedSpotIds = {};
  SpotItem? _selectedSpot;

  String? get currentUserEmail => _currentUserEmail;
  bool get isLoggedIn => _currentUserEmail != null;
  Set<String> get visitedSpotIds => Set.unmodifiable(_visitedSpotIds);
  SpotItem? get selectedSpot => _selectedSpot;

  int get unlockedBadgeCount => _visitedSpotIds.length;
  int get totalBadgeCount => kSpotList.length;

  bool login(String email, String password) {
    final ok = _authService.login(email, password);
    if (ok) {
      _currentUserEmail = email.trim().toLowerCase();
      notifyListeners();
    }
    return ok;
  }

  bool register(String email, String password) {
    final ok = _authService.register(email, password);
    if (ok) {
      _currentUserEmail = email.trim().toLowerCase();
      notifyListeners();
    }
    return ok;
  }

  void logout() {
    _currentUserEmail = null;
    _selectedSpot = null;
    notifyListeners();
  }

  void toggleVisited(String spotId) {
    if (_visitedSpotIds.contains(spotId)) {
      _visitedSpotIds.remove(spotId);
    } else {
      _visitedSpotIds.add(spotId);
    }
    notifyListeners();
  }

  void selectSpot(SpotItem spot) {
    _selectedSpot = spot;
    notifyListeners();
  }
}
