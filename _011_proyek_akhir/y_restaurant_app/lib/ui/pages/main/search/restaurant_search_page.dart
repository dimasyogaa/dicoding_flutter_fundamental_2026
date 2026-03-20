import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:y_restaurant_app/commons/routes/navigation_route.dart';
import 'package:y_restaurant_app/commons/state/restaurant_search_result_state.dart';
import 'package:y_restaurant_app/commons/values/restaurant_font.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/data/model/detail_route_arguments.dart';
import 'package:y_restaurant_app/data/model/restaurant.dart';
import 'package:y_restaurant_app/provider/search/restaurant_search_provider.dart';
import 'package:y_restaurant_app/ui/pages/main/search/restaurant_search_header_delegate.dart';
import 'package:y_restaurant_app/ui/widgets/restaurant_card.dart';

class RestaurantSearchPage extends StatefulWidget {
  const RestaurantSearchPage({super.key});

  @override
  State<RestaurantSearchPage> createState() => _RestaurantSearchPageState();
}

class _RestaurantSearchPageState extends State<RestaurantSearchPage> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _searchController.clear();
      context.read<RestaurantSearchProvider>().resetState();
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onChangedKeyword(String keyword) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (!mounted) return;
      context.read<RestaurantSearchProvider>().searchRestaurant(keyword);
    });
  }

  void _onSubmitKeyword(String keyword) {
    _debounce?.cancel();
    context.read<RestaurantSearchProvider>().searchRestaurant(keyword);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final backgroundColor = theme.scaffoldBackgroundColor;
    final foregroundColor = theme.colorScheme.onSurface;
    final state = context.watch<RestaurantSearchProvider>().resultState;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            _buildHeader(backgroundColor, foregroundColor),
            _buildSearchField(theme),
            _buildSearchResult(state),
          ],
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildSearchField(ThemeData theme) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
        child: ValueListenableBuilder<TextEditingValue>(
          valueListenable: _searchController,
          builder: (context, value, _) {
            return TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onChanged: _onChangedKeyword,
              onSubmitted: _onSubmitKeyword,
              style: RestaurantAppFontStyle.getLabelStyle().copyWith(
                color: theme.colorScheme.onSurface,
              ),
              decoration: InputDecoration(
                hintText: RestaurantAppString.searchHintRestaurantOrCity,
                hintStyle: RestaurantAppFontStyle.getLabelStyle().copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                prefixIcon: const Icon(Icons.search),
                suffixIcon: value.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () {
                          _searchController.clear();
                          _onSubmitKeyword(RestaurantAppString.textEmpty);
                        },
                        icon: const Icon(Icons.clear),
                      ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            );
          },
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
      delegate: SearchHeaderDelegate(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
      ),
    );
  }

  Widget _buildSearchResult(RestaurantSearchResultState state) {
    return switch (state) {
      RestaurantSearchNoneState() => _buildNoneStateView(),
      RestaurantSearchLoadingState() => _buildLoadingView(),
      RestaurantSearchErrorState(:final message) => _buildSearchErrorView(
        context,
        message,
      ),
      RestaurantSearchLoadedState(:final founded, :final data) =>
        _buildLoadedView(founded: founded, data: data),
    };
  }

  Widget _buildLoadedView({
    required int founded,
    required List<Restaurant> data,
  }) {
    final theme = Theme.of(context);

    if (founded == 0) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: ValueListenableBuilder<TextEditingValue>(
            valueListenable: _searchController,
            builder: (context, value, _) => Text(
              RestaurantAppString.searchNotFoundByQuery(value.text.trim()),
              style: RestaurantAppFontStyle.getLabelStyle().copyWith(
                color: theme.colorScheme.onSurface,
              ),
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

  Widget _buildNoneStateView() {
    final theme = Theme.of(context);

    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSecondaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.search_rounded,
                  size: 42,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                RestaurantAppString.searchEmptyTitle,
                style: RestaurantAppFontStyle.getSubTitleStyle(
                  context,
                ).copyWith(color: theme.colorScheme.onSurface),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                RestaurantAppString.searchEmptySubtitle,
                style: RestaurantAppFontStyle.getContentStyle(
                  context,
                ).copyWith(color: theme.colorScheme.onSurfaceVariant),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchErrorView(BuildContext context, String message) {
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
                  Icons.search_off_rounded,
                  size: 34,
                  color: theme.colorScheme.error,
                ),
                const SizedBox(height: 10),
                Text(
                  RestaurantAppString.searchErrorTitle,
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
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _searchController,
                  builder: (context, value, _) => FilledButton.icon(
                    onPressed: value.text.trim().isEmpty
                        ? null
                        : () => _onSubmitKeyword(value.text.trim()),
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text(RestaurantAppString.textRetry),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
