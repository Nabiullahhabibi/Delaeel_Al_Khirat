import 'package:flutter/material.dart';
import '../model/settings_repository.dart';

class LocaleViewModel extends ChangeNotifier {
  final SettingsRepository repository;
  Locale? _locale;

  LocaleViewModel({required this.repository});

  Locale? get locale => _locale;

  Future<void> load() async {
    final String? tag = repository.loadLocaleTag();
    if (tag == null || tag.isEmpty) {
      _locale = const Locale('ps');
    } else {
      final parts = tag.split('_');
      final String language = parts[0];
      _locale = Locale(language);
    }
    notifyListeners();
  }

  void setLocale(Locale locale) {
    if (_locale == locale) return;
    _locale = locale;
    repository.saveLocale(_localeTag(locale));
    notifyListeners();
  }

  void clearLocale() {
    _locale = const Locale('ps');
    repository.saveLocale(_localeTag(_locale!));
    notifyListeners();
  }

  String _localeTag(Locale locale) {
    return locale.countryCode == null || locale.countryCode!.isEmpty
        ? locale.languageCode
        : '${locale.languageCode}_${locale.countryCode}';
  }
}
