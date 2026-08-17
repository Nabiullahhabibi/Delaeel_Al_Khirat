import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/localization/app_localizations.dart';
import '../../viewmodel/font_settings_viewmodel.dart';
import '../../viewmodel/locale_viewmodel.dart';
import '../../viewmodel/theme_viewmodel.dart';
import 'about_us_screen.dart';
import '../widgets/responsive_padding.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeViewModel>();
    final fontSettings = context.watch<FontSettingsViewModel>();
    final localeProvider = context.watch<LocaleViewModel>();
    final t = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(t.t('settings')),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: ResponsivePadding(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Section(
              title: t.t('appearance'),
              child: SwitchListTile(
                value: themeProvider.isDarkMode,
                onChanged: (_) => themeProvider.toggleTheme(),
                title: Text(t.t('dark_mode')),
              ),
            ),
            const SizedBox(height: 16),
            _Section(
              title: t.t('font_size_global'),
              child: Slider(
                value: fontSettings.fontScale,
                min: 0.9,
                max: 1.4,
                divisions: 5,
                label: fontSettings.fontScale.toStringAsFixed(1),
                onChanged: fontSettings.setFontScale,
              ),
            ),
            const SizedBox(height: 16),
            _Section(
              title: t.t('font'),
              child: DropdownButtonFormField<String?>(
                value: fontSettings.fontFamily ?? 'Scheherazade New',
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  labelText: t.t('choose_font'),
                ),
                items: [
                  DropdownMenuItem(
                    value: 'Scheherazade New',
                    child: Text('${t.t('default_font')} (Scheherazade New)'),
                  ),
                  DropdownMenuItem(
                    value: 'AmiriQuran',
                    child: Text('AmiriQuran'),
                  ),
                  DropdownMenuItem(value: 'Cairo', child: Text('Cairo')),
                  DropdownMenuItem(value: 'Tajawal', child: Text('Tajawal')),
                ],
                onChanged: fontSettings.setFontFamily,
              ),
            ),
            const SizedBox(height: 16),
            _Section(
              title: t.t('language'),
              child: DropdownButtonFormField<Locale>(
                value: localeProvider.locale ?? const Locale('ps'),
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  labelText: t.t('choose_language'),
                ),
                items: [
                  DropdownMenuItem(value: Locale('ps'), child: Text('پښتو')),
                  DropdownMenuItem(value: Locale('ar'), child: Text('العربية')),
                  DropdownMenuItem(value: Locale('fa'), child: Text('دری')),
                  DropdownMenuItem(value: Locale('en'), child: Text('English')),
                ],
                onChanged: (locale) {
                  if (locale == null) return;
                  localeProvider.setLocale(locale);
                },
              ),
            ),
            const SizedBox(height: 24),

            _Section(
              title: t.t('about_section'),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: Text(t.t('about_us')),
                  subtitle: Text(t.t('about_short')),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AboutUsScreen()),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;

  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}
