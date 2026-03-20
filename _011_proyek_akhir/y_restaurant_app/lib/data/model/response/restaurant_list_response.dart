import 'package:y_restaurant_app/commons/helper/restaurant_helper.dart';
import 'package:y_restaurant_app/data/model/restaurant.dart';

class RestaurantListResponse {
  final bool error;
  final String message;
  final int count;
  final List<Restaurant> restaurants;

  const RestaurantListResponse({
    required this.error,
    required this.message,
    required this.count,
    required this.restaurants,
  });

  factory RestaurantListResponse.fromJson(Map<String, dynamic> json) =>
      RestaurantListResponse(
        error: json["error"] as bool? ?? true,
        message: json["message"] as String? ?? "",
        count: (json["count"] as num?)?.toInt() ?? 0,
        restaurants: parseJsonList(json["restaurants"], Restaurant.fromJson),
      );
}
