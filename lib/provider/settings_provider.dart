import 'package:material_ui/material_ui.dart';

/// Provider #3 — and the important one.
///
/// PostProvider needs to know how many posts to fetch. That number lives
/// HERE. One provider depending on another is exactly the problem
/// ChangeNotifierProxyProvider solves.
class SettingsProvider extends ChangeNotifier {
  int _postLimit = 15;
  bool _onlyFavorites = false;

  int get postLimit => _postLimit;
  bool get onlyFavorites => _onlyFavorites;

  void setPostLimit(int value) {
    if (value == _postLimit) return;
    _postLimit = value;
    notifyListeners();
  }

  void toggleOnlyFavorites() {
    _onlyFavorites = !_onlyFavorites;
    notifyListeners();
  }
}
