import 'package:y_restaurant_app/commons/helper/restaurant_helper.dart';
import 'package:y_restaurant_app/data/model/category.dart';

class Menus {
  final List<Category> foods;
  final List<Category> drinks;

  const Menus({this.foods = const [], this.drinks = const []});

  factory Menus.fromJson(Map<String, dynamic> json) => Menus(
    foods: parseJsonList(json["foods"], Category.fromJson),
    drinks: parseJsonList(json["drinks"], Category.fromJson),
  );
}
