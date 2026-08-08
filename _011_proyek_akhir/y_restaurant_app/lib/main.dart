import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:y_restaurant_app/app/app.dart';
import 'package:y_restaurant_app/app/app_providers.dart';
import 'package:y_restaurant_app/services/daily_reminder_service.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  final prefs = await SharedPreferences.getInstance();
  final dailyReminderService = DailyReminderService();
  await dailyReminderService.init();

  runApp(
    MultiProvider(
      providers: AppProviders.getProviders(
        prefs,
        dailyReminderService: dailyReminderService,
      ),
      child: const MyApp(),
    ),
  );
}
