import 'package:flutter/material.dart';
import 'package:y_restaurant_app/commons/routes/navigation_route.dart';
import 'package:y_restaurant_app/commons/values/restaurant_font.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';

class HomeHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Color backgroundColor;
  final Color foregroundColor;

  HomeHeaderDelegate({
    required this.backgroundColor,
    required this.foregroundColor,
  });

  static const double _maxHeight = 120;
  static const double _minHeight = 72;

  @override
  double get maxExtent => _maxHeight;

  @override
  double get minExtent => _minHeight;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final progress = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0);
    final subtitleVisibility = 1.0 - progress;
    final titleSize = 22 - (2 * progress);

    return ColoredBox(
      color: backgroundColor,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    RestaurantAppString.homeTitle,
                    style: RestaurantAppFontStyle.getTitleStyle(
                      context,
                    ).copyWith(color: foregroundColor, fontSize: titleSize),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.of(
                      context,
                    ).pushNamed(NavigationRoute.settingsRoute.name);
                  },
                  tooltip: RestaurantAppString.homeSettingsTooltip,
                  icon: Icon(Icons.settings_outlined, color: foregroundColor),
                ),
              ],
            ),
            ClipRect(
              child: Align(
                alignment: Alignment.topLeft,
                heightFactor: subtitleVisibility,
                child: Opacity(
                  opacity: subtitleVisibility,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      RestaurantAppString.homeSubtitle,
                      style: RestaurantAppFontStyle.getLabelStyle().copyWith(
                        color: foregroundColor,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant HomeHeaderDelegate oldDelegate) {
    return oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.foregroundColor != foregroundColor;
  }
}
