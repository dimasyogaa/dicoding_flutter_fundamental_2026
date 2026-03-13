import 'package:flutter/material.dart';
import 'package:notification_app/services/local_notification_service.dart';

class LocalNotificationProvider extends ChangeNotifier {
  final LocalNotificationService flutterNotificationService;

  LocalNotificationProvider(this.flutterNotificationService);

  // Notification ID bertugas sebagai identifier unik dari notifikasi.
  // Hal ini memungkinkan sistem untuk mengelola setiap notifikasi secara individual.
  int _notificationId = 0;
  bool? _permission = false;
  bool? get permission => _permission;

  Future<void> requestPermissions() async {
    _permission = await flutterNotificationService.requestPermissions();
    notifyListeners();
  }

  void showNotification() {
    // Menambahkan nilai target _notificationId setiap kali dipanggil,
    // agar notifikasi tidak saling menimpa karena identifiernya berubah-ubah.
    _notificationId += 1;
    flutterNotificationService.showNotification(
      id: _notificationId,
      title: "New Notification",
      body: "This is a new notification with id $_notificationId",
      payload: "This is a payload from notification with id $_notificationId",
    );
  }

  void showBigPictureNotification() {
    _notificationId += 1;
    flutterNotificationService.showBigPictureNotification(
      id: _notificationId,
      title: "New Big Picture Notification",
      body: "This is a new big picture notification with id $_notificationId",
      payload: "This is a payload from big picture notification with id $_notificationId",
    );
  }
}
