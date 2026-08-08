import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:y_restaurant_app/commons/helper/restaurant_helper.dart';
import 'package:y_restaurant_app/commons/state/restaurant_detail_result_state.dart';
import 'package:y_restaurant_app/commons/values/restaurant_font.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/data/model/customer_review.dart';
import 'package:y_restaurant_app/data/model/restaurant.dart';
import 'package:y_restaurant_app/provider/detail/restaurant_detail_provider.dart';
import 'package:y_restaurant_app/provider/favorite/restaurant_favorite_provider.dart';
import 'package:y_restaurant_app/ui/widgets/restaurant_card.dart';

class RestaurantDetailPage extends StatefulWidget {
  final String restaurantId;
  final String? initialPictureId;

  const RestaurantDetailPage({
    super.key,
    required this.restaurantId,
    this.initialPictureId,
  });

  @override
  State<RestaurantDetailPage> createState() => _RestaurantDetailPageState();
}

class _RestaurantDetailPageState extends State<RestaurantDetailPage> {
  static const double _expandedAppBarHeight = 260;
  late final ScrollController _scrollController;
  final GlobalKey<FormState> _reviewFormKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _reviewController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_handleScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _fetchDetail();
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleScroll);
    _scrollController.dispose();
    _nameController.dispose();
    _reviewController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant RestaurantDetailPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.restaurantId != widget.restaurantId) {
      _fetchDetail();
    }
  }

  void _fetchDetail() {
    if (!mounted) return;
    context.read<RestaurantDetailProvider>().getRestaurantDetail(
      widget.restaurantId,
    );
  }

  void _handleScroll() {
    if (!_scrollController.hasClients || !mounted) return;
    final threshold = _expandedAppBarHeight - kToolbarHeight - 24;
    final collapsed = _scrollController.offset > threshold;
    final provider = context.read<RestaurantDetailProvider>();
    if (collapsed != provider.isCollapsed) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        provider.setCollapsed(collapsed);
      });
    }
  }

  Future<void> _submitReview(String restaurantId) async {
    final provider = context.read<RestaurantDetailProvider>();
    if (!provider.hasTriedSubmitReview) {
      provider.setHasTriedSubmitReview(true);
    }

    final formState = _reviewFormKey.currentState;
    if (formState == null || !formState.validate()) return;

    final errorMessage = await provider.submitRestaurantReview(
      id: restaurantId,
      name: _nameController.text,
      review: _reviewController.text,
    );

    if (!mounted) return;

    if (errorMessage != null) {
      showSnackBar(context, errorMessage);
      return;
    }

    _reviewFormKey.currentState?.reset();
    _reviewController.clear();
    FocusScope.of(context).unfocus();
    provider.setHasTriedSubmitReview(false);
    showSnackBar(context, RestaurantAppString.detailReviewSuccess);
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<RestaurantDetailProvider>().resultState;

    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: _buildDetailState(state),
      ),
    );
  }

  Widget _buildDetailState(RestaurantDetailResultState state) {
    final initialHeroTag = _initialHeroTag;

    return switch (state) {
      RestaurantDetailNoneState() => _buildNoneState(initialHeroTag),
      RestaurantDetailLoadingState() => _buildLoadingState(initialHeroTag),
      RestaurantDetailLoadedState(:final data) => _buildLoadedState(
        data,
        initialHeroTag,
      ),
      RestaurantDetailErrorState(:final message) => _buildErrorState(
        message,
        initialHeroTag,
      ),
    };
  }

  Widget _buildNoneState(String? initialHeroTag) {
    return _buildLoadingView(
      context,
      pictureId: widget.initialPictureId,
      heroTag: initialHeroTag,
    );
  }

  Widget _buildLoadingState(String? initialHeroTag) {
    return _buildLoadingView(
      context,
      pictureId: widget.initialPictureId,
      heroTag: initialHeroTag,
    );
  }

  Widget _buildLoadedState(Restaurant data, String? initialHeroTag) {
    if (data.id != widget.restaurantId) {
      return _buildLoadingState(initialHeroTag);
    }

    return _buildLoadedView(context, data);
  }

  Widget _buildErrorState(String message, String? initialHeroTag) {
    return _buildErrorView(
      context,
      message,
      pictureId: widget.initialPictureId,
      heroTag: initialHeroTag,
    );
  }

  String? get _initialHeroTag {
    final pictureId = widget.initialPictureId;
    if (pictureId == null || pictureId.isEmpty) return null;
    return RestaurantCard.heroTag(pictureId);
  }

  Widget _buildLoadingView(
    BuildContext context, {
    String? pictureId,
    String? heroTag,
  }) {
    return CustomScrollView(
      controller: _scrollController,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        _buildSliverAppBar(context, pictureId: pictureId, heroTag: heroTag),
        const SliverFillRemaining(
          hasScrollBody: false,
          child: Center(child: CircularProgressIndicator()),
        ),
      ],
    );
  }

  Widget _buildErrorView(
    BuildContext context,
    String message, {
    String? pictureId,
    String? heroTag,
  }) {
    final theme = Theme.of(context);

    return CustomScrollView(
      controller: _scrollController,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        _buildSliverAppBar(context, pictureId: pictureId, heroTag: heroTag),
        SliverFillRemaining(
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
                      RestaurantAppString.detailErrorLoadRestaurant,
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
                      onPressed: _fetchDetail,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text(RestaurantAppString.textRetry),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoadedView(BuildContext context, Restaurant restaurant) {
    final foods = restaurant.menus.foods.map((item) => item.name).toList();
    final drinks = restaurant.menus.drinks.map((item) => item.name).toList();
    final customerReviews = restaurant.customerReviews;

    return CustomScrollView(
      controller: _scrollController,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        _buildSliverAppBar(
          context,
          pictureId: restaurant.pictureId,
          heroTag: restaurant.pictureId.isNotEmpty
              ? RestaurantCard.heroTag(restaurant.pictureId)
              : null,
        ),
        _buildMainInfo(context, restaurant),
        _buildDescription(context, restaurant),
        _buildMenuHeader(context),
        _buildMenuLabel(context, RestaurantAppString.detailFoodMenuLabel),
        _buildHorizontalMenu(context, foods, Icons.flatware_rounded),
        _buildMenuLabel(context, RestaurantAppString.detailDrinkMenuLabel),
        _buildHorizontalMenu(context, drinks, Icons.local_cafe_rounded),
        _buildReviewHeader(context),
        _buildReviewForm(context, restaurant.id),
        _buildReviewList(context, customerReviews),
        const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ],
    );
  }

  SliverAppBar _buildSliverAppBar(
    BuildContext context, {
    String? pictureId,
    String? heroTag,
  }) {
    final theme = Theme.of(context);
    final expandedForeground = Colors.white;
    final collapsedForeground = theme.colorScheme.onSurface;
    final isCollapsed = context.watch<RestaurantDetailProvider>().isCollapsed;
    final foregroundColor = isCollapsed
        ? collapsedForeground
        : expandedForeground;
    final backgroundColor = isCollapsed
        ? theme.colorScheme.surface
        : Colors.transparent;
    return SliverAppBar(
      pinned: true,
      expandedHeight: _expandedAppBarHeight,
      elevation: 0,
      scrolledUnderElevation: 0,
      shadowColor: Colors.transparent,
      foregroundColor: foregroundColor,
      surfaceTintColor: Colors.transparent,
      backgroundColor: backgroundColor,
      iconTheme: IconThemeData(
        color: foregroundColor,
        shadows: isCollapsed
            ? const []
            : const [
                Shadow(
                  color: Color(0x99000000),
                  blurRadius: 8,
                  offset: Offset(0, 1),
                ),
              ],
      ),
      titleTextStyle: theme.textTheme.titleLarge?.copyWith(
        color: foregroundColor,
        fontWeight: FontWeight.w700,
        shadows: isCollapsed
            ? const []
            : const [
                Shadow(
                  color: Color(0x99000000),
                  blurRadius: 10,
                  offset: Offset(0, 1),
                ),
              ],
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => Navigator.pop(context),
      ),
      title: const Text(RestaurantAppString.textDetail),
      actions: [
        Consumer2<RestaurantFavoriteProvider, RestaurantDetailProvider>(
          builder: (context, favoriteProvider, detailProvider, child) {
            final state = detailProvider.resultState;
            if (state is! RestaurantDetailLoadedState) {
              return const SizedBox.shrink();
            }

            final restaurant = state.data;
            return FutureBuilder<bool>(
              future: favoriteProvider.isFavorite(restaurant.id),
              builder: (context, snapshot) {
                final isFavorite = snapshot.data ?? false;
                return IconButton(
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.red : foregroundColor,
                  ),
                  onPressed: () async {
                    if (isFavorite) {
                      await favoriteProvider.removeFavorite(restaurant.id);
                    } else {
                      await favoriteProvider.addFavorite(restaurant);
                    }
                    if (context.mounted) {
                      (context as Element).markNeedsBuild();
                    }
                  },
                );
              },
            );
          },
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            _buildHeaderImage(pictureId, heroTag: heroTag),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.center,
                  colors: [
                    Color(0xCC000000),
                    Color(0x8A000000),
                    Color(0x40000000),
                    Colors.transparent,
                  ],
                  stops: [0.0, 0.25, 0.55, 1.0],
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 24,
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderImage(String? pictureId, {String? heroTag}) {
    Widget image;
    if (pictureId == null || pictureId.isEmpty) {
      image = Container(color: Colors.grey.shade400);
    } else {
      image = Image.network(
        key: ValueKey(pictureId),
        RestaurantAppString.imageLargeUrl(pictureId),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(color: Colors.grey.shade400);
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(color: Colors.grey.shade400);
        },
      );
    }

    if (heroTag != null) {
      return Hero(tag: heroTag, child: image);
    }
    return image;
  }

  SliverToBoxAdapter _buildMainInfo(
    BuildContext context,
    Restaurant restaurant,
  ) {
    final categories = restaurant.categories
        .map((item) => item.name.trim())
        .where((item) => item.isNotEmpty)
        .join(', ');

    final address = restaurant.address.trim().isEmpty
        ? RestaurantAppString.textDash
        : restaurant.address.trim();
    final city = restaurant.city.trim().isEmpty
        ? RestaurantAppString.textDash
        : restaurant.city.trim();
    final ratingText = restaurant.rating.toStringAsFixed(1);

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              restaurant.name,
              style: RestaurantAppFontStyle.getTitleStyle(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSurface),
            ),
            const SizedBox(height: 8),
            Text(
              RestaurantAppString.detailCategory(
                categories.isEmpty ? RestaurantAppString.textDash : categories,
              ),
              style: RestaurantAppFontStyle.getSubLabelStyle(
                context,
              ).copyWith(color: Theme.of(context).colorScheme.onSurface),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Icon(
                        Icons.location_city_rounded,
                        size: 18,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          city,
                          overflow: TextOverflow.ellipsis,
                          style: RestaurantAppFontStyle.getLabelStyle()
                              .copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        size: 18,
                        color: Colors.amber,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          ratingText,
                          overflow: TextOverflow.ellipsis,
                          style: RestaurantAppFontStyle.getLabelStyle()
                              .copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(
                  Icons.location_on_rounded,
                  size: 18,
                  color: Theme.of(context).colorScheme.secondary,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    address,
                    overflow: TextOverflow.ellipsis,
                    style: RestaurantAppFontStyle.getLabelStyle().copyWith(
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildDescription(
    BuildContext context,
    Restaurant restaurant,
  ) {
    final description = restaurant.description.trim().isEmpty
        ? RestaurantAppString.textDash
        : restaurant.description.trim();

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 6, 20, 18),
        child: Text(
          description,
          style: RestaurantAppFontStyle.getContentStyle(context),
          textAlign: TextAlign.justify,
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildMenuHeader(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
        child: Text(
          RestaurantAppString.detailMenuTitle,
          style: RestaurantAppFontStyle.getSubTitleStyle(
            context,
          ).copyWith(color: Theme.of(context).colorScheme.onSurface),
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildMenuLabel(BuildContext context, String label) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
        child: Text(
          label,
          style: RestaurantAppFontStyle.getLabelStyle().copyWith(
            color: Theme.of(context).colorScheme.onSurface,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildReviewHeader(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 32, 20, 10),
        child: Text(
          RestaurantAppString.detailUserReviewTitle,
          style: RestaurantAppFontStyle.getSubTitleStyle(
            context,
          ).copyWith(color: Theme.of(context).colorScheme.onSurface),
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildReviewForm(
    BuildContext context,
    String restaurantId,
  ) {
    final theme = Theme.of(context);
    final provider = context.watch<RestaurantDetailProvider>();
    final isSubmitting = provider.isSubmittingReview;
    final hasTriedSubmitReview = provider.hasTriedSubmitReview;

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: theme.colorScheme.outlineVariant),
          ),
          child: Form(
            key: _reviewFormKey,
            autovalidateMode: hasTriedSubmitReview
                ? AutovalidateMode.onUserInteraction
                : AutovalidateMode.disabled,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  RestaurantAppString.detailShareReview,
                  style: RestaurantAppFontStyle.getCaptionStyle(
                    context,
                  ).copyWith(color: theme.colorScheme.onSurface),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _nameController,
                  enabled: !isSubmitting,
                  onTapOutside: (_) =>
                      FocusManager.instance.primaryFocus?.unfocus(),
                  textInputAction: TextInputAction.next,
                  style: RestaurantAppFontStyle.getContentStyle(
                    context,
                  ).copyWith(color: theme.colorScheme.onSurface),
                  decoration: _reviewInputDecoration(
                    context,
                    labelText: RestaurantAppString.detailNameLabel,
                    hintText: RestaurantAppString.detailNameHint,
                    prefixIcon: Icons.person_outline_rounded,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return RestaurantAppString.detailNameRequired;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Icon(
                      Icons.rate_review_outlined,
                      size: 18,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      RestaurantAppString.detailReviewLabel,
                      style: RestaurantAppFontStyle.getLabelStyle().copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _reviewController,
                  enabled: !isSubmitting,
                  onTapOutside: (_) =>
                      FocusManager.instance.primaryFocus?.unfocus(),
                  minLines: 3,
                  maxLines: 4,
                  textAlignVertical: TextAlignVertical.top,
                  textInputAction: TextInputAction.done,
                  style: RestaurantAppFontStyle.getContentStyle(
                    context,
                  ).copyWith(color: theme.colorScheme.onSurface),
                  decoration: _reviewInputDecoration(
                    context,
                    hintText: RestaurantAppString.detailReviewHint,
                    alignLabelWithHint: false,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return RestaurantAppString.detailReviewRequired;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: isSubmitting
                        ? null
                        : () => _submitReview(restaurantId),
                    icon: isSubmitting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.send_rounded),
                    label: Text(
                      isSubmitting
                          ? RestaurantAppString.detailReviewSending
                          : RestaurantAppString.detailReviewSubmit,
                      style: RestaurantAppFontStyle.getLabelStyle(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _reviewInputDecoration(
    BuildContext context, {
    String? labelText,
    required String hintText,
    IconData? prefixIcon,
    bool alignLabelWithHint = false,
  }) {
    final theme = Theme.of(context);
    final borderRadius = BorderRadius.circular(12);

    return InputDecoration(
      labelText: labelText,
      hintText: hintText,
      alignLabelWithHint: alignLabelWithHint,
      prefixIcon: prefixIcon == null ? null : Icon(prefixIcon, size: 20),
      prefixIconConstraints: prefixIcon == null
          ? null
          : const BoxConstraints(minWidth: 42, minHeight: 40),
      filled: true,
      fillColor: theme.colorScheme.surfaceContainerHighest,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      hintStyle: RestaurantAppFontStyle.getContentStyle(
        context,
      ).copyWith(color: theme.colorScheme.onSurfaceVariant),
      labelStyle: RestaurantAppFontStyle.getLabelStyle().copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
      floatingLabelStyle: RestaurantAppFontStyle.getLabelStyle().copyWith(
        color: theme.colorScheme.primary,
      ),
      errorMaxLines: 2,
      errorStyle: RestaurantAppFontStyle.getContentStyle(
        context,
      ).copyWith(color: theme.colorScheme.error, fontSize: 11, height: 1.15),
      border: OutlineInputBorder(borderRadius: borderRadius),
      enabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: theme.colorScheme.primary, width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: theme.colorScheme.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: theme.colorScheme.error, width: 1.4),
      ),
    );
  }

  Widget _buildReviewList(BuildContext context, List<CustomerReview> reviews) {
    final validReviews = reviews
        .where(
          (item) =>
              item.name.trim().isNotEmpty ||
              item.review.trim().isNotEmpty ||
              item.date.trim().isNotEmpty,
        )
        .toList();

    if (validReviews.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
          child: Text(
            RestaurantAppString.detailNoReviewYet,
            style: RestaurantAppFontStyle.getLabelStyle().copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
      sliver: SliverList.separated(
        itemCount: validReviews.length,
        itemBuilder: (context, index) {
          final item = validReviews[index];
          final reviewerName = item.name.trim().isEmpty
              ? RestaurantAppString.detailAnonymousUser
              : item.name.trim();
          final reviewDate = item.date.trim();
          final reviewText = item.review.trim().isEmpty
              ? RestaurantAppString.textDash
              : item.review.trim();

          return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        reviewerName,
                        style: RestaurantAppFontStyle.getCaptionStyle(context)
                            .copyWith(
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                      ),
                    ),
                    if (reviewDate.isNotEmpty)
                      Text(
                        reviewDate,
                        style: RestaurantAppFontStyle.getSubLabelStyle(context)
                            .copyWith(
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurfaceVariant,
                              fontStyle: FontStyle.normal,
                            ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  reviewText,
                  style: RestaurantAppFontStyle.getContentStyle(
                    context,
                  ).copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),
              ],
            ),
          );
        },
        separatorBuilder: (context, index) => const SizedBox(height: 10),
      ),
    );
  }

  SliverToBoxAdapter _buildHorizontalMenu(
    BuildContext context,
    List<String> items,
    IconData icon,
  ) {
    final menuItems = items.where((item) => item.trim().isNotEmpty).toList();
    if (menuItems.isEmpty) {
      menuItems.add(RestaurantAppString.detailMenuNotAvailable);
    }

    return SliverToBoxAdapter(
      child: SizedBox(
        height: 98,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
          itemBuilder: (context, index) {
            return SizedBox(
              width: 200,
              child: MenuCard(title: menuItems[index], icon: icon),
            );
          },
          separatorBuilder: (context, index) => const SizedBox(width: 14),
          itemCount: menuItems.length,
        ),
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const MenuCard({
    super.key,
    required this.title,
    this.icon = Icons.fastfood_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.onSecondaryContainer,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(
              icon,
              size: 20,
              color: Theme.of(context).colorScheme.onSecondaryContainer,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Tooltip(
              message: title,
              child: Text(
                title,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                softWrap: true,
                style: RestaurantAppFontStyle.getCaptionStyle(context).copyWith(
                  color: Theme.of(context).colorScheme.onSecondaryContainer,
                  fontSize: 13,
                  height: 1.25,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
