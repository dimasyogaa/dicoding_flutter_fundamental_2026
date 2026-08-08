import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:y_restaurant_app/app/app_navigation.dart';
import 'package:y_restaurant_app/app/app_system_ui_overlay.dart';
import 'package:y_restaurant_app/commons/routes/navigation_route.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/provider/shared_preferences_provider.dart';
import 'package:y_restaurant_app/styles/theme.dart';
import 'package:y_restaurant_app/styles/typography.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final materialTheme = MaterialTheme(RestaurantTextTheme.customTextTheme);
    final themeMode = context.watch<SharedPreferencesProvider>().themeMode;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: RestaurantAppString.appName,
      theme: materialTheme.light(),
      darkTheme: materialTheme.dark(),
      themeMode: themeMode,
      builder: (context, child) {
        return AppSystemUiOverlay(child: child ?? const SizedBox.shrink());
      },
      initialRoute: NavigationRoute.mainRoute.name,
      routes: AppNavigation.routes,
    );
  }
}
