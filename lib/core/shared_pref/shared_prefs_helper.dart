import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class SharedPrefHelper {
  final SharedPreferences _prefs;

  SharedPrefHelper(this._prefs);

  Future setString(String key, String value) async =>
      _prefs.setString(key, value);

  Future setInt(String key, int value) async => _prefs.setInt(key, value);

  Future setBool(String key, bool value) async => _prefs.setBool(key, value);

  Future setDouble(String key, double value) async =>
      _prefs.setDouble(key, value);

  String? getString(String key) => _prefs.getString(key);

  int? getInt(String key) => _prefs.getInt(key);

  bool? getBool(String key) => _prefs.getBool(key);

  double? getDouble(String key) => _prefs.getDouble(key);

  Future remove(String key) async => _prefs.remove(key);

  Future clear() async => _prefs.clear();

  bool containsKey(String key) => _prefs.containsKey(key);
}
