import 'package:y_restaurant_app/commons/state/restaurant_theme_state.dart';

class Setting {
  final RestaurantThemeState theme;
  final bool isDailyReminderEnabled;

  const Setting({required this.theme, this.isDailyReminderEnabled = false});

  Setting copyWith({
    RestaurantThemeState? theme,
    bool? isDailyReminderEnabled,
  }) {
    return Setting(
      theme: theme ?? this.theme,
      isDailyReminderEnabled:
          isDailyReminderEnabled ?? this.isDailyReminderEnabled,
    );
  }
}
