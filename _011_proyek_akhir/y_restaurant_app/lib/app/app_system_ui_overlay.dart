import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppSystemUiOverlay extends StatelessWidget {
  final Widget child;

  const AppSystemUiOverlay({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final backgroundColor = theme.scaffoldBackgroundColor;
    final useDarkIcons =
        ThemeData.estimateBrightnessForColor(backgroundColor) ==
        Brightness.light;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: backgroundColor,
        statusBarIconBrightness: useDarkIcons
            ? Brightness.dark
            : Brightness.light,
        statusBarBrightness: useDarkIcons ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: backgroundColor,
        systemNavigationBarDividerColor: backgroundColor,
        systemNavigationBarIconBrightness: useDarkIcons
            ? Brightness.dark
            : Brightness.light,
      ),
      child: child,
    );
  }
}
