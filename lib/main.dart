import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'model/book_local_data_source.dart';
import 'model/book_repository.dart';
import 'model/book_user_repository.dart';
import 'model/settings_repository.dart';
import 'model/tasbeeh_repository.dart';
import 'utils/localization/app_localizations.dart';
import 'utils/localization/fallback_localizations.dart';
import 'utils/themes/app_theme.dart';
import 'view/routes/app_router.dart';
import 'view/routes/app_routes.dart';
import 'viewmodel/book_pages_viewmodel.dart';
import 'viewmodel/book_reading_settings_viewmodel.dart';
import 'viewmodel/book_user_viewmodel.dart';
import 'viewmodel/font_settings_viewmodel.dart';
import 'viewmodel/locale_viewmodel.dart';
import 'viewmodel/tasbeeh_viewmodel.dart';
import 'viewmodel/theme_viewmodel.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final settingsRepository = SettingsRepository(prefs: prefs);
  final bookUserRepository = BookUserRepository(prefs: prefs);
  final tasbeehRepository = TasbeehRepository(prefs: prefs);
  final bookRepository = BookRepository(localDataSource: BookLocalDataSource());

  final themeViewModel = ThemeViewModel(repository: settingsRepository);
  final fontViewModel = FontSettingsViewModel(repository: settingsRepository);
  final bookReadingViewModel = BookReadingSettingsViewModel(
    repository: settingsRepository,
  );
  final localeViewModel = LocaleViewModel(repository: settingsRepository);
  final tasbeehViewModel = TasbeehViewModel(repository: tasbeehRepository);
  final bookUserViewModel = BookUserViewModel(repository: bookUserRepository);

  await themeViewModel.load();
  await fontViewModel.load();
  await bookReadingViewModel.load();
  await localeViewModel.load();
  await tasbeehViewModel.load();
  await bookUserViewModel.load();

  runApp(
    MultiProvider(
      providers: [
        Provider<BookRepository>(create: (_) => bookRepository),
        ChangeNotifierProvider(
          create: (_) => BookPagesViewModel(repository: bookRepository),
        ),
        ChangeNotifierProvider.value(value: themeViewModel),
        ChangeNotifierProvider.value(value: fontViewModel),
        ChangeNotifierProvider.value(value: bookReadingViewModel),
        ChangeNotifierProvider.value(value: localeViewModel),
        ChangeNotifierProvider.value(value: tasbeehViewModel),
        ChangeNotifierProvider.value(value: bookUserViewModel),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeViewModel = context.watch<ThemeViewModel>();
    final fontSettings = context.watch<FontSettingsViewModel>();
    final localeViewModel = context.watch<LocaleViewModel>();

    return MaterialApp(
      title: "دلائل الخيرات",
      debugShowCheckedModeBanner: false,
      themeMode: themeViewModel.themeMode,
      theme: AppTheme.lightTheme(
        textColor: fontSettings.textColor,
        fontFamily: fontSettings.fontFamily,
      ),
      darkTheme: AppTheme.darkTheme(
        textColor: fontSettings.textColor,
        fontFamily: fontSettings.fontFamily,
      ),
      supportedLocales: const [
        Locale('ps'),
        Locale('ar'),
        Locale('fa'),
        Locale('en'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        FallbackMaterialLocalizations.delegate,
        FallbackWidgetsLocalizations.delegate,
        FallbackCupertinoLocalizations.delegate,
      ],
      locale: localeViewModel.locale ?? const Locale('ps'),
      localeResolutionCallback: (locale, supportedLocales) {
        for (final supported in supportedLocales) {
          if (supported.languageCode == locale?.languageCode &&
              supported.countryCode == locale?.countryCode) {
            return supported;
          }
          if (supported.languageCode == locale?.languageCode) {
            return supported;
          }
        }
        return const Locale('ps');
      },
      builder: (context, child) {
        final fontSettings = context.watch<FontSettingsViewModel>();
        final locale = context.watch<LocaleViewModel>().locale;
        final bool isRtl =
            locale?.languageCode == 'ar' ||
            locale?.languageCode == 'ps' ||
            locale?.languageCode == 'fa';
        return MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaleFactor: fontSettings.fontScale),
          child: Directionality(
            textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
            child: child ?? const SizedBox.shrink(),
          ),
        );
      },
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
