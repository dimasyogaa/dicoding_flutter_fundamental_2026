import 'package:flutter/material.dart';

typedef JsonMap = Map<String, dynamic>;

List<T> parseJsonList<T>(dynamic value, T Function(JsonMap json) fromJson) {
  if (value is! List) {
    return const [];
  }

  return value
      .whereType<Map>()
      .map((item) => fromJson(Map<String, dynamic>.from(item)))
      .toList(growable: false);
}

T? parseJsonObject<T>(dynamic value, T Function(JsonMap json) fromJson) {
  if (value is! Map) {
    return null;
  }

  return fromJson(Map<String, dynamic>.from(value));
}

void showSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
}

void hideSnackBar(BuildContext context) {
  ScaffoldMessenger.of(context).hideCurrentSnackBar();
}
