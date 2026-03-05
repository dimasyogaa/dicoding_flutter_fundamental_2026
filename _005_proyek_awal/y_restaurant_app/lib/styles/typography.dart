import 'package:flutter/material.dart';

class RestaurantTextTheme {
  static TextTheme get customTextTheme {
    return Typography.material2021().englishLike
        .copyWith(
          titleLarge: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w700,
            fontSize: 22,
          ),
          titleMedium: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
          titleSmall: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
          labelLarge: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
          labelSmall: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w300,
            fontStyle: FontStyle.italic,
            fontSize: 12,
          ),
          bodyMedium: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w400,
            fontSize: 13,
          ),
        )
        .apply(fontFamily: 'Poppins');
  }
}
