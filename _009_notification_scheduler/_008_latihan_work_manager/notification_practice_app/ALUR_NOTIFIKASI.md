# Alur Notifikasi & Background Task (Workmanager)

Dokumentasi ini dibuat dengan bahasa yang sangat sederhana agar mudah dipahami oleh pemula. Di sini kita akan belajar 2 (dua) hal besar:
1. **Flutter Local Notifications**: Cara memunculkan notifikasi (biasa, bergambar, dan terjadwal).
2. **Workmanager (Background Task)**: Cara menjalankan kode atau tugas secara diam-diam di "layar belakang" (background), meskipun aplikasi sedang ditutup!

---

## 🌟 BAGIAN 1: NOTIFIKASI LOKAL (Local Notifications)

### 1. Persiapan Awal (Wajib OS)
Sebelum Flutter bisa memunculkan notifikasi, sistem operasi HP (Android & iOS) harus disiapkan "jalurnya" terlebih dulu.
- **Android**: Kita wajib menambahkan izin (Permission) di file `AndroidManifest.xml` seperti izin memunculkan notifikasi (`POST_NOTIFICATIONS`) dan izin menyetel alarm akurat (`SCHEDULE_EXACT_ALARM`). Gambar ikon (untuk banner notifikasi) dan nada dering (MP3 asli) juga ditaruh di folder _native_ Android.
- **iOS**: Kita wajib mendaftarkan plugin dan menyiapkan pengaturannya di dalam file `AppDelegate.swift`.

### 2. Menyalakan Mesin Notifikasi (Inisialisasi)
Sebelum disuruh berbunyi, plugin notifikasi harus dihidupkan (distarter) kodenya. Tahap ini biasanya dilakukan saat aplikasi pertama kali dibuka (di `main.dart`). Tahapan ini meliputi:
- **Setup Zona Waktu**: Aplikasi perlu tahu "Jam berapa sekarang di HP pengguna?" agar jadwal alarm tidak meleset.
- **Respon Klik**: Mesin notifikasi mulai "pasang telinga". Kalau nanti ada notifikasi yang diklik pengguna, aplikasi tahu harus memindahkannya ke halaman mana (misal: halaman `DetailScreen`).

### 3. Meminta Izin ke Pengguna (Request Permission)
Di HP zaman sekarang (Android 13+ & iOS), aplikasi **tidak boleh** berbunyi tiba-tiba sebelum disetujui. 
- Kita membuat tombol/fungsi `requestPermissions()` yang akan memunculkan *pop-up* persetujuan "Izinkan Aplikasi Ini Menampilkan Notifikasi?".
- Jika disetujui, barulah fitur notifikasi bisa bekerja.

### 4. Memunculkan Notifikasi Saat Ini Juga (Show Notification)
Ini adalah jenis notifikasi paling simpel.
- **Konsep**: Lempar pancingan isi Judul (`title`) dan Pesan Teks (`body`), plus bawaan data rahasia (`payload`).
- **Hasil**: Detik itu juga, _banner_ notifikasi langsung meluncur turun dari atas layar HP.

### 5. Memunculkan Notifikasi Bergambar (Big Picture)
Notifikasi tidak harus berisi teks basi. Kita bisa melampirkan gambar spanduk promosi, misalnya.
- **Cara kerjanya**: Aplikasi mengunduh _file_ gambar itu dari Internet $\rightarrow$ Menyimpannya ke galeri/memori memori lokal HP $\rightarrow$ Menyuruh notifikasi menjadikan jalur _file_ itu sebagai spanduk tampilannya.

### 6. Notifikasi Terjadwal & Status "Pending" (Sedang Mengantre)
Kita bisa membuat alarm, alias menunda notifikasi agar muncul nanti (contoh: "Munculkan besok jam 10 pagi").
- **Scheduled Notification**: Menggunakan perintah `zonedSchedule()`. Aplikasi mencatat waktu jadwal dengan patokan zona lokasi HP saat ini. Kita bahkan bisa membuatnya berulang tiap hari (Daily).
- **Pending Notification**: Adalah masa tunggu. Alarm sudah di-_set_ untuk jam 10 esok, padahal sekarang masih jam 7. Nah, dari jam 7 hingga jam 10 besok, status notifikasi itu disebut **"Pending"** (Mengantre di daftar agenda HP).
- Fitur ini sangat cocok untuk pengingat salat, alarm bangun pagi, atau kalender jadwal kegiatan. Kita juga bisa membatalkannya (`cancel`) sebelum ia telanjur berbunyi.

---

## 🌟 BAGIAN 2: TUGAS LAYAR BELAKANG (Workmanager)

### 1. Apa itu Workmanager?
Pernah bertanya-tanya: *"Bagaimana WhatsApp tetap bisa mengunduh pesan baru walau aplikasinya sedang kita tutup (destroy)?"*
Jawabannya adalah **Background Task** (Tugas Latar Belakang). Di Flutter, kita menggunakan plugin bernama **Workmanager** untuk melakukan hal sakti ini. Workmanager adalah fitur yang membiarkan fungsi kode kita (*Dart*) dikerjakan secara sembunyi-sembunyi oleh operasi sistem Android/iOS, walaupun aplikasinya sedang mati sekalipun!

### 2. Jenis-Jenis Tugas Workmanager
Ada 2 (dua) jenis cara kita memberi tugas ke sistem:
1. **One-Off Task (Satu-Kali Jalan)**: Tugas yang kita _request_ untuk dikerjakan sekali saia (misal: "Kirim data statistik baterai ke server nanti malam").
2. **Periodic Task (Tugas Berulang)**: Tugas rutinan yang diminta secara terstruktur (misal: "Download data berita terbaru tiap 15 menit sekali selamanya").

### 3. Batasan dan Aturan Ketat Workmanager (Penting!)
Google dan Apple sangat benci aplikasi yang menyedot baterai secara rakus. Oleh karena itu, fitur Workmanager ini "dikandang/dirantai" dengan aturan ketat:
- **Tugas Tidak Langsung Jalan (Delay)**: Sistem HP sering menunda eksekusi (menit hingga berjam-jam) apabila layar HP mati/HP sedang dianggurkan. Ini bertujuan memperpanjang hidup baterai (disebut mode Doze).
- **Periodic Task Minimal 15 Menit**: Di Android, Anda tidak bisa memerintahkan tugas diulang tiap hitungan "detik". Angka paling cepat dan rutin yang diizinkan sistem murni adalah **hanya setiap 15 menit sekali**. 
- **Bisa Dibatasi (Constraints)**: Anda bisa memberi syarat tambahan gratis. Contohnya: "Tugas mengunduh puluhan gambar resolusi tinggi **HANYA BOLEH DIJALANKAN JIKA** HP pengguna ini sedang **Koneksi Internet Lancar** atau sedang **Di-Charge Listrik**". (Lebih aman untuk pengguna kuota miskin).

### 4. Tempat Eksekusi Utama: callbackDispatcher
Untuk menanam semua "kerja sembunyi-sembunyi" tersebut, kita WAJIB meletakkan kodetan aksi di dalam fungsi spesial yang berada di luar jangkauan desain antarmuka kita (UI). Blok fungsi magis ini dinamakan `@pragma('vm:entry-point') void callbackDispatcher()`.
Di blok file itulah, seluruh mesin, hitungan angka, hingga pemunculan Notifikasi layar belakang kita hidupkan otomatis tanpa ada intervensi jarinya sang pengguna!
