import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/core/shared_pref/shared_pref_keys.dart';
import 'package:news_app/core/shared_pref/shared_prefs_helper.dart';

@lazySingleton
class ThemePrefs {
  final SharedPrefHelper _prefs;

  ThemePrefs(this._prefs);

  Future saveTheme(ThemeMode mode) async {
    await _prefs.setInt(SharedPrefKeys.themeMode.name, mode.index);
  }

  ThemeMode loadTheme() {
    final index = _prefs.getInt(SharedPrefKeys.themeMode.name);
    if (index == null) return ThemeMode.system;
    return ThemeMode.values[index];
  }

  Future clearTheme() async {
    await _prefs.remove(SharedPrefKeys.themeMode.name);
  }
}
