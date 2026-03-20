import 'package:y_restaurant_app/commons/helper/restaurant_helper.dart';
import 'package:y_restaurant_app/data/model/restaurant.dart';

class RestaurantDetailResponse {
  final bool error;
  final String message;
  final Restaurant restaurant;

  const RestaurantDetailResponse({
    required this.error,
    required this.message,
    required this.restaurant,
  });

  factory RestaurantDetailResponse.fromJson(Map<String, dynamic> json) =>
      RestaurantDetailResponse(
        error: json["error"] as bool? ?? true,
        message: json["message"] as String? ?? "",
        restaurant:
            parseJsonObject(json["restaurant"], Restaurant.fromJson) ??
            const Restaurant(
              id: "",
              name: "",
              description: "",
              city: "",
              pictureId: "",
              rating: 0,
            ),
      );
}
