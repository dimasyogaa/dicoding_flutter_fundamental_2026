import 'package:flutter/material.dart';
import 'package:y_restaurant_app/commons/state/restaurant_theme_state.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/data/model/setting.dart';
import 'package:y_restaurant_app/services/settings_service.dart';

class SharedPreferencesProvider extends ChangeNotifier {
  final SettingsService _settingsService;

  SharedPreferencesProvider(this._settingsService);

  String _message = RestaurantAppString.textEmpty;

  String get message => _message;

  Setting _setting = const Setting(theme: RestaurantThemeState.system);

  Setting get setting => _setting;

  bool get isDailyReminderSupported =>
      _settingsService.isDailyReminderSupported;

  ThemeMode get themeMode {
    switch (_setting.theme) {
      case RestaurantThemeState.light:
        return ThemeMode.light;
      case RestaurantThemeState.dark:
        return ThemeMode.dark;
      case RestaurantThemeState.system:
        return ThemeMode.system;
    }
  }

  Future<void> getSettingValue() async {
    await _runSettingAction(
      action: () async {
        _setting = await _settingsService.getSettingValue();
      },
      successMessage: RestaurantAppString.settingGetSuccess,
    );
  }

  Future<void> saveThemeSetting(RestaurantThemeState theme) async {
    await _runSettingAction(
      action: () async {
        _setting = await _settingsService.saveTheme(
          currentSetting: _setting,
          theme: theme,
        );
      },
      successMessage: RestaurantAppString.settingSaveSuccess,
    );
  }

  Future<void> setDailyReminder(bool isEnabled) async {
    await _runSettingAction(
      action: () async {
        _setting = await _settingsService.setDailyReminder(
          currentSetting: _setting,
          isEnabled: isEnabled,
        );
      },
      successMessage: RestaurantAppString.settingSaveSuccess,
    );
  }

  Future<void> _runSettingAction({
    required Future<void> Function() action,
    required String successMessage,
  }) async {
    try {
      await action();
      _message = successMessage;
    } on SettingsServiceException catch (error) {
      _message = error.message;
    } catch (_) {
      _message = RestaurantAppString.settingError;
    }

    notifyListeners();
  }
}
