import 'dart:async';

import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';
import 'package:y_restaurant_app/commons/state/restaurant_list_result_state.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/provider/home/restaurant_list_provider.dart';

import '../../helpers/mock_api_services.dart';
import '../../helpers/test_restaurant_data.dart';

void main() {
  group('RestaurantListProvider', () {
    late MockApiServices mockApiServices;
    late RestaurantListProvider provider;

    setUp(() {
      mockApiServices = MockApiServices();
      provider = RestaurantListProvider(mockApiServices);
    });

    test('has RestaurantListNoneState as the initial state', () {
      expect(provider.resultState, isA<RestaurantListNoneState>());
      verifyNever(() => mockApiServices.getRestaurantList());
    });

    test('returns a restaurant list when the API call succeeds', () async {
      final completer = Completer<void>();
      final states = <RestaurantListResultState>[];

      provider.addListener(() => states.add(provider.resultState));
      when(() => mockApiServices.getRestaurantList()).thenAnswer((_) async {
        await completer.future;
        return successRestaurantListResponse;
      });

      final fetchFuture = provider.fetchRestaurantList();

      expect(provider.resultState, isA<RestaurantListLoadingState>());
      expect(states, hasLength(1));
      expect(states.first, isA<RestaurantListLoadingState>());

      completer.complete();
      await fetchFuture;

      expect(provider.resultState, isA<RestaurantListLoadedState>());
      final loadedState = provider.resultState as RestaurantListLoadedState;
      expect(loadedState.data, equals(sampleRestaurants));
      expect(states, hasLength(2));
      expect(states.last, isA<RestaurantListLoadedState>());
      verify(() => mockApiServices.getRestaurantList()).called(1);
    });

    test(
      'returns an error state when the API response indicates failure',
      () async {
        when(
          () => mockApiServices.getRestaurantList(),
        ).thenAnswer((_) async => failedRestaurantListResponse);

        await provider.fetchRestaurantList();

        expect(provider.resultState, isA<RestaurantListErrorState>());
        final errorState = provider.resultState as RestaurantListErrorState;
        expect(errorState.message, failedRestaurantListResponse.message);
        verify(() => mockApiServices.getRestaurantList()).called(1);
      },
    );

    test(
      'returns a network error state when the API call throws an exception',
      () async {
        when(
          () => mockApiServices.getRestaurantList(),
        ).thenAnswer((_) => Future<Never>.error(Exception('network down')));

        await provider.fetchRestaurantList();

        expect(provider.resultState, isA<RestaurantListErrorState>());
        final errorState = provider.resultState as RestaurantListErrorState;
        expect(errorState.message, RestaurantAppString.textNetworkError);
        verify(() => mockApiServices.getRestaurantList()).called(1);
      },
    );
  });
}
