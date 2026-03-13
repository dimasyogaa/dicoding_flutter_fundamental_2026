import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart';
import 'package:notification_app/services/http_service.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

// Variabel selectNotificationStream mencatat respons pengguna saat menekan notifikasi.
// Ini hanya aktif saat aplikasi sedang berjalan atau pada foreground.
final StreamController<String?> selectNotificationStream = StreamController<String?>.broadcast();

class LocalNotificationService {
  final HttpService httpService;

  LocalNotificationService(this.httpService);

  Future<void> init() async {
    // Mengatur ikon notifikasi untuk Android.
    // Pastikan berkas gambar (app_icon) ada di direktori android/app/src/main/res/drawable
    const initializationSettingsAndroid = AndroidInitializationSettings(
      'app_icon',
    );
    const initializationSettingsDarwin = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );
    await flutterLocalNotificationsPlugin.initialize(
      settings: initializationSettings,
      // onDidReceiveNotificationResponse dijalankan ketika pengguna menekan notifikasi.
      onDidReceiveNotificationResponse: (notificationResponse) {
        final payload = notificationResponse.payload;
        if (payload != null && payload.isNotEmpty) {
          selectNotificationStream.add(payload);
        }
      },
    );
  }

  // Memeriksa permission notifikasi khusus platform Android.
  Future<bool> _isAndroidPermissionGranted() async {
    return await flutterLocalNotificationsPlugin
            .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
            ?.areNotificationsEnabled() ??
        false;
  }

  // Meminta akses/permission notifikasi khusus platform Android.
  // Memanfaatkan Notification Plugin spesifik Android.
  Future<bool> _requestAndroidNotificationsPermission() async {
    return await flutterLocalNotificationsPlugin
            .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
            ?.requestNotificationsPermission() ??
        false;
  }

  Future<bool?> requestPermissions() async {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      // Platform iOS cukup menjalankan method requestPermissions dengan konfigurasi yang diperlukan.
      final iOSImplementation = flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
      return await iOSImplementation?.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
    } else if (defaultTargetPlatform == TargetPlatform.android) {
      // Berbeda dengan platform Android, kita perlu memeriksa permission sudah aktif atau belum.
      final notificationEnabled = await _isAndroidPermissionGranted();
      if (!notificationEnabled) {
        // Jika permission notifikasi belum aktif (!notificationEnabled), barulah kita meminta akses.
        final requestNotificationsPermission = await _requestAndroidNotificationsPermission();
        return requestNotificationsPermission;
      }
      // Jika permission notifikasi sudah aktif (true), kita tidak perlu meminta akses kembali.
      return notificationEnabled;
    } else {
      return false;
    }
  }

  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    required String payload,
    String channelId = "1",
    String channelName = "Simple Notification",
  }) async {
    // Menambahkan custom ringtone pada Android dari berkas dalam folder raw
    final androidPlatformChannelSpecifics = AndroidNotificationDetails(
      channelId,
      channelName,
      importance: Importance.max,
      priority: Priority.high,
      sound: const RawResourceAndroidNotificationSound('slow_spring_board'),
    );
    // Menambahkan custom ringtone pada iOS yang terdaftar eksplisit melalui Xcode
    const iOSPlatformChannelSpecifics = DarwinNotificationDetails(
      sound: 'slow_spring_board.aiff',
      presentSound: true,
    );
    final notificationDetails = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );
    await flutterLocalNotificationsPlugin.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: notificationDetails,
      payload: payload,
    );
  }

  Future<void> showBigPictureNotification({
    required int id,
    required String title,
    required String body,
    required String payload,
    String channelId = "2",
    String channelName = "Big Picture Notification",
  }) async {
    // Mengunduh dan menyimpan gambar secara lokal (metode local image).
    // Cara ini digunakan sebab fitur Big Picture di iOS HANYA mendukung lewat file path (local image).
    final String largeIconPath =
        await httpService.downloadAndSaveFile('https://dummyimage.com/48x48', 'largeIcon');

    final String bigPicturePath =
        await httpService.downloadAndSaveFile('https://dummyimage.com/600x200', 'bigPicture.jpg');

    // Menyiapkan gaya tampilan (style) notifikasi khusus platform Android untuk menampilkan gambar berukuran besar.
    // Memanggil object FilePathAndroidBitmap sebab kita mengekstrak gambar dari berkas tersimpan.
    // Jika kita menggunakan base64, kita bisa memakai ByteArrayAndroidBitmap.fromBase64String().
    // Jika direct via URL array byte, kita menyematkan ByteArrayAndroidBitmap() sederhana.
    final BigPictureStyleInformation bigPictureStyleInformation = BigPictureStyleInformation(
        FilePathAndroidBitmap(bigPicturePath),
        largeIcon: FilePathAndroidBitmap(largeIconPath),
        contentTitle: 'overridden <b>big</b> content title',
        htmlFormatContentTitle: true,
        summaryText: 'summary <i>text</i>',
        htmlFormatSummaryText: true);

    // Konfigurasi spesifik Android. Kita menyuntikkan custom style informasi gambar besar (styleInformation).
    final androidPlatformChannelSpecifics = AndroidNotificationDetails(
      channelId,
      channelName,
      importance: Importance.max,
      priority: Priority.high,
      styleInformation: bigPictureStyleInformation,
    );
    // Konfigurasi spesifik iOS. Kita melampirkan gambar lewat lampiran (attachments) yang ditautkan ke OS.
    // Argumen mutlak membutuhkan alamat String path lokasi persis dari berkas gambar tersebut (local image requirement).
    final iOSPlatformChannelSpecifics = DarwinNotificationDetails(
      attachments: [
        DarwinNotificationAttachment(
          bigPicturePath,
          hideThumbnail: false,
        )
      ],
    );
    final notificationDetails = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );
    await flutterLocalNotificationsPlugin.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: notificationDetails,
      payload: payload,
    );
  }
}
