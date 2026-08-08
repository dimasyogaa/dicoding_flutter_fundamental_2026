import 'package:y_restaurant_app/commons/helper/restaurant_helper.dart';
import 'package:y_restaurant_app/data/model/category.dart';
import 'package:y_restaurant_app/data/model/customer_review.dart';
import 'package:y_restaurant_app/data/model/menus.dart';

class Restaurant {
  final String id;
  final String name;
  final String description;
  final String city;
  final String address;
  final String pictureId;
  final List<Category> categories;
  final Menus menus;
  final double rating;
  final List<CustomerReview> customerReviews;

  const Restaurant({
    required this.id,
    required this.name,
    required this.description,
    required this.city,
    this.address = "",
    required this.pictureId,
    this.categories = const [],
    this.menus = const Menus(),
    required this.rating,
    this.customerReviews = const [],
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) => Restaurant(
    id: json["id"] as String? ?? "",
    name: json["name"] as String? ?? "",
    description: json["description"] as String? ?? "",
    city: json["city"] as String? ?? "",
    address: json["address"] as String? ?? "",
    pictureId: json["pictureId"] as String? ?? "",
    categories: parseJsonList(json["categories"], Category.fromJson),
    menus: parseJsonObject(json["menus"], Menus.fromJson) ?? const Menus(),
    rating: (json["rating"] as num?)?.toDouble() ?? 0.0,
    customerReviews: parseJsonList(
      json["customerReviews"],
      CustomerReview.fromJson,
    ),
  );

  Map<String, dynamic> toSqliteJson() => {
    "id": id,
    "name": name,
    "description": description,
    "city": city,
    "address": address,
    "pictureId": pictureId,
    "rating": rating,
  };
}
