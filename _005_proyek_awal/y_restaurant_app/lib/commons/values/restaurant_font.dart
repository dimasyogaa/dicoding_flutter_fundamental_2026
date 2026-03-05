import 'package:flutter/material.dart';

const lightItalic = TextStyle(
  fontFamily: 'Poppins',
  fontWeight: FontWeight.w300,
  fontStyle: FontStyle.italic,
);

const regular = TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w400);

const medium = TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w500);

const bold = TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w700);

class RestaurantAppFontStyle {
  static TextStyle getTitleStyle(BuildContext context) {
    return bold.copyWith(
      fontSize: 22,
      color: Theme.of(context).colorScheme.onPrimaryContainer,
    );
  }

  static TextStyle getSubTitleStyle(BuildContext context) {
    return bold.copyWith(
      fontSize: 18,
      color: Theme.of(context).colorScheme.onPrimaryContainer,
    );
  }

  static TextStyle getCaptionStyle(BuildContext context) {
    return bold.copyWith(
      fontSize: 14,
      color: Theme.of(context).colorScheme.onPrimaryContainer,
    );
  }

  static TextStyle getLabelStyle() {
    return medium.copyWith(fontSize: 14);
  }

  static TextStyle getSubLabelStyle(BuildContext context) {
    return lightItalic.copyWith(fontSize: 12);
  }

  static TextStyle getContentStyle(BuildContext context) {
    return regular.copyWith(fontSize: 13);
  }
}
