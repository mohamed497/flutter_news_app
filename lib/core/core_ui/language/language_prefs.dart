import 'package:injectable/injectable.dart';
import 'package:news_app/core/index.dart';
import 'package:news_app/core/shared_pref/shared_pref_keys.dart';

@lazySingleton
class LanguagePrefs {
  final SharedPrefHelper _prefs;

  LanguagePrefs(this._prefs);

  Future<void> saveLanguage(AppLocale locale) async {
    await _prefs.setString(SharedPrefKeys.language.name, locale.code);
  }

  AppLocale loadLanguage() {
    final code = _prefs.getString(SharedPrefKeys.language.name) ?? "en";
    return AppLocaleX.fromCode(code);
  }

  Future<void> clearLanguage() async {
    await _prefs.remove(SharedPrefKeys.language.name);
  }
}
