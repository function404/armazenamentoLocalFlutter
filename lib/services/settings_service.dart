import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static bool get isDarkMode => _prefs.getBool('darkMode') ?? false;
  static Future<void> setDarkMode(bool value) async => await _prefs.setBool('darkMode', value);

  static String get language => _prefs.getString('language') ?? 'Português';
  static Future<void> setLanguage(String value) async => await _prefs.setString('language', value);

  static bool get notificationsEnabled => _prefs.getBool('notifications') ?? true;
  static Future<void> setNotificationsEnabled(bool value) async => await _prefs.setBool('notifications', value);

  static int get dataVersion => _prefs.getInt('dataVersion') ?? 1;
  static Future<void> setDataVersion(int version) async => await _prefs.setInt('dataVersion', version);
}