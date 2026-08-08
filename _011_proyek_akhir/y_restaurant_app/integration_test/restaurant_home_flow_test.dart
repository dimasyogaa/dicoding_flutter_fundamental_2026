import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/provider/home/restaurant_list_provider.dart';

import '../test/helpers/mock_api_services.dart';
import '../test/helpers/test_restaurant_data.dart';
import '../test/helpers/test_widget.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('loads restaurant data after tapping retry from an error state', (
    tester,
  ) async {
    final mockApiServices = MockApiServices();
    final provider = RestaurantListProvider(mockApiServices);
    var requestCount = 0;

    when(() => mockApiServices.getRestaurantList()).thenAnswer((_) {
      requestCount += 1;
      if (requestCount == 1) {
        return Future<Never>.error(Exception('network down'));
      }

      return Future.value(successRestaurantListResponse);
    });

    await tester.pumpWidget(
      buildRestaurantHomePageTestApp(provider: provider),
    );

    await provider.fetchRestaurantList();
    await tester.pumpAndSettle();

    expect(
      find.text(RestaurantAppString.homeErrorLoadRestaurant),
      findsOneWidget,
    );
    expect(find.text(RestaurantAppString.textRetry), findsOneWidget);

    await tester.tap(find.text(RestaurantAppString.textRetry));
    await tester.pumpAndSettle();

    expect(find.text(sampleRestaurant.name), findsOneWidget);
    expect(find.text(sampleRestaurant.city), findsOneWidget);
    verify(() => mockApiServices.getRestaurantList()).called(2);
  });
}
