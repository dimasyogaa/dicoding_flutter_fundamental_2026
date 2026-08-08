import 'package:flutter/material.dart';
import 'package:y_restaurant_app/commons/values/restaurant_font.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';

class FavoriteHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Color backgroundColor;
  final Color foregroundColor;

  FavoriteHeaderDelegate({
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
            Text(
              RestaurantAppString.textFavorite,
              style: RestaurantAppFontStyle.getTitleStyle(
                context,
              ).copyWith(color: foregroundColor, fontSize: titleSize),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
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
                      RestaurantAppString.favoriteSubtitle,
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
  bool shouldRebuild(covariant FavoriteHeaderDelegate oldDelegate) {
    return oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.foregroundColor != foregroundColor;
  }
}
