import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const Map<String, Map<String, String>> _values = {
    'ps': {
      'app_title': 'دعاوې او تسبیح',
      'splash_subtitle': 'ذکرونه او دعاګانې',
      'books': 'کتابونه',
      'tasbeeh': 'تسبیح',
      'tasbeeh_counter': 'د تسبیح شمار',
      'tasbeeh_easy': 'د ورځني کارونې لپاره ساده',
      'settings': 'تنظیمات',
      'appearance': 'بڼه',
      'dark_mode': 'توره بڼه',
      'font_size_global': 'د عمومي خط اندازه',
      'font': 'فونټ',
      'choose_font': 'فونټ وټاکئ',
      'default_font': 'اصلي فونټ',
      'language': 'ژبه',
      'choose_language': 'ژبه وټاکئ',
      'search_hint': 'په دعاګانو کې لټون...',
      'no_results': 'پايلې نشته',
      'count': 'شمېر',
      'elapsed': 'له پیل راهیسې وخت',
      'tasbeeh_button': 'تسبیح',
      'reset': 'صفر کول',
      'reset_count': 'شمار صفر',
      'reset_time': 'وخت صفر',
      'pause': 'تم',
      'resume': 'ادامه',
      'streak': 'د ورځو لړۍ',
      'best_streak': 'تر ټولو اوږده لړۍ',
      'reading_settings': 'د لوستلو تنظیمات',
      'done': 'ښه',
      'font_size': 'د خط اندازه',
      'text_color': 'د متن رنګ',
      'resume_reading': 'لوستل بیا پیل',
      'page': 'پاڼه',
      'book1_title': 'دلائل الخيرات',
      'book1_subtitle': 'منتخب ذکرونه او دعاګانې',
      'book2_title': 'حزب البحر',
      'book2_subtitle': 'د امام شاذلي اوراد',
      'about_section': 'په اړه',
      'about_us': 'زموږ په اړه',
      'about_short': 'د دې اپلیکیشن په اړه نور معلومات',
      'about_tagline': 'عصري اسلامي لوستل او تسبیح تجربه',
      'about_app_title': 'د اپلیکیشن په اړه',
      'about_app_desc':
          'دا اپلیکیشن د اسلامي کتابونو لوستلو او ډیجیټل تسبیح لپاره په عصري او کاروونکي دوستانه بڼه جوړ شوی دی. دا د ورځني ذکر او روحاني ودې لپاره ډیزاین شوی.',
      'developer_title': 'جوړوونکی',
      'developer_desc':
          'Habibi Developer یو فلاتر پراختیاکوونکی چې عصري اسلامي او تعلیمي اپلیکیشنونه جوړوي.',
      'version': 'نسخه',
      'contact_title': 'اړیکه',
    },
    'ar': {
      'app_title': 'الأدعية والتسبيح',
      'splash_subtitle': 'أذكار وأدعية',
      'books': 'الكتب',
      'tasbeeh': 'التسبيح',
      'tasbeeh_counter': 'عداد التسبيح',
      'tasbeeh_easy': 'سهل وبسيط للاستخدام اليومي',
      'settings': 'الإعدادات',
      'appearance': 'المظهر',
      'dark_mode': 'الوضع الداكن',
      'font_size_global': 'حجم الخط العام',
      'font': 'الخط',
      'choose_font': 'اختر الخط',
      'default_font': 'الخط الافتراضي',
      'language': 'اللغة',
      'choose_language': 'اختر اللغة',
      'search_hint': 'ابحث في الأدعية...',
      'no_results': 'لا توجد نتائج',
      'count': 'العدد',
      'elapsed': 'الوقت منذ البدء',
      'tasbeeh_button': 'تسبيح',
      'reset': 'إعادة التصفير',
      'reset_count': 'تصفير العداد',
      'reset_time': 'تصفير الوقت',
      'pause': 'إيقاف',
      'resume': 'استئناف',
      'streak': 'سلسلة الأيام',
      'best_streak': 'أفضل سلسلة',
      'reading_settings': 'إعدادات القراءة',
      'done': 'تم',
      'font_size': 'حجم الخط',
      'text_color': 'لون النص',
      'resume_reading': 'استئناف القراءة',
      'page': 'صفحة',
      'book1_title': 'دلائل الخيرات',
      'book1_subtitle': 'أذكار وأدعية مختارة',
      'book2_title': 'حزب البحر',
      'book2_subtitle': 'أوراد وأدعية الإمام الشاذلي',
      'about_section': 'حول',
      'about_us': 'حول التطبيق',
      'about_short': 'تعرف أكثر على هذا التطبيق',
      'about_tagline': 'تجربة إسلامية حديثة للقراءة والتسبيح',
      'about_app_title': 'عن التطبيق',
      'about_app_desc':
          'يوفر هذا التطبيق وصولاً سهلاً إلى الكتب الإسلامية وعداد تسبيح رقمي بواجهة نظيفة وعصرية وسهلة الاستخدام. صُمم للاستخدام اليومي والذكر والنمو الروحي.',
      'developer_title': 'المطور',
      'developer_desc':
          'تم تطويره بواسطة Habibi Developer، مطور Flutter شغوف ببناء تطبيقات إسلامية وتعليمية حديثة.',
      'version': 'الإصدار',
      'contact_title': 'التواصل',
    },
    'en': {
      'app_title': 'Duas & Tasbeeh',
      'splash_subtitle': 'Dhikr and duas',
      'books': 'Books',
      'tasbeeh': 'Tasbeeh',
      'tasbeeh_counter': 'Tasbeeh Counter',
      'tasbeeh_easy': 'Simple for daily use',
      'settings': 'Settings',
      'appearance': 'Appearance',
      'dark_mode': 'Dark mode',
      'font_size_global': 'Global font size',
      'font': 'Font',
      'choose_font': 'Choose font',
      'default_font': 'Default font',
      'language': 'Language',
      'choose_language': 'Choose language',
      'search_hint': 'Search in duas...',
      'no_results': 'No results',
      'count': 'Count',
      'elapsed': 'Elapsed time',
      'tasbeeh_button': 'Tasbeeh',
      'reset': 'Reset',
      'reset_count': 'Reset count',
      'reset_time': 'Reset time',
      'pause': 'Pause',
      'resume': 'Resume',
      'streak': 'Streak',
      'best_streak': 'Best streak',
      'reading_settings': 'Reading settings',
      'done': 'Done',
      'font_size': 'Font size',
      'text_color': 'Text color',
      'resume_reading': 'Resume reading',
      'page': 'Page',
      'book1_title': "Dala'il al-Khayrat",
      'book1_subtitle': 'Selected adhkar and supplications',
      'book2_title': 'Hizb al-Bahr',
      'book2_subtitle': 'Litany of Imam al-Shadhili',
      'about_section': 'About',
      'about_us': 'About Us',
      'about_short': 'Learn more about this application',
      'about_tagline': 'Modern Islamic reading & Tasbeeh experience',
      'about_app_title': 'About This App',
      'about_app_desc':
          'This application provides easy access to Islamic books and a digital Tasbeeh counter in a clean, modern and user-friendly interface. It is designed for daily dhikr, reading and spiritual growth.',
      'developer_title': 'Developer',
      'developer_desc':
          'Developed by Habibi Developer. Passionate Flutter developer building modern Islamic and educational applications.',
      'version': 'Version',
      'contact_title': 'Contact',
    },
    'fa': {
      'app_title': 'دعاها و تسبیح',
      'splash_subtitle': 'اذکار و دعاها',
      'books': 'کتاب\u200cها',
      'tasbeeh': 'تسبیح',
      'tasbeeh_counter': 'شمارنده تسبیح',
      'tasbeeh_easy': 'ساده برای استفاده روزانه',
      'settings': 'تنظیمات',
      'appearance': 'نمای ظاهری',
      'dark_mode': 'حالت تاریک',
      'font_size_global': 'اندازه فونت عمومی',
      'font': 'فونت',
      'choose_font': 'فونت را انتخاب کنید',
      'default_font': 'فونت پیش\u200cفرض',
      'language': 'زبان',
      'choose_language': 'زبان را انتخاب کنید',
      'search_hint': 'جستجو در دعاها...',
      'no_results': 'نتیجه\u200cای یافت نشد',
      'count': 'شمار',
      'elapsed': 'زمان سپری\u200cشده',
      'tasbeeh_button': 'تسبیح',
      'reset': 'بازنشانی',
      'reset_count': 'بازنشانی شمار',
      'reset_time': 'بازنشانی زمان',
      'pause': 'توقف',
      'resume': 'ادامه',
      'streak': 'سلسله روزها',
      'best_streak': 'بهترین سلسله',
      'reading_settings': 'تنظیمات خواندن',
      'done': 'تمام',
      'font_size': 'اندازه فونت',
      'text_color': 'رنگ متن',
      'resume_reading': 'ادامه خواندن',
      'page': 'صفحه',
      'book1_title': 'دلائل الخيرات',
      'book1_subtitle': 'اذکار و ادعیه منتخب',
      'book2_title': 'حزب البحر',
      'book2_subtitle': 'اوراد امام شاذلی',
      'about_section': 'درباره',
      'about_us': 'درباره ما',
      'about_short': 'اطلاعات بیشتر درباره این برنامه',
      'about_tagline': 'تجربه مدرن اسلامی برای خواندن و تسبیح',
      'about_app_title': 'درباره برنامه',
      'about_app_desc':
          'این برنامه دسترسی آسان به کتاب‌های اسلامی و شمارنده دیجیتال تسبیح را با رابط کاربری مدرن و ساده فراهم می‌کند. برای ذکر روزانه و رشد معنوی طراحی شده است.',
      'developer_title': 'توسعه‌دهنده',

      'developer_desc':
          'توسعه یافته توسط Habibi Developer، برنامه‌نویس مشتاق Flutter در زمینه برنامه‌های اسلامی و آموزشی.',
      'version': 'نسخه',
      'contact_title': 'تماس',
    },
  };

  String t(String key) {
    final String lang = locale.languageCode;
    return _values[lang]?[key] ?? _values['en']![key] ?? key;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['ps', 'ar', 'en', 'fa'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) {
    return false;
  }
}
