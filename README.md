# Dala'il al-Khayrat

A multilingual Flutter companion app for reading Islamic books and keeping dhikr with a digital Tasbeeh counter. The app is designed for a focused, accessible reading experience in Pashto, Arabic, Dari, and English.

## Features

- Browse **Dala'il al-Khayrat** and **Hizb al-Bahr** content bundled with the app.
- Read individual book pages with adjustable font size and text colour.
- Automatic white book text in dark mode for clear contrast.
- Bookmark pages and continue from the last page you read.
- Digital Tasbeeh counter with saved progress.
- Light and dark themes.
- Four interface languages: Pashto, Arabic, Dari, and English.
- Choose from Scheherazade New, Amiri Quran, Cairo, and Tajawal fonts.
- Preferences and reading progress saved locally on the device.

## Technology

| Area | Used in this project |
| --- | --- |
| Framework | Flutter / Dart |
| State management | Provider |
| Local storage | Shared Preferences |
| Responsive UI | responsive_framework |
| Typography | Google Fonts and bundled Arabic fonts |
| Content | Local JSON files in `assets/json/` |

## Project structure

```text
lib/
├── model/       # Data models, repositories, and local data sources
├── utils/       # Theme and localization helpers
├── view/        # Screens, widgets, and navigation routes
└── viewmodel/   # Provider-based application state

assets/
├── fonts/       # Reading and interface fonts
├── images/      # App artwork
└── json/        # Bundled book content
```

## Getting started

### Requirements

- Flutter SDK compatible with Dart `^3.7.0`
- Android Studio or VS Code with the Flutter and Dart extensions
- An Android device/emulator, or another supported Flutter target

### Run locally

```bash
flutter pub get
flutter run
```

### Check the code

```bash
flutter analyze
flutter test
```

## Android release

Google Play updates must target Android 16 (API level 36). This project is configured with `compileSdk = 36` and `targetSdk = 36` in `android/app/build.gradle.kts`.

Before building, install **Android API 36** and the latest **Android SDK Build-Tools 36.x** from Android Studio: **Tools → SDK Manager**.

Update the app version in `pubspec.yaml` before every Play Store upload. The number after `+` is the Android version code and must be greater than the version code already published on Google Play.

Build a production app bundle:

```bash
flutter build appbundle --release
```

The bundle will be created at:

```text
build/app/outputs/bundle/release/app-release.aab
```

## Content and contributions

Book content is stored in `assets/json/book_1.json` and `assets/json/book_2.json`. Please review any religious text carefully before publishing changes.

Contributions are welcome. Keep changes focused, run `flutter analyze` and `flutter test`, and include a clear description of the change.

## License

No license has been added yet. Add a `LICENSE` file before distributing or reusing this source code.
