import 'package:y_restaurant_app/data/model/restaurant.dart';

sealed class RestaurantSearchResultState {}

class RestaurantSearchNoneState extends RestaurantSearchResultState {}

class RestaurantSearchLoadingState extends RestaurantSearchResultState {}

class RestaurantSearchErrorState extends RestaurantSearchResultState {
  final String message;

  RestaurantSearchErrorState(this.message);
}

class RestaurantSearchLoadedState extends RestaurantSearchResultState {
  final int founded;
  final List<Restaurant> data;

  RestaurantSearchLoadedState({required this.founded, required this.data});
}
