import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:notification_app/services/local_notification_service.dart';

class LocalNotificationProvider extends ChangeNotifier {
  final LocalNotificationService flutterNotificationService;

  LocalNotificationProvider(this.flutterNotificationService);

  // Notification ID bertugas sebagai identifier unik dari notifikasi.
  // Hal ini memungkinkan sistem untuk mengelola setiap notifikasi secara individual.
  int _notificationId = 0;
  bool? _permission = false;
  bool? get permission => _permission;

  // State (data) untuk menyimpan daftar notifikasi yang sedang menunggu (pending) untuk ditampilkan
  List<PendingNotificationRequest> pendingNotificationRequests = [];

  // Fungsi untuk 'menyuruh' sistem menanyakan izin memunculkan notifikasi kepada pengguna
  // Fungsi ini diteruskan dari method 'requestPermissions' di local_notification_service 
  Future<void> requestPermissions() async {
    _permission = await flutterNotificationService.requestPermissions();
    notifyListeners(); // Pembaruan UI agar mengabarkan layar HP bila status izinnya sudah selesai didapat
  }

  // Fungsi agar UI bisa memicu kemunculan Notifikasi Biasa
  void showNotification() {
    // Menambahkan nilai target _notificationId (angka 1, 2, 3) setiap kali di klik/dipanggil,
    // agar notifikasi yang muncul di HP tidak saling menimpa / menggantikan satu sama lain (biar rukun semua muncul).
    _notificationId += 1;
    flutterNotificationService.showNotification(
      id: _notificationId,
      title: "New Notification",
      body: "This is a new notification with id $_notificationId",
      payload: "This is a payload from notification with id $_notificationId",
    );
  }

  // Fungsi agar UI bisa memicu kemunculan Notifikasi berdesain Gambar Besar (Big Picture)
  void showBigPictureNotification() {
    _notificationId += 1; // Sama halnya dengan di atas, amankan ID agar tidak numpuk
    flutterNotificationService.showBigPictureNotification(
      id: _notificationId,
      title: "New Big Picture Notification",
      body: "This is a new big picture notification with id $_notificationId",
      payload: "This is a payload from big picture notification with id $_notificationId",
    );
  }

  // Fungsi untuk memicu / membuat notifikasi terjadwal (pukul 10 pagi) dari UI
  void scheduleDailyTenAMNotification() {
    _notificationId += 1; // ID unik agar tiap jadwal tidak saling menindih
    flutterNotificationService.scheduleDailyTenAMNotification(
      id: _notificationId,
    );
  }

  // Fungsi untuk mengambil daftar notifikasi terjadwal yang sedang 'pending' lalu menyimpannya ke state
  Future<void> checkPendingNotificationRequests(BuildContext context) async {
    pendingNotificationRequests = await flutterNotificationService.pendingNotificationRequests();
    notifyListeners(); // Memperbarui tampilan UI agar menampilkan daftar pending terbaru
  }

  // Fungsi untuk mencegah/membatalkan notifikasi yang sudah terjadwal berdasarkan ID-nya
  Future<void> cancelNotification(int id) async {
    await flutterNotificationService.cancelNotification(id);
  }
}
