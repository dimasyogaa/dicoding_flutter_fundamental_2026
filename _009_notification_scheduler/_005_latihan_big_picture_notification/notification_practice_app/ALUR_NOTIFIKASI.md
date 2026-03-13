# Alur Notifikasi (Flutter Local Notifications)

Dokumentasi ini dibuat untuk memudahkan pemula dalam memahami alur kerja fitur notifikasi lokal (menggunakan _package_ `flutter_local_notifications`), mulai dari inisialisasi, perizinan, penampilan notifikasi, hingga penanganan navigasi ketika notifikasi ditekan.

---

## 1. Konfigurasi Sisi Platform

Sebelum menulis kode Dart, ada beberapa persiapan pada folder _native_ (`android` dan `ios`):

### **Android:**
- **Desugaring:** Mengaktifkan `coreLibraryDesugaringEnabled` pada file `app/build.gradle` agar mendukung Java versi baru di Android lama.
- **Permission:** Menambahkan tag `<uses-permission>` (khususnya izin `POST_NOTIFICATIONS` untuk Android 13+ dan `VIBRATE`) pada `AndroidManifest.xml`.
- **Ikon dan Suara:** Menambahkan gambar ikon `app_icon` di dalam `res/drawable` serta berkas custom ringtone (misal `.mp3` atau `.wav`) pda folder `res/raw`.

### **iOS:**
- Menyiapkan delegasi `AppDelegate.swift` untuk meregistrasi plugin notifikasi di _background_ atau _foreground_.
- Menambahkan berkas custom ringtone langsung lewat registrasi eksplisit di aplikasi Xcode (tidak bisa hanya ditaruh di dalam folder).

---

## 2. Inisialisasi Service Notifikasi
**Berkas:** `lib/services/local_notification_service.dart`

1. **Membuat Instance:** Aplikasi membuat konfigurasi awal menggunakan `FlutterLocalNotificationsPlugin`. 
2. **Setup Ikon dan Konfigurasi:** Mendaftarkan referensi desain ikon Android dan konfigurasi `Darwin` (iOS). 
3. **Mendaftarkan Callback Tekanan Notifikasi:** Saat aplikasi diinisialisasi (`initialize()`), ia mendengarkan parameter `onDidReceiveNotificationResponse`. Bila terdapat payload, maka payload tersebut dimasukkan ke dalam keranjang `selectNotificationStream` (StreamController global).

---

## 3. Meminta Izin (Request Permission)
**Berkas Utama:** `lib/services/local_notification_service.dart` & `lib/providers/local_notification_provider.dart`

Sistem operasi saat ini mendasarkan diri pada izin (permission) ketat:
- Fungsi `requestPermissions()` pada Service berperan sebagai pengelola utamanya.
- **Pada iOS:** Langsung menjalankan perintah request ke OS pengguna.
- **Pada Android:** Dicek dulu menggunakan `_isAndroidPermissionGranted()`. Jika mengembalikan `false` (belum pernah diberi izin), maka akan memanggil `_requestAndroidNotificationsPermission()` untuk memunculkan _pop-up_ dari sistem agar user setuju/menolak.
- **State Management:** Provider (`LocalNotificationProvider`) dipanggil ketika aplikasi pertama kali dibuka (melalui fungsi main) atau lewat tombol untuk terus memantau status `permission` ini.

---

## 4. Menampilkan Notifikasi
**Berkas Utama:** `lib/providers/local_notification_provider.dart` & `lib/services/local_notification_service.dart`

- Notifikasi memerlukan semacam identifikasi khusus, yaitu `Notification ID` tipikal _integer_ (angka).
- Pada `LocalNotificationProvider`, ada _state_ `_notificationId`. Setiap kali notifikasi baru akan dipanggil, nilainya ditingkatkan (`+1`). Tujuannya adalah agar notifikasi tidak saling tumpang tindih (overwrite); masing-masing akan tampil secara individual.
- **Method `showNotification`:** Service dipanggil dengan atribut `id`, `title`, `body`, serta `payload`, dan atribut platform-spesifik seperti _Custom Sound Channel_ yang diambil langsung dari berkas lokal yang sudah dikonfigurasikan di platform murni.

---

## 5. Menampilkan Notifikasi dengan Gambar (Big Picture)
**Berkas Utama:** `lib/services/local_notification_service.dart` & `lib/services/http_service.dart`

Secara kemampuan, Android dan iOS dapat menampilkan gambar menarik pada badan notifikasi. Namun, terdapat beberapa metode pendekatan melampirkan gambar:

1. **Local Image:** Mengunduh gambar lewat HTTP dan menyimpannya di file penyimpanan lokal perangkat. Setelah itu, sistem notifikasi membaca alamat *direktori path* file gambar tersebut.
2. **Base64 String:** Merepresentasikan gambar yang tertuang ke format teks kodingan (*base64*). Notifikasi tidak butuh file terpisah, cukup wujud teks ini.
3. **URL Byte:** Notifikasi langsung merender wujud array *byte* secara memori dari balasan internet.

**Peraturan Platform Penting:**
- Metode-metode di atas (Local Image, Base64 String, dan URL Byte) dapat semuanya diimplementasikan mulus jika target pengguna kita hanya pada *platform Android*.
- Namun, integrasi pada **platform iOS HANYA menerima opsi metode pertama (Local Image)**. Objek detail informasi konfigurasi iOS (`DarwinNotificationDetails`) akan selalu membutuhkan alamat letak fisik berkas dengan argumen `String filePath` (kelas `DarwinNotificationAttachment`).
- Oleh karena itu, *best practice* di Flutter bila menargetkan kedua OS adalah cukup menggunakan pendekatan Local Image supaya mendukung integrasinya secara menyeluruh.

---

## 6. Menangani Aksi Navigasi (Klik Notifikasi)
Jika pengguna layar menekan _banner_ notifikasi atau menekannya dari Notification Center, ada dua kemungkinan status aplikasi kita dan dua cara penanganannya:

### Kondisi 1: Aplikasi Sedang Berjalan (Foreground)
**Berkas Utama:** `lib/screens/home_screen.dart`
1. Karena aplikasi sedang terbuka, event pada `initialize` (di Service) akan menangkap tekanan tersebut.
2. `selectNotificationStream.add(payload)` ditambahkan ke Stream.
3. Di dalam `HomeScreen`, `selectNotificationStream.stream.listen` aktif mengawasi aliran data baru sejak halaman `init`.
4. Saat data baru masuk, ia membawa _payload_ tersebut, menyimpannya di `PayloadProvider` agar dapat diakses secara global, kemudian segera memicu `Navigator.pushNamed(context, '/detail')` agar aplikasi melompat ke tampilan Detail.
5. Saat screen ini ditutup, method `close()` dipanggil pada fungsi `dispose` agar stream dimatikan demi menghemat memori alat.

### Kondisi 2: Aplikasi Ditutup di Background (Terminated)
**Berkas Utama:** `lib/main.dart`
1. Variabel StreamController tidak bisa menyimpan sesi selamanya. Karenanya, pada fungsi awal aplikasi `void main()`, kita menyuntikkan `getNotificationAppLaunchDetails()`.
2. Fungsinya untuk memeriksa: "Apakah aplikasi saya baru saja secara ajaib dibuka gara-gara user menekan notifikasi?"
3. Bila nilainya terbaca **`true`** pada `didNotificationLaunchApp`, maka kita mencegat nilai dasar `route` (yang tadinya ke `/` atau Home) lalu kita set menjadi rute ke `/detail` dan merekam payload-nya.
4. Ketika proses `runApp` (di Material App) dijalankan, rute inisial (`initialRoute: route`) yang terbuka langsung seketika otomatis masuk ke halaman "DetailScreen" tanpa melewati Home Screen. Rute aslinya `/` akan otomatis menjadi navigasi cadangan bila tombol "Back (kembali)" ditekan.

---

## 7. Praktik Terbaik (Best Practice) Penempatan `stream.listen`
Saat aplikasi memiliki banyak halaman, **TIDAK DISARANKAN** menempatkan `stream.listen` di setiap halaman. Hal ini karena `selectNotificationStream` bertipe `.broadcast()`, yang berarti semua *listener* akan merespons bersamaan dan memicu navigasi ganda, membuat tumpukan rute layar menjadi kacau.

**Solusinya:** Pastikan hanya ada **SATU** *listener* yang memantau tekanan notifikasi di seluruh aplikasi. Beberapa pendekatan yang bisa diterapkan:
1. **Pendekatan Sederhana:** Letakkan `listen` di *Widget Root* atau *Home Screen* (halaman dasar pertama yang tidak pernah dihancurkan / di-*pop*), seperti yang diterapkan pada proyek latihan ini.
2. **Pendekatan GlobalKey:** Daftarkan `GlobalKey<NavigatorState>` ke dalam `MaterialApp`. Kemudian dengarkan *stream* di Service atau saat inisialisasi awal aplikasi, lalu arahkan navigasi via `navigatorKey.currentState?.pushNamed(...)` tanpa bergantung pada `context` dari UI.
3. **Pendekatan Router Modern:** Jika menggunakan *package* rute khusus seperti `go_router`, objek *router* bisa dideklarasikan secara global dan dipanggil kapan saja. Jadi saat stream mendeteksi *payload*, langsung saja instruksikan perpindahan rute menggunakan *router* tersebut.
