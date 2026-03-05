
# Anatomi Project Flutter (Versi Pemula)

Flutter adalah framework open-source dari Google untuk membuat aplikasi **multi-platform** (Android, iOS, Web, Desktop) dengan **satu basis kode**.  
Tapi, “kok bisa satu kode jalan di banyak platform?”  
Jawabannya ada di **arsitektur Flutter** dan **struktur folder project Flutter**.

---

## Layer Arsitektur Flutter

Flutter punya beberapa “lapisan” (layer).  
Ada yang **tidak terikat platform** (platform-agnostic) dan ada yang **terikat platform tertentu** (platform-specific).

Bayangkan seperti ini:

- Kamu menulis kode (Dart + widget) → itu bagian atas.
- Flutter mengubahnya jadi tampilan di layar → itu bagian tengah.
- Platform (Android/iOS/Web) mengeksekusi dan memberi akses fitur perangkat → itu bagian bawah.

Berikut layer-layernya:

### 1) Dart App (Kode yang Kamu Tulis)
Ini bagian tempat kamu sebagai developer bekerja.

Yang kamu lakukan di sini:
- bikin UI pakai **widget**
- bikin logika bisnis (misal: validasi form, proses data, dll)
- menggunakan API yang sudah disediakan Flutter

> Kamu tidak langsung akses detail platform, kamu aksesnya lewat API Flutter dulu.

---

### 2) Framework (Alat-alat “siap pakai” dari Flutter)
Flutter menyediakan banyak fitur level tinggi (higher-level API) agar kamu mudah bikin aplikasi.

Contohnya:
- **Widget** untuk UI
- Gesture detection (tap, swipe)
- Input (TextField, Button)
- Navigasi (pindah halaman), theming, dsb.

Semua UI yang kamu susun akan menjadi **Widget Tree** (pohon widget).

> Prinsip terkenal: **“Everything is widget”**  
Hampir semua komponen Flutter adalah widget, sehingga mudah disusun dan diatur.

---

### 3) Engine (Mesin yang Menggambar ke Layar)
Kalau Framework itu “alat desainnya”, Engine itu “mesin cetaknya”.

Tugas Engine:
- mengubah widget jadi tampilan nyata di layar (rendering)
- mengatur teks, layout, animasi
- menjalankan bagian Dart tertentu lewat `dart:ui`

Selain itu, Engine juga jadi penghubung antara Framework dan Embedder.

---

### 4) Embedder (Penghubung ke Platform dan Fitur HP)
Flutter framework **tidak otomatis punya akses langsung** ke fitur device seperti:
- kamera
- GPS/lokasi
- sensor perangkat

Di sinilah Embedder berperan:  
Embedder membantu Flutter “ngobrol” dengan sistem platform (Android/iOS/Web/Desktop) supaya bisa akses fitur-fitur tersebut.

> Intinya: Embedder = jembatan Flutter ↔ fitur platform.

---

### 5) Runner (Paket yang Siap Dijalankan di Platform)
Runner adalah lapisan yang menggabungkan semua kebutuhan aplikasi, seperti:
- kode Dart
- aset (gambar, font)
- dependensi (library dari `pubspec.yaml`)
- konfigurasi platform

Runner memastikan aplikasi bisa dijalankan di:
- Android / iOS / Web / Desktop

---

## Struktur Project Flutter

Saat kamu membuat project baru dengan:

```bash
flutter create counter_app
````

Flutter akan membuat folder project lengkap (termasuk untuk banyak platform).
Ini terjadi karena Flutter perlu menggabungkan:

* bagian Flutter (Dart + aset + package)
* bagian platform (android/ios/web/dll)

### Folder dan File yang Umum di Project Flutter

---

## 1) Folder Platform (android/ios/web/dll)

Flutter mendukung beberapa platform, jadi starter project biasanya punya folder:

* `android/`
* `ios/`
* `web/`
* `linux/`
* `macos/`
* `windows/`

Isi folder ini adalah konfigurasi khusus platform.

Contoh:

* `android/` berisi `AndroidManifest.xml`, `build.gradle`, `MainActivity.kt`, dll.
* `ios/` berisi `Info.plist`, `Podfile`, `AppDelegate.swift`, dll.

Kapan kamu mengedit folder ini?

* kalau butuh konfigurasi khusus platform
* kalau tambah SDK tertentu yang butuh setting native
* kalau pakai **Platform Channels** untuk akses fitur native lebih dalam

---

## 2) Folder `lib/` (Paling Penting!)

Ini folder utama tempat kamu menulis kode Dart.

Umumnya di dalamnya ada:

* `main.dart` → **entry point** (pintu masuk aplikasi)

Di `main.dart` ada fungsi `main()` yang pertama kali dijalankan.

Di folder `lib/` kamu biasanya membuat:

* halaman (screens/pages)
* widget custom
* state management
* model dan service (API, database, dll)

> Kalau kamu belajar Flutter, 80–90% waktumu biasanya di folder `lib/`.

---

## 3) Folder `test/`

Folder untuk menaruh file pengujian (testing).

Jenis test yang umum:

* **unit test** → menguji fungsi/logika
* **widget test** → menguji UI widget
* **integration test** → menguji alur aplikasi secara keseluruhan

Tujuan folder ini:

* memastikan kode stabil
* mengurangi bug saat aplikasi makin besar

---

## 4) Folder `build/`

Folder ini biasanya **tidak ada** saat project baru dibuat.

Folder `build/` muncul ketika:

* kamu menjalankan aplikasi
* kamu membangun APK/IPA/Web build

Isi folder ini:

* file hasil generate untuk menjalankan aplikasi di tiap platform

Folder ini sifatnya sementara:

* bisa dihapus kapan saja dengan `flutter clean`

> Jadi jangan panik kalau folder `build/` muncul atau hilang.

---

## 5) `pubspec.yaml` dan `pubspec.lock`

### `pubspec.yaml`

File super penting untuk mengatur:

* dependencies (package/library)
* assets (gambar, dll)
* font
* metadata aplikasi (nama, versi, deskripsi, sdk)

Contoh bagian penting:

* `dependencies:` untuk package yang dipakai
* `flutter:` → `assets:` untuk daftar gambar yang mau dipakai

### `pubspec.lock`

File hasil generate ketika kamu menjalankan:

* `flutter pub get`
* `flutter pub upgrade`
* dll

Fungsi `pubspec.lock`:

* “mengunci” versi package yang benar-benar terpakai
* supaya hasil install package konsisten di semua perangkat/anggota tim

---

## 6) `analysis_options.yaml`

File aturan penulisan kode Dart (linter rules).

Tujuannya:

* menjaga kode rapi dan konsisten
* mencegah kebiasaan buruk dalam penulisan kode
* membantu IDE memberi peringatan/penyaran (warning)

---

## 7) File/Folder Lainnya (Bonus Kenal)

Beberapa yang sering muncul:

* `.dart_tool/` → file pendukung tools Dart (misal localization)
* `.idea/` dan `.iml` → metadata dari Android Studio/IntelliJ
* `.gitignore` → daftar file yang diabaikan Git
* `README.md` → deskripsi project
* `.metadata` → data internal dari Flutter (untuk cek kapabilitas, upgrade, dll)

---

## Kesimpulan Singkat

Flutter bisa multi-platform karena punya arsitektur berlapis:

* kamu menulis UI + logika di Dart App & Framework
* Engine mengubahnya jadi tampilan di layar
* Embedder menghubungkan ke fitur platform
* Runner menggabungkan semuanya agar bisa dijalankan di Android/iOS/Web/Desktop

Lalu, struktur folder project (`android/`, `ios/`, `lib/`, `test/`, dll) dibuat otomatis karena Flutter perlu menyiapkan semua kebutuhan lintas platform.

---


