import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:y_restaurant_app/commons/helper/restaurant_helper.dart';
import 'package:y_restaurant_app/commons/state/restaurant_theme_state.dart';
import 'package:y_restaurant_app/commons/values/restaurant_font.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/provider/shared_preferences_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<SharedPreferencesProvider>();
    final setting = provider.setting;

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          hideSnackBar(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            RestaurantAppString.settingsTitle,
            style: RestaurantAppFontStyle.getSubTitleStyle(
              context,
            ).copyWith(color: theme.colorScheme.onSurface),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            _buildSectionTitle(
              context,
              RestaurantAppString.settingsThemeSectionTitle,
            ),
            const SizedBox(height: 12),
            _buildSectionContainer(
              context,
              child: RadioGroup<RestaurantThemeState>(
                groupValue: setting.theme,
                onChanged: (value) => _handleThemeChange(context, value),
                child: Column(
                  children: [
                    _buildThemeTile(
                      context,
                      value: RestaurantThemeState.light,
                      title: RestaurantAppString.themeLightTitle,
                      subtitle: RestaurantAppString.themeLightSubtitle,
                    ),
                    _buildThemeTile(
                      context,
                      value: RestaurantThemeState.dark,
                      title: RestaurantAppString.themeDarkTitle,
                      subtitle: RestaurantAppString.themeDarkSubtitle,
                    ),
                    _buildThemeTile(
                      context,
                      value: RestaurantThemeState.system,
                      title: RestaurantAppString.themeSystemTitle,
                      subtitle: RestaurantAppString.themeSystemSubtitle,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle(
              context,
              RestaurantAppString.settingsReminderSectionTitle,
            ),
            const SizedBox(height: 12),
            _buildSectionContainer(
              context,
              child: SwitchListTile.adaptive(
                value: setting.isDailyReminderEnabled,
                onChanged: provider.isDailyReminderSupported
                    ? (value) => _handleDailyReminderChange(context, value)
                    : null,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                title: Text(
                  RestaurantAppString.settingsReminderTitle,
                  style: RestaurantAppFontStyle.getLabelStyle().copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                subtitle: Text(
                  provider.isDailyReminderSupported
                      ? RestaurantAppString.settingsReminderSubtitle
                      : RestaurantAppString.settingsReminderUnsupportedSubtitle,
                  style: RestaurantAppFontStyle.getContentStyle(
                    context,
                  ).copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    final theme = Theme.of(context);

    return Text(
      title,
      style: RestaurantAppFontStyle.getLabelStyle().copyWith(
        color: theme.colorScheme.onSurface,
      ),
    );
  }

  Widget _buildSectionContainer(BuildContext context, {required Widget child}) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: child,
    );
  }

  Widget _buildThemeTile(
    BuildContext context, {
    required RestaurantThemeState value,
    required String title,
    required String subtitle,
  }) {
    final theme = Theme.of(context);

    return RadioListTile<RestaurantThemeState>(
      value: value,
      title: Text(
        title,
        style: RestaurantAppFontStyle.getLabelStyle().copyWith(
          color: theme.colorScheme.onSurface,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: RestaurantAppFontStyle.getContentStyle(
          context,
        ).copyWith(color: theme.colorScheme.onSurfaceVariant),
      ),
    );
  }

  Future<void> _handleThemeChange(
    BuildContext context,
    RestaurantThemeState? value,
  ) async {
    if (value == null) return;

    final provider = context.read<SharedPreferencesProvider>();
    await provider.saveThemeSetting(value);

    if (context.mounted) {
      showSnackBar(context, provider.message);
    }
  }

  Future<void> _handleDailyReminderChange(
    BuildContext context,
    bool value,
  ) async {
    final provider = context.read<SharedPreferencesProvider>();
    await provider.setDailyReminder(value);

    if (context.mounted) {
      showSnackBar(context, provider.message);
    }
  }
}
