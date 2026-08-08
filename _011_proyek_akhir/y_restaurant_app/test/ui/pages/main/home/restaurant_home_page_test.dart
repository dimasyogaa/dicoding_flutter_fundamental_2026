import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/provider/home/restaurant_list_provider.dart';

import '../../../../helpers/mock_api_services.dart';
import '../../../../helpers/test_restaurant_data.dart';
import '../../../../helpers/test_widget.dart';

void main() {
  group('RestaurantHomePage', () {
    late MockApiServices mockApiServices;
    late RestaurantListProvider provider;

    setUp(() {
      mockApiServices = MockApiServices();
      provider = RestaurantListProvider(mockApiServices);
    });

    testWidgets('shows a loading indicator while restaurant data is loading', (
      tester,
    ) async {
      final completer = Completer<void>();
      when(() => mockApiServices.getRestaurantList()).thenAnswer((_) async {
        await completer.future;
        return successRestaurantListResponse;
      });

      await tester.pumpWidget(
        buildRestaurantHomePageTestApp(provider: provider),
      );

      unawaited(provider.fetchRestaurantList());
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      completer.complete();
      await tester.pumpAndSettle();
      verify(() => mockApiServices.getRestaurantList()).called(1);
    });

    testWidgets(
      'shows an empty state message when no restaurants are returned',
      (tester) async {
        when(
          () => mockApiServices.getRestaurantList(),
        ).thenAnswer((_) async => emptyRestaurantListResponse);

        await tester.pumpWidget(
          buildRestaurantHomePageTestApp(provider: provider),
        );

        await provider.fetchRestaurantList();
        await tester.pumpAndSettle();

        expect(
          find.text(RestaurantAppString.homeEmptyRestaurant),
          findsOneWidget,
        );
        verify(() => mockApiServices.getRestaurantList()).called(1);
      },
    );
  });
}
