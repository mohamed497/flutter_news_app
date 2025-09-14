import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'News App';

  @override
  String get newsTitle => 'Latest News';

  @override
  String get retry => 'Retry';

  @override
  String get noArticles => 'No articles available';

  @override
  String get search_screen_title => 'Search';

  @override
  String get search_screen_hint_text_search => 'Search articles...';

  @override
  String get search_screen_no_results_found => 'No results found';

  @override
  String get news_card_widget_unknown_author => 'Unknown author';

  @override
  String get news_screen_no_articles_available => 'No articles available';
}
