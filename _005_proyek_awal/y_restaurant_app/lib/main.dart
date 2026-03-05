import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:provider/provider.dart';
import 'package:y_restaurant_app/commons/routes/navigation_route.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/data/api/api_service.dart';
import 'package:y_restaurant_app/data/model/detail_route_arguments.dart';
import 'package:y_restaurant_app/provider/detail/restaurant_detail_provider.dart';
import 'package:y_restaurant_app/provider/home/restaurant_list_provider.dart';
import 'package:y_restaurant_app/provider/main/index_nav_provider.dart';
import 'package:y_restaurant_app/provider/search/restaurant_search_provider.dart';
import 'package:y_restaurant_app/provider/theme/theme_mode_provider.dart';
import 'package:y_restaurant_app/styles/theme.dart';
import 'package:y_restaurant_app/styles/typography.dart';
import 'package:y_restaurant_app/ui/pages/detail/restaurant_detail_page.dart';
import 'package:y_restaurant_app/ui/pages/main/restaurant_main_page.dart';
import 'package:y_restaurant_app/ui/pages/main/theme/theme_mode_page.dart';

void main() {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => IndexNavProvider()),
        ChangeNotifierProvider(create: (_) => ThemeModeProvider()),
        ChangeNotifierProvider(
          create: (_) =>
              RestaurantListProvider(ApiServices())..fetchRestaurantList(),
        ),
        ChangeNotifierProvider(
          create: (_) => RestaurantSearchProvider(ApiServices()),
        ),
        ChangeNotifierProvider(
          create: (_) => RestaurantDetailProvider(ApiServices()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final MaterialTheme materialTheme = MaterialTheme(
      RestaurantTextTheme.customTextTheme,
    );
    final themeMode = context.watch<ThemeModeProvider>().themeMode;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: RestaurantAppString.appName,
      theme: materialTheme.light(),
      darkTheme: materialTheme.dark(),
      themeMode: themeMode,
      builder: (context, child) {
        final theme = Theme.of(context);
        final backgroundColor = theme.scaffoldBackgroundColor;
        final useDarkIcons =
            ThemeData.estimateBrightnessForColor(backgroundColor) ==
            Brightness.light;

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: backgroundColor,
            statusBarIconBrightness: useDarkIcons
                ? Brightness.dark
                : Brightness.light,
            statusBarBrightness: useDarkIcons
                ? Brightness.light
                : Brightness.dark,
            systemNavigationBarColor: backgroundColor,
            systemNavigationBarDividerColor: backgroundColor,
            systemNavigationBarIconBrightness: useDarkIcons
                ? Brightness.dark
                : Brightness.light,
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
      initialRoute: NavigationRoute.mainRoute.name,
      routes: {
        NavigationRoute.mainRoute.name: (context) => const RestaurantMainPage(),
        NavigationRoute.detailRoute.name: (context) {
          final args = ModalRoute.of(context)?.settings.arguments;
          final detailArgs = switch (args) {
            DetailRouteArguments value => value,
            String value => DetailRouteArguments(restaurantId: value),
            _ => throw ArgumentError(
              RestaurantAppString.detailRouteArgumentError,
            ),
          };

          return RestaurantDetailPage(
            restaurantId: detailArgs.restaurantId,
            initialPictureId: detailArgs.initialPictureId,
          );
        },
        NavigationRoute.themeRoute.name: (context) => const ThemeModePage(),
      },
    );
  }
}
