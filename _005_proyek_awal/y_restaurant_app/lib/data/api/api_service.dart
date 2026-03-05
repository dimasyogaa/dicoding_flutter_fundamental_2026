import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/data/model/request/review_request.dart';
import 'package:y_restaurant_app/data/model/response/restaurant_detail_response.dart';
import 'package:y_restaurant_app/data/model/response/restaurant_list_response.dart';
import 'package:y_restaurant_app/data/model/response/restaurant_review_response.dart';
import 'package:y_restaurant_app/data/model/response/restaurant_search_response.dart';

class ApiServices {
  Future<RestaurantListResponse> getRestaurantList() async {
    final response = await http.get(
      Uri.parse(
        '${RestaurantAppString.apiBaseUrl}${RestaurantAppString.apiPathList}',
      ),
    );
    if (response.statusCode == 200) {
      return RestaurantListResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(RestaurantAppString.apiErrorLoadList);
    }
  }

  Future<RestaurantSearchResponse> searchRestaurant(String keyword) async {
    final uri = Uri.parse(
      '${RestaurantAppString.apiBaseUrl}${RestaurantAppString.apiPathSearch}',
    ).replace(queryParameters: {RestaurantAppString.apiQueryKey: keyword});

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return RestaurantSearchResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(RestaurantAppString.apiErrorSearch(response.statusCode));
    }
  }

  Future<RestaurantDetailResponse> getRestaurantDetail(String id) async {
    final response = await http.get(
      Uri.parse(
        '${RestaurantAppString.apiBaseUrl}${RestaurantAppString.apiPathDetail}/$id',
      ),
    );

    if (response.statusCode == 200) {
      return RestaurantDetailResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(RestaurantAppString.apiErrorLoadDetail);
    }
  }

  Future<RestaurantReviewResponse> postRestaurantReview(
    ReviewRequest request,
  ) async {
    final response = await http.post(
      Uri.parse(
        '${RestaurantAppString.apiBaseUrl}${RestaurantAppString.apiPathReview}',
      ),
      headers: {
        RestaurantAppString.apiHeaderContentType:
            RestaurantAppString.apiHeaderApplicationJson,
      },
      body: jsonEncode(request.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return RestaurantReviewResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(
        RestaurantAppString.apiErrorPostReview(response.statusCode),
      );
    }
  }
}
