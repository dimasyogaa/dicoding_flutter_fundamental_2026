import 'package:flutter/foundation.dart';
import 'package:y_restaurant_app/commons/state/restaurant_search_result_state.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/data/api/api_service.dart';

class RestaurantSearchProvider extends ChangeNotifier {
  final ApiServices _apiServices;

  RestaurantSearchProvider(this._apiServices);

  RestaurantSearchResultState _resultState = RestaurantSearchNoneState();

  RestaurantSearchResultState get resultState => _resultState;

  void resetState() {
    _resultState = RestaurantSearchNoneState();
    notifyListeners();
  }

  Future<void> searchRestaurant(String? keyword) async {
    final q = (keyword ?? RestaurantAppString.textEmpty).trim();
    if (q.isEmpty) {
      _resultState = RestaurantSearchNoneState();
      notifyListeners();
      return;
    }

    try {
      _resultState = RestaurantSearchLoadingState();
      notifyListeners();

      final result = await _apiServices.searchRestaurant(q);

      if (result.error) {
        _resultState = RestaurantSearchErrorState(
          RestaurantAppString.providerErrorSearchRestaurant,
        );
        notifyListeners();
      } else {
        _resultState = RestaurantSearchLoadedState(
          founded: result.founded,
          data: result.restaurants,
        );
        notifyListeners();
      }
    } on Exception {
      _resultState = RestaurantSearchErrorState(
        RestaurantAppString.textNetworkError,
      );
      notifyListeners();
    }
  }
}
