import 'dart:convert';

import 'package:codebase_app/domain/data/models/models.dart';
import 'package:codebase_app/gen/i18n/locales/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:codebase_app/ui/screen/news/news_list_screen.dart';

class SPrefCache {
  // share preference key
  static const String ACCESS_TOKEN = "access_token";
  static const String REFRESH_TOKEN = "refresh_token";
  static const String PREF_KEY_LANGUAGE = "pref_key_language";
  static const String PREF_KEY_USER_INFO = "pref_key_user_info";
  static const String PREF_KEY_IS_KEEP_LOGIN = "pref_key_is_keep_login";
  static const String PREF_KEY_THEME = "pref_key_theme";
  static const String PREF_KEY_REMEMBER_PASSWORD = "pref_key_remember_password";
  static const String PREF_KEY_CARD_VIEW_TYPE = "pref_card_view_type";
  static const String PREF_KEY_SEARCH_DATA = "pref_key_search_data";
}

class SharedPreferenceUtil {
  static Future saveCardViewType(CardViewType viewType) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(SPrefCache.PREF_KEY_CARD_VIEW_TYPE, viewType.name);
  }

  static Future<CardViewType> getCardViewType() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final viewType = prefs.getString(SPrefCache.PREF_KEY_CARD_VIEW_TYPE);
    if (viewType == null) {
      return CardViewType.column;
    }
    return CardViewType.values.firstWhere(
      (e) => e.name == viewType,
      orElse: () => CardViewType.column,
    );
  }

  static Future saveAccessToken(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(SPrefCache.ACCESS_TOKEN, token);
  }

  static Future<String> getAccessToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(SPrefCache.ACCESS_TOKEN) ?? '';
  }

  static Future saveRefreshToken(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(SPrefCache.REFRESH_TOKEN, token);
  }

  static Future<String> getRefreshToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(SPrefCache.REFRESH_TOKEN) ?? '';
  }

  static Future saveKeepLogin(bool value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(SPrefCache.PREF_KEY_IS_KEEP_LOGIN, value);
  }

  static Future<bool> isKeepLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(SPrefCache.PREF_KEY_IS_KEEP_LOGIN) ?? false;
  }

  static Future<bool> saveUserInfo(UserModel user) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove(SPrefCache.PREF_KEY_USER_INFO);
    return prefs.setString(
      SPrefCache.PREF_KEY_USER_INFO,
      json.encode(user.toJson()),
    );
  }

  static Future<UserModel?> getUserInfo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var data = prefs.getString(SPrefCache.PREF_KEY_USER_INFO);
    if (data == null) {
      return null;
    }
    return UserModel.fromJson(json.decode(data));
  }

  static Future setCurrentLanguage(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(SPrefCache.PREF_KEY_LANGUAGE, token);
  }

  static Future<String> getCurrentLanguage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(SPrefCache.PREF_KEY_LANGUAGE) ??
        AppLocalizations.supportedLocales.first.languageCode;
  }

  static Future clearData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove(SPrefCache.ACCESS_TOKEN);
    prefs.remove(SPrefCache.REFRESH_TOKEN);
    prefs.remove(SPrefCache.PREF_KEY_USER_INFO);
    // await prefs.clear();
  }

  static Future setCurrentTheme(String theme) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(SPrefCache.PREF_KEY_THEME, theme);
  }

  static Future<String> getCurrentTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(SPrefCache.PREF_KEY_THEME) ?? 'light';
  }

  static Future setRememberPassword(bool value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(SPrefCache.PREF_KEY_REMEMBER_PASSWORD, value);
  }

  static Future<bool> getRememberPassword() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(SPrefCache.PREF_KEY_REMEMBER_PASSWORD) ?? false;
  }

  static Future saveSearchData(List<String> searchData) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(SPrefCache.PREF_KEY_SEARCH_DATA, searchData);
  }

  static Future<List<String>> getSearchData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(SPrefCache.PREF_KEY_SEARCH_DATA) ?? [];
  }
}
