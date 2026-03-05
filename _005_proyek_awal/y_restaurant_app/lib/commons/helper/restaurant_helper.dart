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
