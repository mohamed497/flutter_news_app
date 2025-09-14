import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/core/core_ui/theme/theme_prefs.dart';

@injectable
class ThemeCubit extends Cubit<ThemeMode> {
  final ThemePrefs _prefs;

  ThemeCubit(this._prefs) : super(ThemeMode.system);

  loadTheme() {
    emit(_prefs.loadTheme());
  }

  toggleTheme() async {
    final newMode = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    await _prefs.saveTheme(newMode);
    emit(newMode);
  }

  Future clearTheme() async {
    await _prefs.clearTheme();
    emit(ThemeMode.system);
  }
}
