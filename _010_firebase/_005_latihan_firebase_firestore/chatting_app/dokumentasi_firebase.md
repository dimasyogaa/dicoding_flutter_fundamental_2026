# Dokumentasi Integrasi Firebase pada Flutter

Dokumen ini berisi panduan mengenai apa saja yang dibutuhkan untuk mengintegrasikan Firebase ke dalam project Flutter, serta penjelasan mengenai alur kode (code flow) terkait autentikasi Firebase dan **Firebase Firestore** dalam project aplikasi *chatting* ini.

---

## 1. Kebutuhan Integrasi Firebase dengan Flutter

Untuk dapat mengintegrasikan Firebase ke dalam aplikasi Flutter, Anda memerlukan hal-hal berikut:

1. **Project Firebase di Firebase Console:**
   - Anda perlu membuat project baru di [Firebase Console](https://console.firebase.google.com/).
   - Mengaktifkan layanan yang dibutuhkan (dalam project ini, yaitu **Firebase Authentication** dengan metode Email/Password dan **Cloud Firestore**).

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
   - `firebase_auth`: Package untuk integrasi fitur Firebase Authentication.
   - `cloud_firestore`: Package untuk integrasi fitur Cloud Firestore (database real-time).
   - Menambahkan package bisa dengan perintah: 
     - `flutter pub add firebase_core`
     - `flutter pub add firebase_auth`
     - `flutter pub add cloud_firestore`

   > **Catatan penting:** Nama package yang benar adalah `cloud_firestore`, **bukan** `firebase_firestore`. Package `firebase_firestore` adalah package lama yang sudah tidak didukung (deprecated) dan tidak mendukung null safety.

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

### Ringkasan Alur Interaksi Auth
1. **User input data di Layar (Login/Register) -> 2. Klik Tombol -> 3. Tombol memanggil `Provider` -> 4. `Provider` merubah status ke 'Loading' dan memanggil `Service` -> 5. `Service` memanggil fungsi SDK Firebase -> 6. Firebase mengembalikan respon (Sukses/Error) -> 7. `Service` mengoper ke `Provider` -> 8. `Provider` merubah status (sukses/error) dan notify UI -> 9. Layar (UI) memberikan feedback atau memindahkan *screen* sesuai dengan status terbaru.**

---

## 3. Alur Kode dan Project Berkaitan dengan Firebase Firestore

Pada tahap ini, kita menambahkan fitur **Cloud Firestore** untuk menyimpan dan menampilkan pesan chat secara **real-time**. Tidak seperti Firebase Auth yang menggunakan `ChangeNotifierProvider`, Firestore menggunakan `Provider` biasa di level service dan `StreamProvider` di level UI.

### A. Mengapa Tidak Menggunakan ChangeNotifierProvider untuk Firestore?

Firestore sudah menyediakan **Stream** bawaan melalui method `.snapshots()`. Artinya, data akan otomatis mengalir ke aplikasi setiap kali ada perubahan di database tanpa perlu mengelola state secara manual. Oleh karena itu:
- `FirebaseFirestoreService` **bukan** `ChangeNotifier` — ia hanya meneruskan operasi ke Firestore.
- Di UI (`ChatScreen`), kita menggunakan `StreamProvider` yang langsung mendengarkan stream dari Firestore.

### B. Model Data Chat (`lib/model/chat.dart`)

Kelas `Chat` merepresentasikan satu pesan dengan tiga field:
- `text` — Isi pesan.
- `emailSender` — Email pengirim (field `sender` di Firestore).
- `dateCreated` — Waktu pembuatan (field `dateCreated` di Firestore, bertipe `Timestamp`).

Factory constructor `Chat.fromJson()` mengonversi data JSON dari Firestore ke objek Dart. Method `.toDate()` dipanggil pada `Timestamp` Firestore untuk mengonversinya ke `DateTime` Dart.

### C. Service Layer (`lib/services/firebase_firestore_service.dart`)

Kelas `FirebaseFirestoreService` menyediakan dua operasi utama:

| Method | Fungsi | Return Type |
|---|---|---|
| `sendMessage()` | Menambahkan dokumen baru ke collection `messages` di Firestore | `Future<void>` |
| `getMessage()` | Mengambil semua pesan secara real-time, diurutkan berdasarkan `dateCreated` (terbaru dahulu) | `Stream<List<Chat>>` |

**Alur `sendMessage()`:**
```
TextField → _sendMessage() → service.sendMessage() → Firestore .collection('messages').add({...})
```

**Alur `getMessage()`:**
```
Firestore .collection('messages').snapshots() → .map() → List<Chat> → StreamProvider → UI
```

### D. Pendaftaran di MultiProvider (`lib/main.dart`)

```dart
// Mendaftarkan service Firestore menggunakan Provider biasa (bukan ChangeNotifierProvider)
Provider(
  create: (context) => FirebaseFirestoreService(firebaseFirestore),
),
```

Menggunakan `Provider` biasa (bukan `ChangeNotifierProvider`) karena `FirebaseFirestoreService` tidak mengelola state internal — ia hanya meneruskan panggilan ke Firestore SDK.

### E. Menampilkan Data Real-Time di UI (`lib/screens/chat_screen.dart`)

Di `ChatScreen`, kita menggunakan `StreamProvider<List<Chat>>` untuk mendengarkan stream dari Firestore:

```dart
StreamProvider<List<Chat>>(
  create: (context) => context.read<FirebaseFirestoreService>().getMessage(),
  initialData: const <Chat>[],        // Data awal sebelum stream memancarkan data
  catchError: (context, error) => [],  // Fallback jika terjadi error
  builder: (context, child) {
    final chats = Provider.of<List<Chat>>(context);
    // Render ListView.builder atau "Empty List"
  },
)
```

**Poin penting:**
- `initialData`: Diperlukan agar UI tidak crash sebelum data pertama datang.
- `catchError`: Menangani error koneksi dengan mengembalikan list kosong.
- `ListView.builder(reverse: true)`: Pesan terbaru muncul di bawah (pola umum aplikasi chat).
- `isMyChat`: Membandingkan email pengirim dengan email profil yang login untuk menentukan posisi bubble (kiri/kanan).

### F. Mengirim Pesan (`_sendMessage()`)

```dart
void _sendMessage() async {
  final service = context.read<FirebaseFirestoreService>();
  final email = profile!.email!;
  final content = _contentController.text;

  if (content.isNotEmpty) {
    await service.sendMessage(text: content, emailSender: email);
    _contentController.clear();
  }
}
```

Fungsi ini mengakses `FirebaseFirestoreService` langsung dari Provider (tanpa melalui ChangeNotifier) karena tidak perlu mengelola state loading/error untuk pengiriman pesan.

### G. Widget MessageBubble (`lib/widgets/message_bubble_widget.dart`)

Widget kustom untuk menampilkan gelembung pesan chat dengan tampilan yang berbeda berdasarkan `isMyChat`:

| Properti | Pesan Sendiri (`isMyChat = true`) | Pesan Orang Lain (`isMyChat = false`) |
|---|---|---|
| **Posisi** | Rata kanan | Rata kiri |
| **Warna bubble** | Biru muda (`Colors.lightBlue`) | Putih (`Colors.white`) |
| **Warna teks** | Putih | Abu-abu |
| **Border radius** | Kanan bawah tanpa radius (ekor) | Kiri bawah tanpa radius (ekor) |

### H. Struktur Data di Firestore

Data disimpan di **collection `messages`** dengan struktur dokumen:

```
messages (collection)
  └── {auto-id} (document)
        ├── text: String         → Isi pesan
        ├── sender: String       → Email pengirim
        └── dateCreated: Timestamp → Waktu pembuatan
```

### I. Security Rules Firestore

Pada latihan ini, kita menggunakan rule **"Auth required"** agar hanya pengguna yang sudah login yang dapat membaca dan menulis data:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

### Ringkasan Alur Interaksi Firestore

**Mengirim pesan:**
```
User ketik pesan → Tekan tombol Send → _sendMessage() → FirebaseFirestoreService.sendMessage()
→ Firestore .collection('messages').add({...}) → Dokumen baru tersimpan di Firestore
```

**Menerima pesan (real-time):**
```
Firestore collection('messages') berubah → .snapshots() memancarkan data baru
→ Stream<List<Chat>> → StreamProvider memperbarui data
→ ListView.builder otomatis re-render → MessageBubble menampilkan pesan terbaru
```

