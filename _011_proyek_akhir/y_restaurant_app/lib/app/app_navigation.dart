import 'package:flutter/material.dart';
import 'package:y_restaurant_app/commons/routes/navigation_route.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/data/model/detail_route_arguments.dart';
import 'package:y_restaurant_app/ui/pages/detail/restaurant_detail_page.dart';
import 'package:y_restaurant_app/ui/pages/main/restaurant_main_page.dart';
import 'package:y_restaurant_app/ui/pages/main/settings/settings_page.dart';

class AppNavigation {
  static Map<String, WidgetBuilder> get routes => {
    NavigationRoute.mainRoute.name: (context) => const RestaurantMainPage(),
    NavigationRoute.detailRoute.name: (context) {
      final args = ModalRoute.of(context)?.settings.arguments;
      final detailArgs = switch (args) {
        DetailRouteArguments value => value,
        String value => DetailRouteArguments(restaurantId: value),
        _ => throw ArgumentError(RestaurantAppString.detailRouteArgumentError),
      };

      return RestaurantDetailPage(
        restaurantId: detailArgs.restaurantId,
        initialPictureId: detailArgs.initialPictureId,
      );
    },
    NavigationRoute.settingsRoute.name: (context) => const SettingsPage(),
  };
}
