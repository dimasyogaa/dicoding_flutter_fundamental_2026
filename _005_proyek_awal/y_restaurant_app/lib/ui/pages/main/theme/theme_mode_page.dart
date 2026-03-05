import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:y_restaurant_app/commons/values/restaurant_font.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/provider/theme/theme_mode_provider.dart';

class ThemeModePage extends StatelessWidget {
  const ThemeModePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selectedMode = context.watch<ThemeModeProvider>().themeMode;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          RestaurantAppString.themeSettingsTitle,
          style: RestaurantAppFontStyle.getSubTitleStyle(
            context,
          ).copyWith(color: theme.colorScheme.onSurface),
        ),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 8),
          RadioGroup<ThemeMode>(
            groupValue: selectedMode,
            onChanged: (value) {
              if (value == null) return;
              context.read<ThemeModeProvider>().setThemeMode(value);
            },
            child: Column(
              children: [
                RadioListTile<ThemeMode>(
                  value: ThemeMode.light,
                  title: Text(
                    RestaurantAppString.themeLightTitle,
                    style: RestaurantAppFontStyle.getLabelStyle().copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  subtitle: Text(
                    RestaurantAppString.themeLightSubtitle,
                    style: RestaurantAppFontStyle.getContentStyle(
                      context,
                    ).copyWith(color: theme.colorScheme.onSurfaceVariant),
                  ),
                ),
                RadioListTile<ThemeMode>(
                  value: ThemeMode.dark,
                  title: Text(
                    RestaurantAppString.themeDarkTitle,
                    style: RestaurantAppFontStyle.getLabelStyle().copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  subtitle: Text(
                    RestaurantAppString.themeDarkSubtitle,
                    style: RestaurantAppFontStyle.getContentStyle(
                      context,
                    ).copyWith(color: theme.colorScheme.onSurfaceVariant),
                  ),
                ),
                RadioListTile<ThemeMode>(
                  value: ThemeMode.system,
                  title: Text(
                    RestaurantAppString.themeSystemTitle,
                    style: RestaurantAppFontStyle.getLabelStyle().copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  subtitle: Text(
                    RestaurantAppString.themeSystemSubtitle,
                    style: RestaurantAppFontStyle.getContentStyle(
                      context,
                    ).copyWith(color: theme.colorScheme.onSurfaceVariant),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
