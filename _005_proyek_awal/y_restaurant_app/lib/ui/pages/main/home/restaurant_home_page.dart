import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:y_restaurant_app/commons/routes/navigation_route.dart';
import 'package:y_restaurant_app/commons/state/restaurant_list_result_state.dart';
import 'package:y_restaurant_app/commons/values/restaurant_font.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/data/model/detail_route_arguments.dart';
import 'package:y_restaurant_app/data/model/restaurant.dart';
import 'package:y_restaurant_app/provider/home/restaurant_list_provider.dart';
import 'package:y_restaurant_app/ui/pages/main/home/restaurant_home_header_delegate.dart';
import 'package:y_restaurant_app/ui/widgets/restaurant_card.dart';

class RestaurantHomePage extends StatelessWidget {
  const RestaurantHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<RestaurantListProvider>().resultState;
    final theme = Theme.of(context);
    final backgroundColor = theme.scaffoldBackgroundColor;
    final foregroundColor = theme.colorScheme.onSurface;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            _buildHeader(backgroundColor, foregroundColor),
            _buildRestaurants(context, state),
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
      delegate: HomeHeaderDelegate(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
      ),
    );
  }

  Widget _buildRestaurants(
    BuildContext context,
    RestaurantListResultState state,
  ) {
    return switch (state) {
      RestaurantListLoadingState() => _buildLoadingView(),
      RestaurantListErrorState(:final message) => _buildErrorView(
        context,
        message,
      ),
      RestaurantListLoadedState(:final data) => _buildLoadedView(context, data),
      _ => const SliverToBoxAdapter(child: SizedBox.shrink()),
    };
  }

  Widget _buildLoadedView(BuildContext context, List<Restaurant> data) {
    if (data.isEmpty) {
      final theme = Theme.of(context);

      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: Text(
            RestaurantAppString.homeEmptyRestaurant,
            style: RestaurantAppFontStyle.getLabelStyle().copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.only(top: 4, bottom: 16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate((context, index) {
          final restaurant = data[index];
          return RestaurantCard(
            restaurant: restaurant,
            onTap: () => Navigator.pushNamed(
              context,
              NavigationRoute.detailRoute.name,
              arguments: DetailRouteArguments(
                restaurantId: restaurant.id,
                initialPictureId: restaurant.pictureId,
              ),
            ),
          );
        }, childCount: data.length),
      ),
    );
  }

  SliverFillRemaining _buildLoadingView() {
    return const SliverFillRemaining(
      hasScrollBody: false,
      child: Center(child: CircularProgressIndicator()),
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
                  Icons.wifi_off_rounded,
                  size: 34,
                  color: theme.colorScheme.error,
                ),
                const SizedBox(height: 10),
                Text(
                  RestaurantAppString.homeErrorLoadRestaurant,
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
                        .read<RestaurantListProvider>()
                        .fetchRestaurantList();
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
}
