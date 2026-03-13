import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart';
import 'package:notification_app/services/http_service.dart';

import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

// Variabel selectNotificationStream mencatat respons pengguna saat menekan notifikasi.
// Ini hanya aktif saat aplikasi sedang berjalan atau pada foreground.
final StreamController<String?> selectNotificationStream = StreamController<String?>.broadcast();

class LocalNotificationService {
  final HttpService httpService;

  LocalNotificationService(this.httpService);

  // Fungsi pengecekan sebelum inisiasi: Memastikan Android mendapat izin menyetel alarm yang presisi (exact). 
  // Alarm akurat ini esensial bagi fitur notifikasi terjadwal (schedule notification)
  Future<bool> _requestExactAlarmsPermission() async {
    return await flutterLocalNotificationsPlugin
            .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
            ?.requestExactAlarmsPermission() ??
        false;
  }

  // Fungsi inisialisasi dijalankan sekali di awal saat aplikasi pertama kali dibuka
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

  // Fungsi utama untuk menangani permintaan izin (permission) dari popup dialog pada perangkat pengguna.
  Future<bool?> requestPermissions() async {
    // Mengecek apakah HP yang membuka aplikasi ini adalah iOS (iPhone/iPad)
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      // Platform iOS cukup menjalankan method requestPermissions dengan konfigurasi yang diperlukan.
      // 1. Mengambil 'kunci spesifik' dari plugin ini khusus untuk mengatur notifikasi di platform iOS
      final iOSImplementation = flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
          
      // 2. Langsung memunculkan layar tembak pop-up OS meminta izin lengkap (Teks Alert, Angka Badge, dan Efek Suara)
      return await iOSImplementation?.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      
    // Mengecek apakah HP pengguna adalah Android
    } else if (defaultTargetPlatform == TargetPlatform.android) {
      // 1. Mengambil 'kunci spesifik' dari plugin ini khusus untuk mengatur notifikasi di platform Android
      final androidImplementation = flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
          
      // 2. Meminta izin primer untuk dapat menayangkan banner notifikasi (pop-up Android native)
      final requestNotificationsPermission =
          await androidImplementation?.requestNotificationsPermission();
          
      // 3. Memastikan kembali ke sistem apakah setelah ditanya, perizinan tersebut benar-benar berstatus "Diizinkan"
      final notificationEnabled = await _isAndroidPermissionGranted();
      
      // 4. Khusus fitur Schedule (Jadwal), kita wjib meminta juga izin agar perangkat memperbolehkan menyetel alarm waktu secara akurat
      final requestAlarmEnabled = await _requestExactAlarmsPermission();
      
      // 5. Kesimpulan final: Harus mengembalikan nilai TRUE jika ketiga syarat terpenuhi:
      // (1) Izin notifikasi disetujui, (2) Status dicek benar aktif, dan (3) Izin alarm akurat disetujui
      return (requestNotificationsPermission ?? false) &&
          notificationEnabled &&
          requestAlarmEnabled;
          
    // Jika ternyata berjalan di perangkat selain iOS atau Android (misal Website atau Dekstop)
    } else {
      return false; // Anggap saja tidak diizinkan atau tidak disokong
    }
  }

  // Fungsi yang bertugas memunculkan Notifikasi Biasa ke layar HP
  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    required String payload,
    String channelId = "1",
    String channelName = "Simple Notification",
  }) async {
    // 1. Menyiapkan aturan Notifikasi khusus Android 
    //    (contoh: menyalakan ringtone dari folder lokal res/raw HP)
    final androidPlatformChannelSpecifics = AndroidNotificationDetails(
      channelId,
      channelName,
      importance: Importance.max, // Maksimal agar muncul sebagai banner di atas layar
      priority: Priority.high,    // Prioritas tinggi agar tidak tersembunyi
      sound: const RawResourceAndroidNotificationSound('slow_spring_board'),
    );
    // 2. Menyiapkan aturan Notifikasi khusus iOS 
    //    (menggunakan file suara 'slow_spring_board.aiff' yang didaftarkan lewat Xcode)
    const iOSPlatformChannelSpecifics = DarwinNotificationDetails(
      sound: 'slow_spring_board.aiff',
      presentSound: true,
    );
    
    // 3. Menggabungkan kedua aturan (Android & iOS) tersebut dalam 1 wadah
    final notificationDetails = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );
    
    // 4. Perintah final untuk memunculkan notifikasi tersebut sekarang juga! (metode .show)
    await flutterLocalNotificationsPlugin.show(
      id: id,            // ID unik dari notifikasinya
      title: title,      // Judul pesan
      body: body,        // Isi (body) pesan
      notificationDetails: notificationDetails, // Pengaturan channelnya
      payload: payload,  // Data rahasia yang disimpan di background saat banner notif ini di-klik
    );
  }

  // Fungsi yang bertugas memunculkan Notifikasi Gambar Besar (Big Picture Notification)
  Future<void> showBigPictureNotification({
    required int id,
    required String title,
    required String body,
    required String payload,
    String channelId = "2",
    String channelName = "Big Picture Notification",
  }) async {
    // 1. Mengunduh dan menyimpan gambar secara lokal (metode local image).
    //    Kombinasi Flutter + HTTP Service akan mengunduh gambar dari internet lalu menyimpannya ke memori HP.
    //    Cara ini adalah 'kewajiban' sebab fitur Big Picture di iOS HANYA mengenali gambar dari memori lokal (path image).
    final String largeIconPath =
        await httpService.downloadAndSaveFile('https://dummyimage.com/48x48', 'largeIcon');

    final String bigPicturePath =
        await httpService.downloadAndSaveFile('https://dummyimage.com/600x200', 'bigPicture.jpg');

    // 2. Menyiapkan gaya tampilan (style) notifikasi khusus platform Android untuk me-render gambar besar.
    //    Memanggil object FilePathAndroidBitmap sebab kita mengekstrak gambar yang ditaruh di memori direktori HP kita.
    //    (Ada metode lain seperti ByteArray atau Base64, tapi sangat tak disarankan bila menargetkan ke iOS juga)
    final BigPictureStyleInformation bigPictureStyleInformation = BigPictureStyleInformation(
        FilePathAndroidBitmap(bigPicturePath),
        largeIcon: FilePathAndroidBitmap(largeIconPath),
        contentTitle: 'overridden <b>big</b> content title', // Pesan teks yang dimodif pakai HTML
        htmlFormatContentTitle: true,
        summaryText: 'summary <i>text</i>',
        htmlFormatSummaryText: true);

    // 3. Konfigurasi spesifik Android. Kita menyuntikkan custom style gambarnya ke dalamnya.
    final androidPlatformChannelSpecifics = AndroidNotificationDetails(
      channelId,
      channelName,
      importance: Importance.max,
      priority: Priority.high,
      styleInformation: bigPictureStyleInformation,
    );
    
    // 4. Konfigurasi spesifik iOS. Kita melampirkan gambar lewat lampiran (attachments) yang ditautkan ke sistem OS-nya.
    //    Argumen mutlak membutuhkan alamat persis wujud fisik file gambar yang sudah kita unduh tadi.
    final iOSPlatformChannelSpecifics = DarwinNotificationDetails(
      attachments: [
        DarwinNotificationAttachment(
          bigPicturePath,
          hideThumbnail: false,
        )
      ],
    );
    
    // 5. Wadahi dua konfigurasi ini
    final notificationDetails = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );
    
    // 6. Tampilkan notifikasinya sekarang (menyiarkan method .show())!
    await flutterLocalNotificationsPlugin.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: notificationDetails,
      payload: payload,
    );
  }

  Future<void> configureLocalTimeZone() async {
    // Fitur ini membutuhkan ketepatan momen berdasarkan zona waktu perangkat. Jadi, kita perlu mengetahui zona waktu perangkat terlebih dahulu.
    tz.initializeTimeZones();
    final TimezoneInfo timeZoneName = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timeZoneName.identifier));
  }

  tz.TZDateTime _nextInstanceOfTenAM() {
    // Menjadwalkan waktu acuan: pukul 10:00 pagi setiap hari.
    
    // Mengambil waktu saat ini pada perangkat berdasarkan lokasinya
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    // Mengatur rencana waktu menjadi hari ini pukul 10 pagi
    tz.TZDateTime scheduledDate = tz.TZDateTime(tz.local, now.year, now.month, now.day, 10);
    
    // Pengecekan: Jika waktu saat ini sudah MELEWATI jam 10 pagi hari ini, 
    // maka kita harus menambahkan rentang +1 hari agar berbunyi di besok harinya pukul 10 pagi.
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    return scheduledDate;
  }

  Future<void> scheduleDailyTenAMNotification({
    required int id,
    String channelId = "3",
    String channelName = "Schedule Notification",
  }) async {
    final androidPlatformChannelSpecifics = AndroidNotificationDetails(
      channelId,
      channelName,
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
    );
    const iOSPlatformChannelSpecifics = DarwinNotificationDetails();

    final notificationDetails = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );

    // Mendapatkan objek waktu kapan notifikasi dimunculkan via logic fungsi _nextInstanceOfTenAM()
    final datetimeSchedule = _nextInstanceOfTenAM();

    // Memanfaatkan method .zonedSchedule() alih-alih .show() biasa.
    // Metode ini mengatur presisi kemunculan notifikasi sesuai zona waktu lokal.
    await flutterLocalNotificationsPlugin.zonedSchedule(
      id: id, // ID unik
      title: 'Daily scheduled notification title',
      body: 'This is a body of daily scheduled notification',
      scheduledDate: datetimeSchedule, // Tanggal terjadwal akurat
      notificationDetails: notificationDetails, // Aturan platform Android atau iOS
      // exactAllowWhileIdle sangat penting bagi Android agar notifikasi ini tetap tayang tepat waktu
      // walau HP pengguna sedang dalam mode menganggur (idle/doze mode/hemat daya rendah).
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      // matchDateTimeComponents: DateTimeComponents.time berarti notifikasi yang tayang jam 10 pagi ini akan diulang
      // terus berulang secara konstan setiap hari di waktu yang sama tersebut.
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  // Fungsi untuk mengecek daftar notifikasi apa saja yang statusnya saat ini 'pending' (menunggu / mengantre dalam jadwal)
  Future<List<PendingNotificationRequest>> pendingNotificationRequests() async {
    final List<PendingNotificationRequest> pendingNotificationRequests =
        await flutterLocalNotificationsPlugin.pendingNotificationRequests();
    return pendingNotificationRequests;
  }

  // Fungsi untuk menggagalkan munculnya notifikasi terjadwal secara spesifik berdasarkan parameter ID-nya
  Future<void> cancelNotification(int id) async {
    await flutterLocalNotificationsPlugin.cancel(id: id);
  }
}
