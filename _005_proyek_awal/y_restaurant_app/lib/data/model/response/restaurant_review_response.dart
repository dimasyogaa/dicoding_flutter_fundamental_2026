import 'package:y_restaurant_app/commons/helper/restaurant_helper.dart';
import 'package:y_restaurant_app/data/model/customer_review.dart';

class RestaurantReviewResponse {
  final bool error;
  final String message;
  final List<CustomerReview> customerReviews;

  const RestaurantReviewResponse({
    required this.error,
    required this.message,
    required this.customerReviews,
  });

  factory RestaurantReviewResponse.fromJson(Map<String, dynamic> json) =>
      RestaurantReviewResponse(
        error: json["error"] as bool? ?? true,
        message: json["message"] as String? ?? "",
        customerReviews: parseJsonList(
          json["customerReviews"],
          CustomerReview.fromJson,
        ),
      );
}
