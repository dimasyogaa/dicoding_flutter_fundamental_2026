import "package:flutter/material.dart";

class MaterialTheme {
  final TextTheme textTheme;

  const MaterialTheme(this.textTheme);

  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xffb12130),
      surfaceTint: Color(0xffb52432),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xffd43c45),
      onPrimaryContainer: Color(0xfffffbff),
      secondary: Color(0xff984445),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xfffe9695),
      onSecondaryContainer: Color(0xff782c2e),
      tertiary: Color(0xff7d5705),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xffdcab57),
      onTertiaryContainer: Color(0xff5d4000),
      error: Color(0xffba1a1a),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffffdad6),
      onErrorContainer: Color(0xff93000a),
      surface: Color(0xfffff8f7),
      onSurface: Color(0xff261818),
      onSurfaceVariant: Color(0xff5a4040),
      outline: Color(0xff8e706f),
      outlineVariant: Color(0xffe2bebd),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff3d2c2c),
      inversePrimary: Color(0xffffb3b1),
      primaryFixed: Color(0xffffdad8),
      onPrimaryFixed: Color(0xff410007),
      primaryFixedDim: Color(0xffffb3b1),
      onPrimaryFixedVariant: Color(0xff92011d),
      secondaryFixed: Color(0xffffdad8),
      onSecondaryFixed: Color(0xff3f0208),
      secondaryFixedDim: Color(0xffffb3b1),
      onSecondaryFixedVariant: Color(0xff7a2d2f),
      tertiaryFixed: Color(0xffffdeac),
      onTertiaryFixed: Color(0xff281900),
      tertiaryFixedDim: Color(0xfff1be68),
      onTertiaryFixedVariant: Color(0xff5f4100),
      surfaceDim: Color(0xffeed4d3),
      surfaceBright: Color(0xfffff8f7),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfffff0ef),
      surfaceContainer: Color(0xffffe9e8),
      surfaceContainerHigh: Color(0xfffde2e1),
      surfaceContainerHighest: Color(0xfff7dcdb),
    );
  }

  ThemeData light() {
    return theme(lightScheme());
  }

  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffffb3b1),
      surfaceTint: Color(0xffffb3b1),
      onPrimary: Color(0xff680012),
      primaryContainer: Color(0xfffa585f),
      onPrimaryContainer: Color(0xff230002),
      secondary: Color(0xffffb3b1),
      onSecondary: Color(0xff5c171b),
      secondaryContainer: Color(0xff7a2d2f),
      onSecondaryContainer: Color(0xffff9997),
      tertiary: Color(0xfffac66f),
      onTertiary: Color(0xff432c00),
      tertiaryContainer: Color(0xffdcab57),
      onTertiaryContainer: Color(0xff5d4000),
      error: Color(0xffffb4ab),
      onError: Color(0xff690005),
      errorContainer: Color(0xff93000a),
      onErrorContainer: Color(0xffffdad6),
      surface: Color(0xff1d1010),
      onSurface: Color(0xfff7dcdb),
      onSurfaceVariant: Color(0xffe2bebd),
      outline: Color(0xffa98988),
      outlineVariant: Color(0xff5a4040),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xfff7dcdb),
      inversePrimary: Color(0xffb52432),
      primaryFixed: Color(0xffffdad8),
      onPrimaryFixed: Color(0xff410007),
      primaryFixedDim: Color(0xffffb3b1),
      onPrimaryFixedVariant: Color(0xff92011d),
      secondaryFixed: Color(0xffffdad8),
      onSecondaryFixed: Color(0xff3f0208),
      secondaryFixedDim: Color(0xffffb3b1),
      onSecondaryFixedVariant: Color(0xff7a2d2f),
      tertiaryFixed: Color(0xffffdeac),
      onTertiaryFixed: Color(0xff281900),
      tertiaryFixedDim: Color(0xfff1be68),
      onTertiaryFixedVariant: Color(0xff5f4100),
      surfaceDim: Color(0xff1d1010),
      surfaceBright: Color(0xff463534),
      surfaceContainerLowest: Color(0xff170b0b),
      surfaceContainerLow: Color(0xff261818),
      surfaceContainer: Color(0xff2a1c1b),
      surfaceContainerHigh: Color(0xff362626),
      surfaceContainerHighest: Color(0xff413130),
    );
  }

  ThemeData dark() {
    return theme(darkScheme());
  }

  ThemeData theme(ColorScheme colorScheme) => ThemeData(
    useMaterial3: true,
    brightness: colorScheme.brightness,
    colorScheme: colorScheme,
    textTheme: textTheme.apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    ),
    scaffoldBackgroundColor: colorScheme.surface,
    canvasColor: colorScheme.surface,
  );

  static const customColorBlack = ExtendedColor(
    seed: Color(0xff111f35),
    value: Color(0xff111f35),
    light: ColorFamily(
      color: Color(0xff000615),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xff111f35),
      onColorContainer: Color(0xff7987a2),
    ),
    lightMediumContrast: ColorFamily(
      color: Color(0xff000615),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xff111f35),
      onColorContainer: Color(0xff7987a2),
    ),
    lightHighContrast: ColorFamily(
      color: Color(0xff000615),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xff111f35),
      onColorContainer: Color(0xff7987a2),
    ),
    dark: ColorFamily(
      color: Color(0xffb9c7e4),
      onColor: Color(0xff233148),
      colorContainer: Color(0xff111f35),
      onColorContainer: Color(0xff7987a2),
    ),
    darkMediumContrast: ColorFamily(
      color: Color(0xffb9c7e4),
      onColor: Color(0xff233148),
      colorContainer: Color(0xff111f35),
      onColorContainer: Color(0xff7987a2),
    ),
    darkHighContrast: ColorFamily(
      color: Color(0xffb9c7e4),
      onColor: Color(0xff233148),
      colorContainer: Color(0xff111f35),
      onColorContainer: Color(0xff7987a2),
    ),
  );

  static const customRed1 = ExtendedColor(
    seed: Color(0xff8a244b),
    value: Color(0xff8a244b),
    light: ColorFamily(
      color: Color(0xff6b0834),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xff8a244b),
      onColorContainer: Color(0xffffa1bb),
    ),
    lightMediumContrast: ColorFamily(
      color: Color(0xff6b0834),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xff8a244b),
      onColorContainer: Color(0xffffa1bb),
    ),
    lightHighContrast: ColorFamily(
      color: Color(0xff6b0834),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xff8a244b),
      onColorContainer: Color(0xffffa1bb),
    ),
    dark: ColorFamily(
      color: Color(0xffffb1c5),
      onColor: Color(0xff650130),
      colorContainer: Color(0xff8a244b),
      onColorContainer: Color(0xffffa1bb),
    ),
    darkMediumContrast: ColorFamily(
      color: Color(0xffffb1c5),
      onColor: Color(0xff650130),
      colorContainer: Color(0xff8a244b),
      onColorContainer: Color(0xffffa1bb),
    ),
    darkHighContrast: ColorFamily(
      color: Color(0xffffb1c5),
      onColor: Color(0xff650130),
      colorContainer: Color(0xff8a244b),
      onColorContainer: Color(0xffffa1bb),
    ),
  );

  static const customRed2 = ExtendedColor(
    seed: Color(0xffd02752),
    value: Color(0xffd02752),
    light: ColorFamily(
      color: Color(0xffac003c),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xffd02752),
      onColorContainer: Color(0xffffedee),
    ),
    lightMediumContrast: ColorFamily(
      color: Color(0xffac003c),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xffd02752),
      onColorContainer: Color(0xffffedee),
    ),
    lightHighContrast: ColorFamily(
      color: Color(0xffac003c),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xffd02752),
      onColorContainer: Color(0xffffedee),
    ),
    dark: ColorFamily(
      color: Color(0xffffb2ba),
      onColor: Color(0xff670020),
      colorContainer: Color(0xffd02752),
      onColorContainer: Color(0xffffedee),
    ),
    darkMediumContrast: ColorFamily(
      color: Color(0xffffb2ba),
      onColor: Color(0xff670020),
      colorContainer: Color(0xffd02752),
      onColorContainer: Color(0xffffedee),
    ),
    darkHighContrast: ColorFamily(
      color: Color(0xffffb2ba),
      onColor: Color(0xff670020),
      colorContainer: Color(0xffd02752),
      onColorContainer: Color(0xffffedee),
    ),
  );

  static const customRed3 = ExtendedColor(
    seed: Color(0xfff63049),
    value: Color(0xfff63049),
    light: ColorFamily(
      color: Color(0xffba002b),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xffe31f3d),
      onColorContainer: Color(0xfffffbff),
    ),
    lightMediumContrast: ColorFamily(
      color: Color(0xffba002b),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xffe31f3d),
      onColorContainer: Color(0xfffffbff),
    ),
    lightHighContrast: ColorFamily(
      color: Color(0xffba002b),
      onColor: Color(0xffffffff),
      colorContainer: Color(0xffe31f3d),
      onColorContainer: Color(0xfffffbff),
    ),
    dark: ColorFamily(
      color: Color(0xffffb3b2),
      onColor: Color(0xff680014),
      colorContainer: Color(0xffff525e),
      onColorContainer: Color(0xff3d0007),
    ),
    darkMediumContrast: ColorFamily(
      color: Color(0xffffb3b2),
      onColor: Color(0xff680014),
      colorContainer: Color(0xffff525e),
      onColorContainer: Color(0xff3d0007),
    ),
    darkHighContrast: ColorFamily(
      color: Color(0xffffb3b2),
      onColor: Color(0xff680014),
      colorContainer: Color(0xffff525e),
      onColorContainer: Color(0xff3d0007),
    ),
  );

  List<ExtendedColor> get extendedColors => [
    customColorBlack,
    customRed1,
    customRed2,
    customRed3,
  ];
}

class ExtendedColor {
  final Color seed, value;
  final ColorFamily light;
  final ColorFamily lightHighContrast;
  final ColorFamily lightMediumContrast;
  final ColorFamily dark;
  final ColorFamily darkHighContrast;
  final ColorFamily darkMediumContrast;

  const ExtendedColor({
    required this.seed,
    required this.value,
    required this.light,
    required this.lightHighContrast,
    required this.lightMediumContrast,
    required this.dark,
    required this.darkHighContrast,
    required this.darkMediumContrast,
  });
}

class ColorFamily {
  const ColorFamily({
    required this.color,
    required this.onColor,
    required this.colorContainer,
    required this.onColorContainer,
  });

  final Color color;
  final Color onColor;
  final Color colorContainer;
  final Color onColorContainer;
}
