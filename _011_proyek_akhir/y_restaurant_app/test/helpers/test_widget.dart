import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:y_restaurant_app/provider/home/restaurant_list_provider.dart';
import 'package:y_restaurant_app/ui/pages/main/home/restaurant_home_page.dart';

Widget buildRestaurantHomePageTestApp({
  required RestaurantListProvider provider,
}) {
  return MaterialApp(
    home: ChangeNotifierProvider<RestaurantListProvider>.value(
      value: provider,
      child: const RestaurantHomePage(),
    ),
  );
}
