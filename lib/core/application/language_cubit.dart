import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/core/index.dart';

part 'language_state.dart';

@injectable
class LanguageCubit extends Cubit<LanguageState> {
  final LanguagePrefs _prefs;

  LanguageCubit(this._prefs) : super(LanguageState(AppLocale.en)) {
    loadLanguage();
  }

  void loadLanguage() {
    final appLocale = _prefs.loadLanguage();
    emit(LanguageState(appLocale));
  }

  Future<void> changeLanguage(AppLocale appLocale) async {
    await _prefs.saveLanguage(appLocale);
    emit(LanguageState(appLocale));
  }

  Future<void> clearLanguage() async {
    await _prefs.clearLanguage();
    emit(LanguageState(AppLocale.en));
  }
}
