import 'package:y_restaurant_app/data/model/response/restaurant_list_response.dart';
import 'package:y_restaurant_app/data/model/restaurant.dart';

const sampleRestaurant = Restaurant(
  id: 'rqdv5juczeskfw1e867',
  name: 'Melting Pot',
  description: 'Restoran nyaman untuk makan siang.',
  city: 'Medan',
  pictureId: '',
  rating: 4.2,
);

const sampleRestaurants = [sampleRestaurant];

const successRestaurantListResponse = RestaurantListResponse(
  error: false,
  message: 'success',
  count: 1,
  restaurants: sampleRestaurants,
);

const emptyRestaurantListResponse = RestaurantListResponse(
  error: false,
  message: 'success',
  count: 0,
  restaurants: [],
);

const failedRestaurantListResponse = RestaurantListResponse(
  error: true,
  message: 'Gagal memuat daftar restoran',
  count: 0,
  restaurants: [],
);
