import 'package:flutter/foundation.dart';
import 'package:y_restaurant_app/commons/state/restaurant_detail_result_state.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/data/api/api_service.dart';
import 'package:y_restaurant_app/data/model/customer_review.dart';
import 'package:y_restaurant_app/data/model/request/review_request.dart';
import 'package:y_restaurant_app/data/model/restaurant.dart';

class RestaurantDetailProvider extends ChangeNotifier {
  final ApiServices _apiServices;
  bool _isSubmittingReview = false;
  bool _isCollapsed = false;
  bool _hasTriedSubmitReview = false;

  RestaurantDetailProvider(this._apiServices);

  RestaurantDetailResultState _resultState = RestaurantDetailNoneState();

  RestaurantDetailResultState get resultState => _resultState;

  bool get isSubmittingReview => _isSubmittingReview;

  bool get isCollapsed => _isCollapsed;

  bool get hasTriedSubmitReview => _hasTriedSubmitReview;

  void setCollapsed(bool value) {
    if (_isCollapsed != value) {
      _isCollapsed = value;
      notifyListeners();
    }
  }

  void setHasTriedSubmitReview(bool value) {
    if (_hasTriedSubmitReview != value) {
      _hasTriedSubmitReview = value;
      notifyListeners();
    }
  }

  Future<void> getRestaurantDetail(String id) async {
    try {
      _resultState = RestaurantDetailLoadingState();
      notifyListeners();

      final result = await _apiServices.getRestaurantDetail(id);
      if (result.error) {
        _resultState = RestaurantDetailErrorState(result.message);
        notifyListeners();
      } else {
        _resultState = RestaurantDetailLoadedState(result.restaurant);
        notifyListeners();
      }
    } on Exception {
      _resultState = RestaurantDetailErrorState(
        RestaurantAppString.textNetworkError,
      );
      notifyListeners();
    }
  }

  Future<String?> submitRestaurantReview({
    required String id,
    required String name,
    required String review,
  }) async {
    final normalizedName = name.trim();
    final normalizedReview = review.trim();

    if (normalizedName.isEmpty || normalizedReview.isEmpty) {
      return RestaurantAppString.providerErrorSubmitReviewEmpty;
    }

    _isSubmittingReview = true;
    notifyListeners();

    try {
      final result = await _apiServices.postRestaurantReview(
        ReviewRequest(id: id, name: normalizedName, review: normalizedReview),
      );

      if (result.error) {
        return RestaurantAppString.providerErrorSubmitReviewFailed;
      }

      _replaceLoadedCustomerReviews(result.customerReviews);
      return null;
    } on Exception {
      return RestaurantAppString.textNetworkError;
    } finally {
      _isSubmittingReview = false;
      notifyListeners();
    }
  }

  void _replaceLoadedCustomerReviews(List<CustomerReview> customerReviews) {
    final currentState = _resultState;
    if (currentState is! RestaurantDetailLoadedState) return;

    final currentData = currentState.data;
    final updatedRestaurant = Restaurant(
      id: currentData.id,
      name: currentData.name,
      description: currentData.description,
      city: currentData.city,
      address: currentData.address,
      pictureId: currentData.pictureId,
      categories: currentData.categories,
      menus: currentData.menus,
      rating: currentData.rating,
      customerReviews: customerReviews,
    );

    _resultState = RestaurantDetailLoadedState(updatedRestaurant);
  }
}
