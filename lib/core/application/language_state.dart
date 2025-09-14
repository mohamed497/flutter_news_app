part of 'language_cubit.dart';

class LanguageState {
  final AppLocale appLocale;
  final Locale locale;

  LanguageState(this.appLocale) : locale = Locale(appLocale.code);
}
