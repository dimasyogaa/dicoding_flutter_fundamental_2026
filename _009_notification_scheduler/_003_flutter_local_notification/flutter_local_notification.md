
# Flutter Local Notifications (flutter_local_notifications)

## Gambaran Singkat
Di pub.dev ada banyak package notifikasi. Salah satu yang paling populer dan masuk daftar **Flutter Favorite** adalah **Flutter Local Notifications** (`flutter_local_notifications`).

Package ini dibuat komunitas Flutter untuk memudahkan developer:
- membuat notifikasi tanpa membangun dari nol,
- menjalankan notifikasi di beberapa platform sekaligus.

---

## 1) Teknologi yang Dipakai (Native)
Package ini terus dikembangkan dan mendukung:
- Android
- iOS
- Linux
- macOS

Teknologi native yang dipakai:

| Platform/OS | Teknologi |
|---|---|
| Android | NotificationCompat APIs |
| iOS | UserNotification APIs |
| macOS | NSUserNotification APIs |
| Linux | Desktop Notifications Specification |

---

# 2) Istilah Penting di Android Notification

> Bagian ini penting supaya notifikasi tidak bentrok/berantakan dan mudah dikelola.

## A) Notification ID
Angka unik untuk identitas notifikasi.

Dipakai untuk:
- update notifikasi tertentu
- cancel notifikasi tertentu
- mengelola notifikasi terjadwal

Contoh: notifikasi jadwal punya ID tertentu → mau dibatalkan cukup pakai ID itu.

---

## B) Notification Channel
Diperkenalkan Android 8.0 (Oreo).

Channel adalah “kategori” notifikasi, dan tiap channel punya setting sendiri:
- suara
- getar
- visibilitas di lock screen
- dll

Secara default developer menyiapkan channel, tapi user bisa mengatur preferensi per channel.

> Ilustrasi: `dos-52055642b6e1cb2accc20fc32d6bd9c820240925161011.png`

---

## C) Channel ID
String unik untuk mengidentifikasi channel.

- ditetapkan oleh developer
- digunakan saat mengirim notifikasi agar notifikasi masuk channel yang benar
- harus unik antar channel

---

## D) Channel Name
Nama channel yang terlihat oleh user.

Harus:
- deskriptif
- singkat (tidak bertele-tele)

Contoh:
- “Notifikasi Pesan”
- “Notifikasi Grup”

> Ilustrasi: `dos-df87a12a9441c0a8daca4649d81af54920240925160626.jpeg`

---

## E) Channel Description
Deskripsi singkat channel.

Fungsi:
- memberi informasi tambahan ke user mengenai tujuan channel
- membantu user memutuskan pengaturan notifikasi

> Ilustrasi: `dos-2134d04f99b17e305c435ad28ee7654020240925160626.jpeg`

---

# 3) Fitur Umum Flutter Local Notifications
Package ini punya fitur luas, misalnya:
- notifikasi basic (sederhana)
- schedule (penjadwalan)
- periodic (berkala)
- fitur khusus platform tertentu

Di bawah ini adalah contoh fitur yang sering dipakai.

---

## 3.1 Menampilkan Notifikasi Sederhana (Basic)

Contoh kode:
```dart
Future<void> showNotification() async {
  const AndroidNotificationDetails androidPlatformChannelSpecifics =
      AndroidNotificationDetails(
    'your channel id',
    'your channel name',
    channelDescription: 'your channel description',
    importance: Importance.max,
    priority: Priority.high,
    ticker: 'ticker',
  );

  const DarwinNotificationDetails iOSPlatformChannelSpecifics =
      DarwinNotificationDetails();

  const NotificationDetails platformChannelSpecifics = NotificationDetails(
    android: androidPlatformChannelSpecifics,
    iOS: iOSPlatformChannelSpecifics,
  );

  await flutterLocalNotificationsPlugin.show(
    0,
    'plain title',
    'plain body',
    platformChannelSpecifics,
    payload: 'plain notification',
  );
}
````

### Penjelasan variabel penting

#### A) `androidPlatformChannelSpecifics` (Android)

Objek `AndroidNotificationDetails` untuk mengatur notifikasi Android.

Parameter penting:

* `channelId` → identitas channel
* `channelName` → nama channel
* `channelDescription` → deskripsi channel
* `importance` → tingkat kepentingan (Android 8+)
* `priority` → prioritas notifikasi (Android 7.1 ke bawah)
* `ticker` → teks untuk aksesibilitas

> Selain ini masih banyak opsi lain di `AndroidNotificationDetails`.

#### B) `iOSPlatformChannelSpecifics` (iOS/macOS)

Objek `DarwinNotificationDetails` untuk notifikasi iOS & macOS.

Opsi yang umum:

* `presentAlert` → tampil sebagai alert atau tidak
* `presentBadge` → update badge ikon app atau tidak
* `presentSound` → bunyikan suara atau tidak
* `presentBanner` → tampil sebagai banner atau tidak
* `attachments` → lampiran (gambar/video/file)

#### C) `platformChannelSpecifics`

Objek `NotificationDetails` untuk “membungkus” konfigurasi per platform.

#### D) `show(...)`

Memunculkan notifikasi.

Parameter inti:

* notificationId
* title
* body
* notificationDetails

Tambahan:

* `payload` untuk menyisipkan data (misal untuk navigasi saat notifikasi ditekan)

---

## 3.2 Menampilkan Notifikasi Group (Android) / Thread (iOS)

### A) Group Notification (Android)

Kunci utamanya:

* `groupKey` → penanda grup
* `setAsGroupSummary` → notifikasi ringkasan (summary)

Contoh (dipanggil beberapa kali + summary):

```dart
Future<void> _showGroupedNotifications() async {
  const String groupKey = 'com.android.example.WORK_EMAIL';
  const String groupChannelId = 'grouped channel id';
  const String groupChannelName = 'grouped channel name';
  const String groupChannelDescription = 'grouped channel description';

  const AndroidNotificationDetails firstNotificationAndroidSpecifics =
      AndroidNotificationDetails(
    groupChannelId,
    groupChannelName,
    channelDescription: groupChannelDescription,
    importance: Importance.max,
    priority: Priority.high,
    groupKey: groupKey,
  );
  const NotificationDetails firstNotificationPlatformSpecifics =
      NotificationDetails(android: firstNotificationAndroidSpecifics);

  await flutterLocalNotificationsPlugin.show(
    id++,
    'Alex Faarborg',
    'You will not believe...',
    firstNotificationPlatformSpecifics,
  );

  const AndroidNotificationDetails secondNotificationAndroidSpecifics =
      AndroidNotificationDetails(
    groupChannelId,
    groupChannelName,
    channelDescription: groupChannelDescription,
    importance: Importance.max,
    priority: Priority.high,
    groupKey: groupKey,
  );
  const NotificationDetails secondNotificationPlatformSpecifics =
      NotificationDetails(android: secondNotificationAndroidSpecifics);

  await flutterLocalNotificationsPlugin.show(
    id++,
    'Jeff Chang',
    'Please join us to celebrate the...',
    secondNotificationPlatformSpecifics,
  );

  const List<String> lines = <String>[
    'Alex Faarborg  You will not believe...',
    'Jeff Chang   Please join us to celebrate the...'
  ];
  const InboxStyleInformation inboxStyleInformation = InboxStyleInformation(
    lines,
    contentTitle: '2 new messages',
    summaryText: '2 messages from 2 conversations',
  );

  const AndroidNotificationDetails androidNotificationDetails =
      AndroidNotificationDetails(
    groupChannelId,
    groupChannelName,
    channelDescription: groupChannelDescription,
    styleInformation: inboxStyleInformation,
    groupKey: groupKey,
    setAsGroupSummary: true,
  );
  const NotificationDetails notificationDetails =
      NotificationDetails(android: androidNotificationDetails);

  await flutterLocalNotificationsPlugin.show(
    id++,
    '2 new messages',
    '2 conversations',
    notificationDetails,
  );
}
```

Cara kerjanya:

* Android mengelompokkan notifikasi yang punya `groupKey` sama
* `setAsGroupSummary: true` membuat notifikasi ringkasan untuk kompatibilitas (terutama device lama)

Tampilan contoh:

* di atas API 24 vs API 24 ke bawah:

    * `dos-efd1dd823300b4f451231431e15c5d7920240925161829.gif`

---

### B) Thread Notification (iOS)

Kunci utamanya:

* `threadIdentifier`

Notifikasi dengan `threadIdentifier` sama → dikelompokkan menjadi satu thread.

```dart
Future<void> _showNotificationsWithThreadIdentifier() async {
  NotificationDetails buildNotificationDetailsForThread(
    String threadIdentifier,
  ) {
    final DarwinNotificationDetails darwinNotificationDetails =
        DarwinNotificationDetails(threadIdentifier: threadIdentifier);
    return NotificationDetails(iOS: darwinNotificationDetails);
  }

  final NotificationDetails thread1PlatformChannelSpecifics =
      buildNotificationDetailsForThread('thread1');
  final NotificationDetails thread2PlatformChannelSpecifics =
      buildNotificationDetailsForThread('thread2');

  await flutterLocalNotificationsPlugin.show(
    id++,
    'thread 1',
    'first notification',
    thread1PlatformChannelSpecifics,
  );
  await flutterLocalNotificationsPlugin.show(
    id++,
    'thread 1',
    'second notification',
    thread1PlatformChannelSpecifics,
  );
  await flutterLocalNotificationsPlugin.show(
    id++,
    'thread 1',
    'third notification',
    thread1PlatformChannelSpecifics,
  );

  await flutterLocalNotificationsPlugin.show(
    id++,
    'thread 2',
    'first notification',
    thread2PlatformChannelSpecifics,
  );
  await flutterLocalNotificationsPlugin.show(
    id++,
    'thread 2',
    'second notification',
    thread2PlatformChannelSpecifics,
  );
  await flutterLocalNotificationsPlugin.show(
    id++,
    'thread 2',
    'third notification',
    thread2PlatformChannelSpecifics,
  );
}
```

---

## 3.3 Menampilkan Notifikasi dengan Gambar (Big Picture)

Konsep intinya:

1. Unduh gambar → simpan ke storage → dapatkan path
2. Lampirkan path itu ke konfigurasi notifikasi

### A) Helper: download dan simpan file

```dart
Future<String> _downloadAndSaveFile(String url, String fileName) async {
  final Directory directory = await getApplicationDocumentsDirectory();
  final String filePath = '${directory.path}/$fileName';
  final http.Response response = await http.get(Uri.parse(url));
  final File file = File(filePath);
  await file.writeAsBytes(response.bodyBytes);
  return filePath;
}
```

### B) Tampilkan notifikasi dengan gambar

```dart
Future<void> _showBigPictureNotification() async {
  final String largeIconPath =
      await _downloadAndSaveFile('https://dummyimage.com/48x48', 'largeIcon');

  final String bigPicturePath = await _downloadAndSaveFile(
    'https://dummyimage.com/600x200',
    'bigPicture.jpg',
  );

  // Android: butuh thumbnail (largeIcon) + gambar besar (bigPicture)
  final BigPictureStyleInformation bigPictureStyleInformation =
      BigPictureStyleInformation(
    FilePathAndroidBitmap(bigPicturePath),
    hideExpandedLargeIcon: true,
    contentTitle: 'overridden <b>big</b> content title',
    htmlFormatContentTitle: true,
    summaryText: 'summary <i>text</i>',
    htmlFormatSummaryText: true,
  );

  final androidPlatformChannelSpecifics = AndroidNotificationDetails(
    channelId,
    channelName,
    importance: Importance.max,
    priority: Priority.high,
    largeIcon: FilePathAndroidBitmap(largeIconPath),
    styleInformation: bigPictureStyleInformation,
  );

  // iOS: cukup attachment (thumbnail/lampiran)
  final iOSPlatformChannelSpecifics = DarwinNotificationDetails(
    attachments: [
      DarwinNotificationAttachment(
        bigPicturePath,
        hideThumbnail: false,
      ),
    ],
  );

  final notificationDetails = NotificationDetails(
    android: androidPlatformChannelSpecifics,
    iOS: iOSPlatformChannelSpecifics,
  );

  await flutterLocalNotificationsPlugin.show(
    id,
    'notification with attachment title',
    'notification with attachment body',
    notificationDetails,
    payload: payload,
  );
}
```

### Penjelasan cepat per platform

#### Android

* `largeIconPath` → ikon kecil (thumbnail) saat collapsed
* `bigPicturePath` → gambar besar saat expanded
* style utama: `BigPictureStyleInformation`

> Ilustrasi big picture: `dos-bc17308d4c811f245ba59444b5f2c77c20240925160627.jpeg`
> Sumber: *Create an expandable notification*

#### iOS

* cukup pakai `DarwinNotificationAttachment(bigPicturePath)`
* `hideThumbnail: false` agar thumbnail muncul saat collapsed (dan bisa disembunyikan saat expanded sesuai kebutuhan)

---

# Ringkasan Super Cepat (Biar Nempel)

* `flutter_local_notifications` = Flutter Favorite untuk notifikasi lintas platform (Android/iOS/macOS/Linux)
* Android butuh konsep penting:

    * **Notification ID**
    * **Channel** (Channel ID, Name, Description)
* Notifikasi dasar:

    * buat `AndroidNotificationDetails` + `DarwinNotificationDetails`
    * bungkus ke `NotificationDetails`
    * tampilkan dengan `show(id, title, body, details, payload)`
* Group/Thread:

    * Android: `groupKey` + `setAsGroupSummary`
    * iOS: `threadIdentifier`
* Big Picture:

    * unduh & simpan gambar → dapatkan path → lampirkan ke notifikasi

```
```
