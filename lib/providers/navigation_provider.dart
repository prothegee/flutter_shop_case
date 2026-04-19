import 'package:flutter/foundation.dart';

/// Navigation Provider - Manages bottom navigation tab index
class NavigationProvider extends ChangeNotifier {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void setIndex(int index) {
    if (_currentIndex != index) {
      _currentIndex = index;
      notifyListeners();
    }
  }

  void goToHome() => setIndex(0);
  void goToItems() => setIndex(1);
  void goToCart() => setIndex(2);
  void goToProfile() => setIndex(3);
}
