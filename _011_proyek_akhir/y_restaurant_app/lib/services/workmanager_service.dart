import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'package:workmanager/workmanager.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';
import 'package:y_restaurant_app/static/my_workmanager.dart';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    if (task == MyWorkmanager.dailyReminder.taskName) {
      await _handleDailyReminderTask();
    }
    return Future.value(true);
  });
}

Future<void> _handleDailyReminderTask() async {
  try {
    final response = await http.get(
      Uri.parse(
        '${RestaurantAppString.apiBaseUrl}${RestaurantAppString.apiPathList}',
      ),
    );

    if (response.statusCode != 200) {
      return;
    }

    final jsonData = jsonDecode(response.body);
    final restaurants =
        jsonData[RestaurantAppString.apiResponseRestaurantsKey] as List;

    if (restaurants.isEmpty) {
      return;
    }

    final randomIndex = Random().nextInt(restaurants.length);
    final restaurant = restaurants[randomIndex];
    final name =
        restaurant[RestaurantAppString.apiResponseNameKey] ?? 'Restoran';
    final city = restaurant[RestaurantAppString.apiResponseCityKey] ?? '';

    await _showNotification(
      title: RestaurantAppString.dailyReminderNotificationTitle,
      body: RestaurantAppString.dailyReminderNotificationBodyWithData(
        name,
        city,
      ),
    );
  } catch (e) {
    debugPrint("WorkmanagerService: Error in daily reminder task: $e");
  }
}

Future<void> _showNotification({
  required String title,
  required String body,
}) async {
  final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  const initializationSettings = InitializationSettings(
    android: AndroidInitializationSettings(
      RestaurantAppString.dailyReminderNotificationIcon,
    ),
    iOS: DarwinInitializationSettings(),
  );

  await flutterLocalNotificationsPlugin.initialize(
    settings: initializationSettings,
  );

  await flutterLocalNotificationsPlugin.show(
    id: RestaurantAppString.dailyReminderNotificationId,
    title: title,
    body: body,
    notificationDetails: const NotificationDetails(
      android: AndroidNotificationDetails(
        RestaurantAppString.dailyReminderChannelId,
        RestaurantAppString.dailyReminderChannelName,
        channelDescription: RestaurantAppString.dailyReminderChannelDescription,
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: DarwinNotificationDetails(),
    ),
  );
}

class WorkmanagerService {
  final Workmanager _workmanager;

  WorkmanagerService([Workmanager? workmanager])
    : _workmanager = workmanager ??= Workmanager();

  Future<void> init() async {
    await _workmanager.initialize(callbackDispatcher);
  }

  Future<void> runDailyReminderTask() async {
    final initialDelay = _calculateDelayUntilElevenAm();

    await _workmanager.registerPeriodicTask(
      MyWorkmanager.dailyReminder.uniqueName,
      MyWorkmanager.dailyReminder.taskName,
      frequency: const Duration(hours: 24),
      initialDelay: initialDelay,
      constraints: Constraints(networkType: NetworkType.connected),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.replace,
    );
  }

  Future<void> cancelDailyReminderTask() async {
    await _workmanager.cancelByUniqueName(
      MyWorkmanager.dailyReminder.uniqueName,
    );
  }

  Future<void> cancelAllTask() async {
    await _workmanager.cancelAll();
  }

  Duration _calculateDelayUntilElevenAm() {
    final now = DateTime.now();
    var nextElevenAm = DateTime(
      now.year,
      now.month,
      now.day,
      RestaurantAppString.dailyReminderScheduledHour,
    );

    if (!nextElevenAm.isAfter(now)) {
      nextElevenAm = nextElevenAm.add(const Duration(days: 1));
    }

    return nextElevenAm.difference(now);
  }
}
