import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:provider/provider.dart';
import 'package:y_restaurant_app/commons/values/restaurant_font.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/provider/main/index_nav_provider.dart';
import 'package:y_restaurant_app/ui/pages/main/favorite/restaurant_favorite_page.dart';
import 'package:y_restaurant_app/ui/pages/main/home/restaurant_home_page.dart';
import 'package:y_restaurant_app/ui/pages/main/search/restaurant_search_page.dart';

class RestaurantMainPage extends StatefulWidget {
  const RestaurantMainPage({super.key});

  @override
  State<RestaurantMainPage> createState() => _RestaurantMainPageState();
}

class _RestaurantMainPageState extends State<RestaurantMainPage> {
  @override
  void initState() {
    super.initState();
    FlutterNativeSplash.remove();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: _buildBottomNavigationBar(context),
      body: Consumer(
        builder: (context, value, child) {
          return switch (context.watch<IndexNavProvider>().indexBottomNavBar) {
            0 => const RestaurantHomePage(),
            1 => const RestaurantSearchPage(),
            _ => const RestaurantFavoritePage(),
          };
        },
      ),
    );
  }

  BottomNavigationBar _buildBottomNavigationBar(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: context.watch<IndexNavProvider>().indexBottomNavBar,
      selectedLabelStyle: RestaurantAppFontStyle.getLabelStyle(),
      unselectedLabelStyle: RestaurantAppFontStyle.getLabelStyle(),
      onTap: (value) {
        context.read<IndexNavProvider>().indexBottomNavBar = value;
      },
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: RestaurantAppString.textHome,
          tooltip: RestaurantAppString.textHome,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search),
          label: RestaurantAppString.textSearch,
          tooltip: RestaurantAppString.textSearch,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite),
          label: RestaurantAppString.textFavorite,
          tooltip: RestaurantAppString.textFavorite,
        ),
      ],
    );
  }
}
