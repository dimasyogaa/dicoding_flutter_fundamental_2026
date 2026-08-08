import 'package:shared_preferences/shared_preferences.dart';
import 'package:y_restaurant_app/commons/state/restaurant_theme_state.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/data/model/setting.dart';

class SharedPreferencesService {
  final SharedPreferences _preferences;

  SharedPreferencesService(this._preferences);

  static const String _keyTheme = "MY_THEME";
  static const String _keyDailyReminder = "DAILY_REMINDER";

  Future<void> saveSettingValue(Setting setting) async {
    try {
      await _preferences.setString(_keyTheme, setting.theme.name);
      await _preferences.setBool(
        _keyDailyReminder,
        setting.isDailyReminderEnabled,
      );
    } catch (e) {
      throw Exception(RestaurantAppString.errorSaveSetting);
    }
  }

  Setting getSettingValue() {
    try {
      final themeValue =
          _preferences.getString(_keyTheme) ?? RestaurantThemeState.system.name;
      final isDailyReminderEnabled =
          _preferences.getBool(_keyDailyReminder) ?? false;
      final theme = RestaurantThemeState.values.firstWhere(
        (e) => e.name == themeValue,
        orElse: () => RestaurantThemeState.system,
      );
      return Setting(
        theme: theme,
        isDailyReminderEnabled: isDailyReminderEnabled,
      );
    } catch (e) {
      throw Exception(RestaurantAppString.errorGetSetting);
    }
  }
}
