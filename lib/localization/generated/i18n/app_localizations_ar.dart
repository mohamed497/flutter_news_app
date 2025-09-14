import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'تطبيق الأخبار';

  @override
  String get newsTitle => 'آخر الأخبار';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get noArticles => 'لا توجد مقالات متاحة';

  @override
  String get search_screen_title => 'بحث';

  @override
  String get search_screen_hint_text_search => 'بحث في المقالات...';

  @override
  String get search_screen_no_results_found => 'لم يتم العثور على نتائج';

  @override
  String get news_card_widget_unknown_author => 'مؤلف غير معروف';

  @override
  String get news_screen_no_articles_available => 'لا توجد مقالات متاحة';
}
