import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:y_restaurant_app/data/api/api_service.dart';
import 'package:y_restaurant_app/provider/detail/restaurant_detail_provider.dart';
import 'package:y_restaurant_app/provider/favorite/restaurant_favorite_provider.dart';
import 'package:y_restaurant_app/provider/home/restaurant_list_provider.dart';
import 'package:y_restaurant_app/provider/main/index_nav_provider.dart';
import 'package:y_restaurant_app/provider/search/restaurant_search_provider.dart';
import 'package:y_restaurant_app/provider/shared_preferences_provider.dart';
import 'package:y_restaurant_app/services/daily_reminder_service.dart';
import 'package:y_restaurant_app/services/settings_service.dart';
import 'package:y_restaurant_app/services/shared_preferences_service.dart';
import 'package:y_restaurant_app/services/sqlite_service.dart';
import 'package:y_restaurant_app/services/workmanager_service.dart';

class AppProviders {
  static List<SingleChildWidget> getProviders(
    SharedPreferences prefs, {
    required DailyReminderService dailyReminderService,
  }) {
    return [
      Provider.value(value: dailyReminderService),
      Provider(create: (_) => WorkmanagerService()..init()),
      Provider(create: (_) => ApiServices()),
      Provider(create: (_) => SharedPreferencesService(prefs)),
      Provider(
        create: (context) => SettingsService(
          context.read<SharedPreferencesService>(),
          context.read<DailyReminderService>(),
          context.read<WorkmanagerService>(),
        ),
      ),
      Provider(create: (_) => SqliteService()),
      ChangeNotifierProvider(create: (_) => IndexNavProvider()),
      ChangeNotifierProvider(
        create: (context) =>
            SharedPreferencesProvider(context.read<SettingsService>())
              ..getSettingValue(),
      ),
      ChangeNotifierProvider(
        create: (context) =>
            RestaurantListProvider(context.read<ApiServices>())
              ..fetchRestaurantList(),
      ),
      ChangeNotifierProvider(
        create: (context) =>
            RestaurantSearchProvider(context.read<ApiServices>()),
      ),
      ChangeNotifierProvider(
        create: (context) =>
            RestaurantDetailProvider(context.read<ApiServices>()),
      ),
      ChangeNotifierProvider(
        create: (context) =>
            RestaurantFavoriteProvider(context.read<SqliteService>()),
      ),
    ];
  }
}
