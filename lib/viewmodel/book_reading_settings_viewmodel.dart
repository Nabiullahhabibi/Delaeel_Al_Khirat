import 'package:flutter/material.dart';
import '../model/settings_repository.dart';

class BookReadingSettingsViewModel extends ChangeNotifier {
  final SettingsRepository repository;

  BookReadingSettingsViewModel({required this.repository});

  double _fontScale = 1.0;
  Color _textColor = Colors.black;

  double get fontScale => _fontScale;
  Color get textColor => _textColor;

  Future<void> load() async {
    _fontScale = repository.loadBookFontScale();
    _textColor = repository.loadBookTextColor();
    notifyListeners();
  }

  void setFontScale(double value) {
    if (_fontScale == value) return;
    _fontScale = value;
    repository.saveBookFontScale(_fontScale);
    notifyListeners();
  }

  void setTextColor(Color color) {
    if (_textColor == color) return;
    _textColor = color;
    repository.saveBookTextColor(_textColor);
    notifyListeners();
  }
}
