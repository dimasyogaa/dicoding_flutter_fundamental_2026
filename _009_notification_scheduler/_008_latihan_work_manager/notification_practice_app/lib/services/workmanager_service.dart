import 'dart:math';

import 'package:notification_app/services/http_service.dart';
import 'package:notification_app/services/local_notification_service.dart';
import 'package:notification_app/static/my_workmanager.dart';
import 'package:workmanager/workmanager.dart';

// Tanda @pragma('vm:entry-point') sangat penting.
// Ini memberi tahu sistem Android/iOS bahwa fungsi ini adalah "titik awal" (entry point)
// saat aplikasi dijalankan secara diam-diam di latar belakang (background),
// bahkan ketika aplikasi utamanya sedang tertutup.
@pragma('vm:entry-point')
void callbackDispatcher() {
  // Fungsi executeTask adalah inti dari WorkManager.
  // Semua kode di dalam sini akan dijalankan ketika tiba waktunya tugas tereksekusi.
  Workmanager().executeTask((task, inputData) async {
    
    // 1. Persiapan Service
    // Inisialisasi service yang dibutuhkan untuk mengambil data dari internet dan menampilkan notifikasi pada background.
    final httpService = HttpService();
    final localNotificationService = LocalNotificationService(httpService);
    
    // Namun kita perlu memastikan bahwa plugins yang ada dalam LocalNotificationService
    // telah diinisialisasi untuk dipanggil saat aplikasi berada di background.
    // Jika tidak memanggil `init()`, plugin Notification mungkin belum siap memunculkan notifikasi
    // dan akan terjadi error saat dipanggil di layar belakang.
    await localNotificationService.init();

    // 2. Mengecek "Tugas Apa" yang Sedang Berjalan
    // Parameter 'task' berisi nama/ID tugas yang sedang dikerjakan sistem saat ini.
    
    // --- Skenario A: Jika ini adalah One-Off Task (Tugas Sekali Jalan) ---
    if (task == MyWorkmanager.oneOff.taskName ||
        task == MyWorkmanager.oneOff.uniqueName ||
        task == Workmanager.iOSBackgroundTask) {
          
      // Cetak payload (data titipan) ke terminal/logcat untuk verifikasi.
      print("inputData: $inputData");
      
      // Tampilkan notifikasi ke layar HP pengguna.
      await localNotificationService.showNotification(
        id: 1,
        title: "One Off Task",
        body: "Task completed!",
        payload: "Background Task Payload",
      );
      
    // --- Skenario B: Jika ini adalah Periodic Task (Tugas Berulang) ---
    } else if (task == MyWorkmanager.periodic.taskName) {
      
      // Ambil angka acak dari 0 hingga 99 sebagai simulasi ID postingan.
      int randomNumber = Random().nextInt(100);
      
      // Panggil Web API (JSONPlaceholder) untuk mengunduh data teks palsu dari internet.
      final resultString = await httpService
          .getDataFromUrl("https://jsonplaceholder.typicode.com/posts/$randomNumber");
          
      // Cetak teks hasil unduhan ke terminal/logcat.
      print("result: $resultString");
      
      // Tampilkan notifikasi yang memberitahu bahwa unduhan otomatis di background berhasil.
      await localNotificationService.showNotification(
        id: 2,
        title: "Periodic Task",
        body: "Sukses mengunduh data dari background!",
        payload: "Background Task Payload",
      );
    }

    // 3. Mengabarkan Status Selesai
    // Kita WAJIB me-return Future.value(true) agar sistem operasi Android/iOS tahu 
    // bahwa pekerjaan ini sudah "selesai dan sukses".
    // Jika tidak di-return true, sistem akan mengira pekerjaan ini gagal dan akan mencoba mengulangnya terus-menerus.
    return Future.value(true);
  });
}

// Kelas ini bertugas sebagai "Remote Control" atau saklar untuk menjadwalkan tugas.
class WorkmanagerService {
  final Workmanager _workmanager;

  // Constructor: Jika tidak ada objek Workmanager yang diberikan saat inisialisasi kelas ini, 
  // maka buat instance Workmanager() baru secara otomatis (menggunakan operator ??=).
  WorkmanagerService([Workmanager? workmanager]) : _workmanager = workmanager ??= Workmanager();

  // Fungsi inisialisasi dasar yang dijalankan PERTAMA KALI saat aplikasi baru dibuka (di main.dart).
  Future<void> init() async {
    // Meminta Workmanager mengenali fungsi `callbackDispatcher` di atas sebagai tempat eksekusi.
    // 'isInDebugMode: true' akan memunculkan banner notifikasi bawaan (debug) tiap kali tugas selesai. 
    // Sangat berguna saat proses develop/testing. Sebaiknya diubah ke 'false' bila nanti rilis ke Play Store.
    await _workmanager.initialize(callbackDispatcher, isInDebugMode: true);
  }

  // Fungsi untuk menjadwalkan tugas SEKALI SAJA (One-Off).
  Future<void> runOneOffTask() async {
    await _workmanager.registerOneOffTask(
      MyWorkmanager.oneOff.uniqueName, // ID unik tugas
      MyWorkmanager.oneOff.taskName,   // Nama jenis tugas
      
      // Constraints (Syarat): Tugas HANYA AKAN DIJALANKAN JIKA HP pengguna TERHUBUNG ke internet.
      // Jika HP sedang offline/mode pesawat, tugas ini ditunda oleh sistem sampai HP dapat sinyal internet kembali.
      constraints: Constraints(
        networkType: NetworkType.connected,
      ),
      
      // initialDelay: Penundaan waktu. Tugas ini tidak langsung jalan seketika tombol diklik,
      // melainkan sengaja ditunda selama 5 detik ke depan.
      initialDelay: const Duration(seconds: 5),
      
      // inputData: Paket data rahasia/titipan (Payload) yang kita kirimkan ke pekerjaan background.
      inputData: {
        "data": "This is a valid payload from oneoff task workmanager",
      },
    );
  }

  // Fungsi untuk menjadwalkan tugas BERULANG-ULANG (Periodic).
  Future<void> runPeriodicTask() async {
    await _workmanager.registerPeriodicTask(
      MyWorkmanager.periodic.uniqueName,
      MyWorkmanager.periodic.taskName,
      
      // frequency: Periode pengulangan. 
      // Penting: Di Android, frekuensi minimum yang diizinkan adalah 15 menit! (Aturan baku dari Google).
      // Jika diisi kurang dari 15 menit, sistem akan mengabaikannya dan tetap memaksa minimum 15 menit.
      frequency: const Duration(minutes: 16),
      
      // Karena ini tugas periodik, kita beri initialDelay nol agar putaran pertama bisa langsung masuk antrean saat itu juga.
      initialDelay: Duration.zero,
      
      // Payload titipan.
      inputData: {
        "data": "This is a valid payload from periodic task workmanager",
      },
    );
  }

  // Fungsi "Sapu Jagat" untuk MEMBATALKAN/MENGHAPUS SEMUA antrean tugas yang ada di memori latar belakang.
  Future<void> cancelAllTask() async {
    await _workmanager.cancelAll();
  }
}
