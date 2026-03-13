import 'package:flutter/material.dart';
import 'package:notification_app/providers/local_notification_provider.dart';
import 'package:notification_app/providers/payload_provider.dart';
import 'package:notification_app/services/http_service.dart';
import 'package:notification_app/services/workmanager_service.dart';
import 'package:provider/provider.dart';
import 'package:notification_app/screens/detail_screen.dart';
import 'package:notification_app/screens/home_screen.dart';
import 'package:notification_app/static/my_route.dart';
import 'package:notification_app/services/local_notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // getNotificationAppLaunchDetails digunakan untuk mengumpulkan informasi
  // notifikasi saat aplikasi terbuka dari kondisi background.
  final notificationAppLaunchDetails =
      await flutterLocalNotificationsPlugin.getNotificationAppLaunchDetails();

  // Ini juga menjadi catatan kita dalam bernavigasi pada fitur notifikasi.
  // Kita perlu memulai halaman dengan rute "/". Rute tersebut adalah basis
  // rute yang dipakai untuk menampilkan halaman utama.
  String route = MyRoute.home.name;

  String? payload;

  // Jika aplikasi dibuka dari notifikasi saat background,
  // maka rute yang semula "/" akan diubah menjadi "/detail"
  // dan kita akan mendapatkan payload dari notifikasi tersebut.
  if (notificationAppLaunchDetails?.didNotificationLaunchApp ?? false) {
    final notificationResponse = notificationAppLaunchDetails!.notificationResponse;
    route = MyRoute.detail.name;
    payload = notificationResponse?.payload;
  }

  runApp(
    MultiProvider(
      providers: [
        Provider(
          create: (context) => HttpService(),
        ),
        Provider(
          create: (context) => LocalNotificationService(context.read<HttpService>())
            ..init() // Inisialisasi awal notifikasi saat aplikasi berjalan
            ..configureLocalTimeZone(), // Konfigurasi zona waktu untuk mendukung notifikasi terjadwal
        ),
        ChangeNotifierProvider(
          create: (context) => LocalNotificationProvider(context.read<LocalNotificationService>())
            ..requestPermissions(),
        ),
        ChangeNotifierProvider(
          create: (context) => PayloadProvider(payload: payload),
        ),
        Provider(
          create: (context) => WorkmanagerService()..init(),
        ),
      ],
      child: App(
        initialRoute: route,
      ),
    ),
  );
}

class App extends StatelessWidget {
  final String initialRoute;

  const App({
    super.key,
    required this.initialRoute,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: initialRoute,
      routes: {
        MyRoute.home.name: (context) => const HomeScreen(),
        MyRoute.detail.name: (context) => const DetailScreen(),
      },
    );
  }
}
