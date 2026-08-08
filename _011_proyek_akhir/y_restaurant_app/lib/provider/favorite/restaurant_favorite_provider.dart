import 'package:flutter/material.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/data/model/restaurant.dart';
import 'package:y_restaurant_app/services/sqlite_service.dart';

class RestaurantFavoriteProvider extends ChangeNotifier {
  final SqliteService _sqliteService;

  RestaurantFavoriteProvider(this._sqliteService);

  List<Restaurant> _favoriteRestaurants = [];

  List<Restaurant> get favoriteRestaurants => _favoriteRestaurants;

  String _message = RestaurantAppString.textEmpty;

  String get message => _message;

  Future<void> getAllFavorites() async {
    try {
      _favoriteRestaurants = await _sqliteService.getAllItems();
      _message = RestaurantAppString.textEmpty;
    } catch (e) {
      _message = RestaurantAppString.providerErrorLoadFavoriteRestaurant;
    }
    notifyListeners();
  }

  Future<void> addFavorite(Restaurant restaurant) async {
    try {
      await _sqliteService.insertItem(restaurant);
      await getAllFavorites();
    } catch (e) {
      _message = RestaurantAppString.providerErrorAddFavoriteRestaurant;
      notifyListeners();
    }
  }

  Future<void> removeFavorite(String id) async {
    try {
      await _sqliteService.removeItem(id);
      await getAllFavorites();
    } catch (e) {
      _message = RestaurantAppString.providerErrorRemoveFavoriteRestaurant;
      notifyListeners();
    }
  }

  Future<bool> isFavorite(String id) async {
    try {
      final restaurant = await _sqliteService.getItemById(id);
      return restaurant.id.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}
