import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const _consentKey = 'user_consent';
  static const _passiveKey = 'passive_allowed';

  static Future<void> saveConsent(bool passiveAllowed) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_consentKey, true);
    await prefs.setBool(_passiveKey, passiveAllowed);
  }

  static Future<bool> hasConsented() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_consentKey) ?? false;
  }

  static Future<bool> passiveAllowed() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_passiveKey) ?? false;
  }
}
