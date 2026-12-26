import 'package:material_ui/material_ui.dart';

/// Provider #2.
///
/// Why this class exists for the lesson: one provider needs no MultiProvider.
/// The moment a second one appears, nesting ChangeNotifierProvider inside
/// ChangeNotifierProvider gets ugly — and MultiProvider becomes obvious.
class ThemeProvider extends ChangeNotifier {
  bool _isDark = false;
  double _textScale = 1.0;

  bool get isDark => _isDark;
  double get textScale => _textScale;

  ThemeMode get mode => _isDark ? ThemeMode.dark : ThemeMode.light;

  void toggleDark() {
    _isDark = !_isDark;
    notifyListeners();
  }

  void setTextScale(double value) {
    _textScale = value;
    notifyListeners();
  }
}
