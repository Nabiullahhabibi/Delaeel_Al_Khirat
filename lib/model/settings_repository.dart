import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsRepository {
  static const String _themeModeKey = 'theme_mode';
  static const String _fontScaleKey = 'font_scale';
  static const String _textColorKey = 'text_color';
  static const String _fontFamilyKey = 'font_family';
  static const String _bookFontScaleKey = 'book_font_scale';
  static const String _bookTextColorKey = 'book_text_color';
  static const String _localeKey = 'app_locale';

  final SharedPreferences prefs;

  SettingsRepository({required this.prefs});

  Future<void> saveThemeMode(ThemeMode mode) async {
    await prefs.setInt(_themeModeKey, mode.index);
  }

  ThemeMode loadThemeMode() {
    final int? index = prefs.getInt(_themeModeKey);
    if (index == null || index < 0 || index >= ThemeMode.values.length) {
      return ThemeMode.system;
    }
    return ThemeMode.values[index];
  }

  Future<void> saveFontScale(double scale) async {
    await prefs.setDouble(_fontScaleKey, scale);
  }

  double loadFontScale() {
    return prefs.getDouble(_fontScaleKey) ?? 1.0;
  }

  Future<void> saveTextColor(Color color) async {
    await prefs.setInt(_textColorKey, color.value);
  }

  Color loadTextColor() {
    final int? value = prefs.getInt(_textColorKey);
    return value == null ? Colors.black : Color(value);
  }

  Future<void> saveFontFamily(String? family) async {
    if (family == null || family.isEmpty) {
      await prefs.remove(_fontFamilyKey);
      return;
    }
    await prefs.setString(_fontFamilyKey, family);
  }

  String? loadFontFamily() {
    return prefs.getString(_fontFamilyKey);
  }

  Future<void> saveBookFontScale(double scale) async {
    await prefs.setDouble(_bookFontScaleKey, scale);
  }

  double loadBookFontScale() {
    return prefs.getDouble(_bookFontScaleKey) ?? 1.0;
  }

  Future<void> saveBookTextColor(Color color) async {
    await prefs.setInt(_bookTextColorKey, color.value);
  }

  Color loadBookTextColor() {
    final int? value = prefs.getInt(_bookTextColorKey);
    return value == null ? Colors.black : Color(value);
  }

  Future<void> saveLocale(String? localeTag) async {
    if (localeTag == null || localeTag.isEmpty) {
      await prefs.remove(_localeKey);
      return;
    }
    await prefs.setString(_localeKey, localeTag);
  }

  String? loadLocaleTag() {
    return prefs.getString(_localeKey);
  }
}
