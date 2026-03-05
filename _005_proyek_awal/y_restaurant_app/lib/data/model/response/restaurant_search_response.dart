import 'package:y_restaurant_app/commons/helper/restaurant_helper.dart';
import 'package:y_restaurant_app/data/model/restaurant.dart';

class RestaurantSearchResponse {
  final bool error;
  final int founded;
  final List<Restaurant> restaurants;

  const RestaurantSearchResponse({
    required this.error,
    required this.founded,
    required this.restaurants,
  });

  factory RestaurantSearchResponse.fromJson(Map<String, dynamic> json) =>
      RestaurantSearchResponse(
        error: json["error"] as bool? ?? true,
        founded: (json["founded"] as num?)?.toInt() ?? 0,
        restaurants: parseJsonList(json["restaurants"], Restaurant.fromJson),
      );
}
