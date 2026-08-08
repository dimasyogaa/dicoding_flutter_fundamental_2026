# Penjelasan Proyek: Y Restaurant App

## Deskripsi Umum
- Proyek ini adalah aplikasi rekomendasi restoran (Y Restaurant App) yang dibangun menggunakan kerangka kerja Flutter.
- Aplikasi dirancang untuk memberikan pengalaman pengguna yang baik dalam mengeksplorasi katalog restoran, sekaligus menerapkan standar pengembangan seperti pengujian otomatis dan praktik kode bersih.

## Fitur Utama
- Daftar Restoran: Menampilkan rekomendasi kumpulan restoran yang tersedia.
- Pencarian Restoran: Memungkinkan pengguna untuk mencari restoran incaran mereka berdasarkan kata kunci tertentu.
- Restoran Favorit: Pengguna dapat menandai dan menyimpan restoran favorit mereka. Data ini disimpan secara luring (offline) sehingga tetap dapat diakses tanpa koneksi internet.
- Pengingat Harian (Daily Reminder): Memberikan notifikasi harian otomatis yang merekomendasikan restoran acak untuk makan siang.
- Penanganan Kesalahan: Memberikan tampilan pesan kesalahan yang informatif dilengkapi dengan tombol coba lagi (retry) apabila koneksi internet atau pengambilan data API gagal.

## Implementasi Teknis yang Ditonjolkan
- Manajemen State Terpusat: Menggunakan paket Provider untuk pengelolaan dan pembaruan antarmuka secara responsif dan rapi tanpa menyatukan logika dengan kode tampilan.
- Penyimpanan Basis Data Lokal: Menggunakan SQLite (sqflite) untuk menyimpan status dan daftar restoran favorit secara persisten di penyimpanan internal perangkat.
- Pekerjaan Latar Belakang (Background Tasks): Menggunakan Workmanager untuk memicu penjadwalan proses latar belakang secara berkala (notifikasi).
- Notifikasi Dinamis: Terintegrasi dengan paket notifikasi lokal untuk menampilkan informasi restoran secara acak yang ditarik langsung dari API meskipun aplikasi sedang tidak dibuka.
- Pengujian Komprehensif (Testing): Telah diuji menggunakan setidaknya 7 skenario pengujian yang mencakup 3 jenis tes berbeda:
  - Unit Testing: Menguji kesesuaian logika manajemen state pada Provider.
  - Widget Testing: Memastikan komponen antarmuka antarmuka (UI) dapat dirender dengan benar.
  - Integration Testing: Menguji seluruh alur kerja aplikasi dari awal hingga akhir (end-to-end).
- Praktik Kode Bersih (Clean Code): Mematuhi struktur dan kerapian kode dengan tidak menyertakan komentar bawaan (boilerplate), indentasi rapi, serta lolos standar analisis (zero analysis warnings).

## Tumpukan Teknologi (Tech Stack)
- Bahasa Pemrograman: Dart
- Kerangka Kerja (Framework): Flutter
- Manajemen State: Provider
- Manajemen Jaringan: http
- Penyimpanan Lokal & Basis Data: sqflite, shared_preferences
- Notifikasi & Penjadwalan: flutter_local_notifications, workmanager, flutter_timezone, timezone
- Manajemen Gambar Caching: cached_network_image
- Kerangka Pengujian (Testing): flutter_test, integration_test, test, mocktail
