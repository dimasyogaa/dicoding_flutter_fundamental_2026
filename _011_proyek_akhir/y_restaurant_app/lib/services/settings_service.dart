import 'package:y_restaurant_app/commons/state/restaurant_theme_state.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/data/model/setting.dart';
import 'package:y_restaurant_app/services/daily_reminder_service.dart';
import 'package:y_restaurant_app/services/shared_preferences_service.dart';
import 'package:y_restaurant_app/services/workmanager_service.dart';

class SettingsServiceException implements Exception {
  final String message;

  const SettingsServiceException(this.message);
}

class SettingsService {
  final SharedPreferencesService _sharedPreferencesService;
  final DailyReminderService _dailyReminderService;
  final WorkmanagerService _workmanagerService;

  SettingsService(
    this._sharedPreferencesService,
    this._dailyReminderService,
    this._workmanagerService,
  );

  bool get isDailyReminderSupported =>
      _dailyReminderService.isSupportedPlatform;

  Future<Setting> getSettingValue() async {
    try {
      final setting = _sharedPreferencesService.getSettingValue();

      if (setting.isDailyReminderEnabled) {
        await _workmanagerService.runDailyReminderTask();
      }

      return setting;
    } catch (_) {
      throw const SettingsServiceException(RestaurantAppString.settingError);
    }
  }

  Future<Setting> saveTheme({
    required Setting currentSetting,
    required RestaurantThemeState theme,
  }) async {
    final updatedSetting = currentSetting.copyWith(theme: theme);

    try {
      await _sharedPreferencesService.saveSettingValue(updatedSetting);
      return updatedSetting;
    } catch (_) {
      throw const SettingsServiceException(RestaurantAppString.settingError);
    }
  }

  Future<Setting> setDailyReminder({
    required Setting currentSetting,
    required bool isEnabled,
  }) async {
    if (isEnabled && !isDailyReminderSupported) {
      throw const SettingsServiceException(
        RestaurantAppString.dailyReminderUnsupportedPlatform,
      );
    }

    final updatedSetting = currentSetting.copyWith(
      isDailyReminderEnabled: isEnabled,
    );
    var reminderStateChanged = false;

    try {
      if (isEnabled) {
        final isGranted = await _dailyReminderService.ensurePermissions();
        if (!isGranted) {
          throw const SettingsServiceException(
            RestaurantAppString.dailyReminderPermissionDenied,
          );
        }

        await _workmanagerService.runDailyReminderTask();
        reminderStateChanged = true;
      } else {
        await _workmanagerService.cancelDailyReminderTask();
        reminderStateChanged = true;
      }

      await _sharedPreferencesService.saveSettingValue(updatedSetting);
      return updatedSetting;
    } catch (error) {
      if (reminderStateChanged) {
        await _restoreReminderToMatchSetting(currentSetting);
      }

      if (error is SettingsServiceException) {
        rethrow;
      }

      throw const SettingsServiceException(RestaurantAppString.settingError);
    }
  }

  Future<void> _restoreReminderToMatchSetting(Setting setting) async {
    try {
      if (setting.isDailyReminderEnabled) {
        await _workmanagerService.runDailyReminderTask();
      } else {
        await _workmanagerService.cancelDailyReminderTask();
      }
    } catch (_) {
      throw const SettingsServiceException(
        RestaurantAppString.dailyReminderRollbackFailed,
      );
    }
  }
}
