import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:y_restaurant_app/commons/values/restaurant_string.dart';

class DailyReminderService {
  DailyReminderService([
    FlutterLocalNotificationsPlugin? flutterLocalNotificationsPlugin,
  ]) : _flutterLocalNotificationsPlugin =
           flutterLocalNotificationsPlugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin;

  static const AndroidNotificationChannel _androidNotificationChannel =
      AndroidNotificationChannel(
        RestaurantAppString.dailyReminderChannelId,
        RestaurantAppString.dailyReminderChannelName,
        description: RestaurantAppString.dailyReminderChannelDescription,
        importance: Importance.high,
      );

  bool get isSupportedPlatform {
    if (kIsWeb) return false;

    return switch (defaultTargetPlatform) {
      TargetPlatform.android => true,
      TargetPlatform.iOS => true,
      _ => false,
    };
  }

  Future<void> init() async {
    if (!isSupportedPlatform) return;

    const initializationSettings = InitializationSettings(
      android: AndroidInitializationSettings(
        RestaurantAppString.dailyReminderNotificationIcon,
      ),
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    );

    await _flutterLocalNotificationsPlugin.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {},
    );

    final androidImplementation = _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await androidImplementation?.createNotificationChannel(
      _androidNotificationChannel,
    );
  }

  Future<bool> ensurePermissions() async {
    if (!isSupportedPlatform) return false;

    final androidImplementation = _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    final iosImplementation = _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();

    final androidPermission =
        await androidImplementation?.requestNotificationsPermission() ?? true;
    final iosPermission =
        await iosImplementation?.requestPermissions(
          alert: true,
          badge: false,
          sound: true,
        ) ??
        true;

    return androidPermission && iosPermission;
  }
}
