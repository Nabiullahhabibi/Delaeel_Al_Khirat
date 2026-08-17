import 'package:flutter/material.dart';
import '../model/settings_repository.dart';

class FontSettingsViewModel extends ChangeNotifier {
  final SettingsRepository repository;
  double _fontScale = 1.0;
  Color _textColor = Colors.black;
  String? _fontFamily;

  FontSettingsViewModel({required this.repository});

  double get fontScale => _fontScale;
  Color get textColor => _textColor;
  String? get fontFamily => _fontFamily;

  Future<void> load() async {
    _fontScale = repository.loadFontScale();
    _textColor = repository.loadTextColor();
    _fontFamily = repository.loadFontFamily();
    if (_fontFamily == null || _fontFamily!.isEmpty) {
      _fontFamily = 'Scheherazade New';
    }
    notifyListeners();
  }

  void setFontScale(double value) {
    if (_fontScale == value) return;
    _fontScale = value;
    repository.saveFontScale(_fontScale);
    notifyListeners();
  }

  void setTextColor(Color color) {
    if (_textColor == color) return;
    _textColor = color;
    repository.saveTextColor(_textColor);
    notifyListeners();
  }

  void setFontFamily(String? family) {
    if (_fontFamily == family) return;
    _fontFamily = family;
    repository.saveFontFamily(_fontFamily);
    notifyListeners();
  }
}
