import 'package:flutter/material.dart';
import '../model/settings_repository.dart';

class ThemeViewModel extends ChangeNotifier {
  final SettingsRepository repository;
  ThemeMode _themeMode = ThemeMode.system;

  ThemeViewModel({required this.repository});

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  Future<void> load() async {
    _themeMode = repository.loadThemeMode();
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    repository.saveThemeMode(_themeMode);
    notifyListeners();
  }

  void toggleTheme() {
    _themeMode = isDarkMode ? ThemeMode.light : ThemeMode.dark;
    repository.saveThemeMode(_themeMode);
    notifyListeners();
  }
}
