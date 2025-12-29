import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core.dart';

class CacheHelper {
  // Singletons to avoid repeated instance creation
  static const _secureStorage = FlutterSecureStorage();
  static SharedPreferences? _prefs;

  /// Initialize SharedPreferences once to reuse it throughout the class.
  static Future<void> _initPrefs() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  /// Shared Preferences Methods

  /// Set data in SharedPreferences based on type.
  static Future<void> setData(String key, value) async {
    await _initPrefs();
    debugPrint('CacheHelper: setData with key: $key & value: $value');

    if (_prefs == null) {
      return;
    }

    switch (value.runtimeType) {
      case const (String):
        await _prefs!.setString(key, value);
        break;
      case const (int):
        await _prefs!.setInt(key, value);
        break;
      case const (double):
        await _prefs!.setDouble(key, value);
        break;
      case const (bool):
        await _prefs!.setBool(key, value);
        break;
      case const (List<String>):
        await _prefs!.setStringList(key, value);
        break;
      default:
        debugPrint('CacheHelper: Unsupported type!');
        break;
    }
  }

  /// Get data from SharedPreferences.
  static Future<Object?> getData(String key) async {
    await _initPrefs();
    final value = _prefs?.get(key);
    logI('CacheHelper: getData with key: $key & value: $value');
    return value;
  }

  /// Get the language of the application.
  static Future<String> getAppLang() async {
    await _initPrefs();
    final language = _prefs?.getString(LangConstants.prefsLangKey);
    return language?.isNotEmpty == true
        ? language!
        : LanguageType.ARABIC.getValue();
  }

  /// Get the Locale of the app.
  static Future<Locale> getAppLocale() async {
    final currentLang = await getAppLang();
    return currentLang == LanguageType.ARABIC.getValue()
        ? ARABIC_LOCAL
        : ENGLISH_LOCAL;
  }

  static Future<void> changeAppLang(BuildContext context, String currentLang) async {

    if (currentLang != LanguageType.ARABIC.getValue()) {
      await _initPrefs();
      // set english
      _prefs?.setString(
          LangConstants.prefsLangKey, LanguageType.ENGLISH.getValue());

    } else {
      // set arabic
      _prefs?.setString(
          LangConstants.prefsLangKey, LanguageType.ARABIC.getValue());

    }
    /*if (context.mounted) {
      Phoenix.rebirth(context);
    }*/

  }

  /// Clear all data from SharedPreferences.
  static Future<bool> clearData() async {
    await _initPrefs();
    logI('CacheHelper: clearData');
    return _prefs?.clear() ?? Future.value(false);
  }

  /// Remove data with specific key from SharedPreferences.
  static Future<bool> removeData(String key) async {
    await _initPrefs();
    logI('CacheHelper: removeData with key: $key');
    return _prefs?.remove(key) ?? Future.value(false);
  }

  /// Secure Storage Methods

  /// Saves a value with a key in FlutterSecureStorage.
  static Future<void> setSecuredString(String key, String value) async {
    logI('FlutterSecureStorage: setSecuredString with key: $key, $value');
    await _secureStorage.write(key: key, value: value);
  }

  /// Gets a String value from FlutterSecureStorage by key.
  static Future<String?> getSecuredString(String key) async {
    logI('FlutterSecureStorage: getSecuredString with key: $key');
    return await _secureStorage.read(key: key);
  }

  static Future<void> removeSecuredString(String key) async {
    logI('FlutterSecureStorage: setSecuredString with key: $key');
    await _secureStorage.delete(key: key);
  }

  /// Clears all keys and values from FlutterSecureStorage.
  static Future<void> clearAllSecuredData() async {
    logI('FlutterSecureStorage: all data cleared');
    await _secureStorage.deleteAll();
  }
}
