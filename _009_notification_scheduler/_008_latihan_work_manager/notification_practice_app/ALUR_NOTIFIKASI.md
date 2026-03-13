# Alur Notifikasi (Flutter Local Notifications)

Dokumentasi ini dibuat dengan bahasa yang sederhana agar mudah dipahami oleh pemula. Di sini kita akan belajar alur kerja dari fitur notifikasi lokal (menggunakan _package_ `flutter_local_notifications`), mulai dari persiapan, cara meminta izin, memunculkan notifikasi biasa, notifikasi bergambar, hingga **notifikasi terjadwal** dan **pending notification**.

---

## 1. Persiapan Sisi Platform (Android & iOS)

Sebelum mulai _coding_ di Flutter (Dart), ada beberapa persiapan wajib di folder bawaan OS (_native_):

### **Android**
- **Desugaring:** Mengaktifkan konfigurasi `coreLibraryDesugaringEnabled` pada `app/build.gradle` agar sistem Android lama tetap mengenali fitur waktu (Java) terbaru.
- **Izin Khusus Notifikasi & Alarm (Permission):** Ditambahkan pada `AndroidManifest.xml`.
  - `POST_NOTIFICATIONS` (mulai Android 13+) untuk boleh menayangkan notifikasi.
  - `RECEIVE_BOOT_COMPLETED` agar HP yang baru menyala (restart) bisa menjadwalkan ulang notensinya tanpa hilang.
  - `SCHEDULE_EXACT_ALARM` dan `USE_EXACT_ALARM` agar alarm atau waktu jadwalnya dijamin akurat alias tepat waktu.
- **Ikon dan Suara:** Taruh gambar kotak ikon di folder `res/drawable` dan nada dering (`.mp3` dsb) di folder `res/raw`.
- **Receiver Otomatis:** Menambahkan komponen `receiver` di `AndroidManifest.xml` agar HP mau mengeksekusi notifikasi kapan saja sesuai jadwal walau kita sedang tidak menekan apa-apa.

### **iOS**
- Buka file `AppDelegate.swift` lalu tambahkan baris pendaftaran (registrasi) plugin notifikasi.
- Sediakan juga perintah penjagaan "bersih-bersih" (membersihkan notifikasi jika aplikasinya dihapus oleh pengguna) pada sistem lama iOS.
- Suara kustom harus didaftarkan di dalam aplikasi Xcode.

---

## 2. Menyalakan Mesin Notifikasi (Inisialisasi)
**Berkas:** `lib/services/local_notification_service.dart`

1. **Membuat Instance Utama:** Aplikasi membuat sebuah _remote control_ utama bernama `FlutterLocalNotificationsPlugin`.
2. **Setup Zona Waktu:** Sebelum membuat jadwal, aplikasi harus tahu zona waktu di mana HP pengguna berada lewat fungsi konfigurasi zona waktu (misalnya Waktu Indonesia Barat). Ini menghindari kekeliruan, misal agar notifikasi tidak malah terkirim jam 10 pagi _waktu Amerika_.
3. **Setup Ikon dan Konfigurasi:** Mendaftarkan ikon untuk Android dan izin awal `Darwin` untuk iOS.
4. **Respon Tekanan Notifikasi:** Saat aplikasi dinyalakan (`initialize()`), ia akan selalu "pasang telinga". Kalau _user_ menekan notifikasi yang muncul, HP akan mengambil _payload_ (data rahasia) dari notif itu, lalu mengirimkannya ke aliran data kita (`selectNotificationStream`) agar halaman layar bisa berpindah untuk meresponsnya.

---

## 3. Meminta Izin ke Pengguna (Request Permission)
**Berkas:** `lib/services/local_notification_service.dart` & `lib/providers/local_notification_provider.dart`

Zaman sekarang, aplikasi tidak bisa sembarangan berbunyi atau memunculkan pesan. Harus ada persetujuan yang diklik pengguna.
- Fungsi `requestPermissions()` pada _Service_ bertugas mengurus hal ini.
- **Pada OS iOS:** Murni langsung memunculkan pop-up izin otomatis ke pengguna.
- **Pada OS Android:** Diatur sedikit lebih melingkar. Kita perlu mengecek dulu apakah sudah ada izin, baru kemudian "menembak" _pop-up_ pertanyaan untuk disetujui pengguna.
- Semua hal ini dipantau oleh _Provider_ (_State Management_) `LocalNotificationProvider` agar UI aplikasi tahu persis status perizinan saat ini dan tidak perlu diulang-ulang.

---

## 4. Cara Muncul Notifikasi Biasa
**Berkas:** `lib/providers/local_notification_provider.dart` & `lib/services/local_notification_service.dart`

- Setiap notifikasi punya **KTP** sendiri-sendiri, yaitu angka `Notification ID`.
- Agar notifikasi baru tidak menimpa notifikasi lama, ID-nya selalu ditambah satu angkanya (`_notificationId ++`).
- **Method `showNotification`:** Fungsinya sangat simpel. Cukup lempar judul (`title`), isi pesan (`body`), datanya (`payload`), dan sistem akan menampilkannya saat itu juga di layar HP.

---

## 5. Cara Muncul Notifikasi dengan Gambar (Big Picture)
Menampilkan notifikasi beserta gambar (banner) yang ciamik! Walau ada 3 cara teori, cara termudahnya:
1. **Local Image (Gambar Unduhan):** Ini yang paling **disarankan!** Konsepnya: Flutter mengunduh dulu gambar dari internet secara diam-diam $\rightarrow$ disimpan ke folder/memori HP $\rightarrow$ panggil notifikasi dengan menyertakan alamat folder gambar itu. Pendekatan ini adalah **satu-satunya** cara menempel gambar yang diizinkan oleh sistem operasi iOS.

---

## 6. Apa Itu Notifikasi Terjadwal? (Scheduled Notification)
Notifikasi tidak melulu harus muncul sekarang. Kita bisa menyuruhnya muncul _**nanti**_ layaknya sebuah alarm.
- **Cara kerjanya:** Flutter menetapkan suatu rentang/jadwal menggunakan sistem zona waktu lokal (misal: "Hari ini pukul 10:00 pagi"). 
- Pemanggilannya menggunakan method **`zonedSchedule()`**. 
- Sangat digemari aplikasi yang punya fitur *reminder*, seperti pengingat ibadah, minum obat sedari jam, atau kalender mingguan.
- Kita bisa mengatur notifikasi itu berulang. Jika kita isi parameter pengulang setiap hari (`DateTimeComponents.time`), notifikasi tersebut akan konsisten berdering esok hari di jam yang kita set sebelumnya.

---

## 7. Pengertian "Pending Notification" (Penting untuk Pemula!)
Apa yang terjadi setelah kita mengatur atau menjadwalkan notifikasi untuk _besok jam 10 pagi_, padahal **sekarang masih berjam 7 pagi**? 

Di sinilah istilah **Pending Notification** digunakan. 
**Pending Notification** (notifikasi tertunda) secara sederhana adalah suatu status "masa mengantre" / "booking". Artinya, sistem HP diam-diam sudah mencatat, merekam, dan menyimpan janji _alarm_ tersebut ke dalam memorinya. Notifikasinya belum muncul di layar, statusnya sedang tertunda (*pending*), dan barulah dieksekusi memunculkan tampaknya ketika jam penunjuk HP pas menunjuk angka 10:00 pagi tiba nanti.

Di sisi pemrograman Flutter, kita bisa mengelola antrean ini:
- `pendingNotificationRequests()`: Mengambil daftar list siapa saja notifikasi kita yang saat ini bersetatus ngantre / pending jadwal. Kita bisa pamerkan list ini ke layar _Alert Dialog_ supaya pengguna tahu ("Wah, alarm saya sudah aktif untuk besok!").
- `cancel()`: Kalau misal pengguna membatalkan janjinya, kita merujuk pada `ID` angka notifikasi _pending_ tersebut, lalu kita seret perintah pembatalan agar flutter membuangnya dari daftar urutan kalender memori. Aman dan terorganisir!

---

## 8. Menangani Klik Notifikasi (Navigasi)
Bila notifikasi sudah muncul di handphone lalu ditekan pelan oleh ibu jari sang _user_, pengguna akan masuk ke aplikasi. Idealnya, ia dibawa ke halaman layar spesifik yang sedang kita sorot (misal loncat merapat ke halaman `DetailScreen` dan menampilkan rinciannya).

- **Kondisi 1: Aplikasi sedang kita gunakan (terbuka) / cuma sedang di-_minimize_.** 
  Aliran data Stream (`stream.listen`) dengan cekatan cepat mendeteksi tekanan klik tersebut, melihat parameter datanya (_Payload_), lalu mengaktifkan transisi  `Navigator.pushNamed(...)` loncat ke arah DetailScreen.
  
- **Kondisi 2: Aplikasi sebelumnya sudah ditutup total (Force Close / Mati dari Task Manager)**
  Karena ditutup, semua aliran _stream_ sebelumnya sudah tidak berfungsi. Maka saat kita buka aplikasinya via klik _banner_ notifikasi luarnya, nyawa pertama bertumpu menatap di baris kodenya file `main.dart`. Disitulah kita pasangkan kode detektif rahasia `getNotificationAppLaunchDetails()`. Baris itu melacak dan bertanya: *"Hei aplikasi, apa kamu disuruh hidup oleh gara-gara tekanan jari di notifikasi bangsat tadi?"*. 
  Kalau terbukti iya, rute pertama kita ubah takdir awalnya. Ketimbang nyasar ke beranda _home_ biasa, kita tembak rutenya meluncur ke `/detail` secara dramatis.

Pesan moralnya: Sistem ini akan berjalan indah selama fungsi _listener_ / aliran data tak sembarangan disebar bertumpuk-tumpuk ke seluruh halaman. Biarkan dia menunggu terpusat dan tidak bersinggungan. Jangan lupa dipantau!
