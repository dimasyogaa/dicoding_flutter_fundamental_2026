# Dokumentasi Integrasi Firebase pada Flutter

Dokumen ini berisi panduan mengenai apa saja yang dibutuhkan untuk mengintegrasikan Firebase ke dalam project Flutter, serta penjelasan mengenai alur kode (code flow) terkait autentikasi Firebase dalam project aplikasi *chatting* ini.

---

## 1. Kebutuhan Integrasi Firebase dengan Flutter

Untuk dapat mengintegrasikan Firebase ke dalam aplikasi Flutter, Anda memerlukan hal-hal berikut:

1. **Project Firebase di Firebase Console:**
   - Anda perlu membuat project baru di [Firebase Console](https://console.firebase.google.com/).
   - Mengaktifkan layanan yang dibutuhkan (dalam project ini, yaitu **Firebase Authentication** dengan metode Email/Password).

2. **Firebase CLI (Command Line Interface):**
   - Diperlukan untuk login ke akun Google Anda dan mengelola project Firebase dari terminal.
   - Perintah instalasi: `npm install -g firebase-tools`
   - Login: `firebase login`

3. **FlutterFire CLI:**
   - Alat (tool) command-line resmi dari FlutterFire yang sangat memudahkan konfigurasi aplikasi (Android, iOS, Web) agar terhubung ke project Firebase.
   - Perintah instalasi: `dart pub global activate flutterfire_cli`
   - Menghubungkan project Flutter dengan Firebase: Jalankan `flutterfire configure` di root direktori project Anda. Ini akan secara otomatis membuat file `firebase_options.dart`.

4. **Dependencies/Package FlutterFire:**
   Anda harus menambahkan package berikut di file `pubspec.yaml` project Flutter:
   - `firebase_core`: Package inti agar Flutter dapat menginisialisasi dan berkomunikasi dengan Firebase.
   - `firebase_auth`: (Khusus untuk project ini) Package untuk integrasi fitur Firebase Authentication.
   - Menambahkan package bisa dengan perintah: 
     - `flutter pub add firebase_core`
     - `flutter pub add firebase_auth`

5. **Inisialisasi di `main.dart`:**
   Kode di fungsi `main` harus dibuat *asynchronous* (`async`) dan memanggil `Firebase.initializeApp()` dengan menyertakan opsi (options) yang di-generate dari `firebase_options.dart`.
   Selain itu, Anda wajib memanggil `WidgetsFlutterBinding.ensureInitialized()` sebelum memanggil instance Firebase.

---

## 2. Alur Kode dan Project Berkaitan dengan Firebase Authentication

Project ini menggunakan arsitektur pemisahan *service* dan *state management* dengan `Provider` untuk mengelola logika bisnis Firebase Authentication. Berikut adalah alur kerja dan komponen utama:

### A. Konfigurasi dan Inisialisasi (`lib/main.dart`)
- **Fungsi `main()`:** Di sinilah Firebase diinisialisasi pertama kali.
  ```dart
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  ```
- **Dependency Injection (MultiProvider):** Kita membuat dan mendaftarkan kelas-kelas terkait autentikasi ke dalam sistem Provider:
  - Membuat *instance* dari `FirebaseAuth.instance` dan mengirimkannya ke `FirebaseAuthService`.
  - Mengirimkan `FirebaseAuthService` ke dalam `FirebaseAuthProvider` yang bertindak sebagai pengatur *state* antarmuka (UI).

### B. Service Class (`lib/services/firebase_auth_service.dart`)
- Kelas ini bertanggung jawab secara langsung **berkomunikasi dengan SDK Firebase**.
- Menyediakan metode utama:
  - `createUser(email, password)`: Menggunakan metode `createUserWithEmailAndPassword` dari SDK Firebase auth untuk membuat user.
  - `signInUser(email, password)`: Menggunakan metode `signInWithEmailAndPassword` dari SDK Firebase.
  - `signOut()`: Menggunakan metode `signOut()` untuk *logout*.
  - Menangkap `FirebaseAuthException` untuk memberikan pesan error yang spesifik (contoh: email sudah digunakan, password salah).

### C. State Management / Provider (`lib/provider/firebase_auth_provider.dart`)
- Bertugas menjembatani antara UI dan *Service Layer*.
- Menggunakan `ChangeNotifier` untuk memberitahukan UI jika ada perubahan status (misal: dari status 'sedang memuat' ke 'sukses login').
- Menggunakan enumerasi (Enum) `FirebaseAuthStatus` pada `lib/static/firebase_auth_status.dart` untuk melacak status autentikasi seperti `authenticating`, `authenticated`, `error`, dll.
- Di kelas ini, data profile (`Profile` berisi *name*, *email*, *photoUrl*) disimpan dari respons Firebase untuk dapat dipakai oleh UI.

### D. User Interface (Screens)
- **`lib/screens/login_screen.dart`:**
  - Menampilkan isian Email dan Password.
  - Ketika tombol 'Login' ditekan, memanggil `firebaseAuthProvider.signInUser(email, password)`.
  - Menggunakan `Consumer<FirebaseAuthProvider>` untuk memantau status. Jika status adalah `authenticating`, akan menampilkan indikator loading melingkar (CircularProgressIndicator). Jika berhasil login (`authenticated`), aplikasi akan memandu user ke `ChatScreen`.
- **`lib/screens/register_screen.dart`:**
  - Sama dengan Login, namun memanggil metode `createAccount()`.
  - Jika akun berhasil dibuat (`accountCreated`), maka user akan dikembalikan ke layar login (`Navigator.pop()`).
- **`lib/screens/chat_screen.dart`:**
  - Layar utama setelah pengguna berhasil login.
  - Di *AppBar* terdapat fitur 'Logout' yang memanggil metode `firebaseAuthProvider.signOutUser()`. Jika berhasil, status autentikasi dibersihkan dan user dialihkan kembali ke `LoginScreen`.

### Ringkasan Alur Interaksi
1. **User input data di Layar (Login/Register) -> 2. Klik Tombol -> 3. Tombol memanggil `Provider` -> 4. `Provider` merubah status ke 'Loading' dan memanggil `Service` -> 5. `Service` memanggil fungsi SDK Firebase -> 6. Firebase mengembalikan respon (Sukses/Error) -> 7. `Service` mengoper ke `Provider` -> 8. `Provider` merubah status (sukses/error) dan notify UI -> 9. Layar (UI) memberikan feedback atau memindahkan *screen* sesuai dengan status terbaru.**
