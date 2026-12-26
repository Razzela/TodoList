import 'package:shared_preferences/shared_preferences.dart';

// все, что связано с сохранением онбординга, лежит в одном месте
class OnboardingStorage {
  // ключ, по которому хранится значение
  static const String key = 'isOnboardingViewed';

  // сохраняем true: пользователь открыл онбординг
  static Future<void> saveViewed() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, true);
  }

  // читаем значение, если его нет, считаем что false
  static Future<bool> isViewed() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key) ?? false;
  }
}