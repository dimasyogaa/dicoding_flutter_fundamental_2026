import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:y_restaurant_app/commons/routes/navigation_route.dart';
import 'package:y_restaurant_app/commons/values/restaurant_font.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/data/model/detail_route_arguments.dart';
import 'package:y_restaurant_app/data/model/restaurant.dart';
import 'package:y_restaurant_app/provider/favorite/restaurant_favorite_provider.dart';
import 'package:y_restaurant_app/ui/pages/main/favorite/restaurant_favorite_header_delegate.dart';
import 'package:y_restaurant_app/ui/widgets/restaurant_card.dart';

class RestaurantFavoritePage extends StatefulWidget {
  const RestaurantFavoritePage({super.key});

  @override
  State<RestaurantFavoritePage> createState() => _RestaurantFavoritePageState();
}

class _RestaurantFavoritePageState extends State<RestaurantFavoritePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        context.read<RestaurantFavoriteProvider>().getAllFavorites();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final backgroundColor = theme.scaffoldBackgroundColor;
    final foregroundColor = theme.colorScheme.onSurface;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            _buildHeader(backgroundColor, foregroundColor),
            Consumer<RestaurantFavoriteProvider>(
              builder: (context, provider, child) {
                if (provider.favoriteRestaurants.isNotEmpty) {
                  return _buildFavoriteList(provider.favoriteRestaurants);
                }
                if (provider.message.isNotEmpty) {
                  return _buildErrorView(context, provider.message);
                }
                return _buildEmptyView(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  SliverPersistentHeader _buildHeader(
    Color backgroundColor,
    Color foregroundColor,
  ) {
    return SliverPersistentHeader(
      pinned: true,
      delegate: FavoriteHeaderDelegate(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
      ),
    );
  }

  Widget _buildEmptyView(BuildContext context) {
    final theme = Theme.of(context);

    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Text(
          RestaurantAppString.favoriteEmptyRestaurant,
          style: RestaurantAppFontStyle.getLabelStyle().copyWith(
            color: theme.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

  Widget _buildErrorView(BuildContext context, String message) {
    final theme = Theme.of(context);

    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.colorScheme.outlineVariant),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.error_outline_rounded,
                  size: 34,
                  color: theme.colorScheme.error,
                ),
                const SizedBox(height: 10),
                Text(
                  RestaurantAppString.favoriteErrorLoadRestaurant,
                  style: RestaurantAppFontStyle.getSubTitleStyle(
                    context,
                  ).copyWith(color: theme.colorScheme.onSurface),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  style: RestaurantAppFontStyle.getContentStyle(
                    context,
                  ).copyWith(color: theme.colorScheme.onSurfaceVariant),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: () {
                    context
                        .read<RestaurantFavoriteProvider>()
                        .getAllFavorites();
                  },
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text(RestaurantAppString.textRetry),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFavoriteList(List<Restaurant> favoriteRestaurants) {
    return SliverPadding(
      padding: const EdgeInsets.only(top: 4, bottom: 16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate((context, index) {
          final restaurant = favoriteRestaurants[index];
          return RestaurantCard(
            restaurant: restaurant,
            onTap: () {
              Navigator.pushNamed(
                context,
                NavigationRoute.detailRoute.name,
                arguments: DetailRouteArguments(
                  restaurantId: restaurant.id,
                  initialPictureId: restaurant.pictureId,
                ),
              );
            },
          );
        }, childCount: favoriteRestaurants.length),
      ),
    );
  }
}
