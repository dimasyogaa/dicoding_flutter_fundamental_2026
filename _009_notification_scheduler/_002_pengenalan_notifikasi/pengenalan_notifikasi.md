
# Pengenalan Notifikasi (Flutter)

> Gambar pembuka: `dos-0ef96ab2f75b9774c351e350b524dfa420241104163023.png`

## Kenapa notifikasi penting?
Di era digital yang cepat, notifikasi adalah salah satu cara utama perangkat mobile **berinteraksi dengan pengguna**.

Notifikasi memungkinkan aplikasi mengirim:
- imbauan / pengingat
- peringatan
- pembaruan terbaru
- info penting lainnya

Keunggulannya:
- pesan singkat muncul langsung di **notification bar**
- pengguna tetap “terhubung” tanpa harus membuka aplikasi

---

## 1) Komponen Umum Notifikasi
Umumnya notifikasi punya 3 komponen:

### A) Header Area (Judul)
- ringkasan singkat isi notifikasi
- biasanya lebih besar/tebal untuk menarik perhatian
- memberi konteks cepat

### B) Content Area (Isi)
- detail utama notifikasi
- idealnya singkat, padat, jelas

### C) Action Area (Tombol Aksi)
- tombol untuk tindakan cepat langsung dari notifikasi
- contoh: **Remind me later** (tunda pengingat)

Contoh notifikasi dengan judul + isi + tombol aksi:
> `dos-64bbacee952262540eac4d4016a29b8020240925153834.jpeg`

---

## 2) Jenis-Jenis Notifikasi (yang sering ditemui)
Notifikasi tidak selalu tampil sama. Beberapa jenis umum:

### 1) Simple Notification
Menampilkan:
- judul
- deskripsi (message body)
- atau keduanya

> `dos-208bce5896ab25b442309a97d1e6476a20240925153833.jpeg`

### 2) Big Picture Notification
Menampilkan:
- gambar besar
- plus gambar kecil (thumbnail) di notifikasi

> `dos-fea98b2c48113d2ac0ea935f23638aca20240925153834.jpeg`

### 3) Big Text Notification
Menampilkan deskripsi panjang (lebih dari 2 baris)

> `dos-c2f5334727561b45fc7b19d63bf8d92120240925153833.jpeg`

### 4) Media Notification
Menampilkan kontrol media:
- play/pause
- next/prev
- dll

> `dos-e66e12b6818a9c9aa6f459375f00373a20240925153833.jpeg`

### 5) Messaging Group Notification
Tampil seperti chat (group/messaging style)

> `dos-831ecc2c8a8c384dbe5caa7fedd7c12d20240925154809.png`

> Catatan: masih banyak variasi notifikasi lain (sesuai kebutuhan aplikasi).

---

## 3) Notifikasi di Android vs iOS vs Flutter

### Android
Di Android, notifikasi bisa dibuat tanpa library pihak ketiga, menggunakan komponen bawaan seperti:
- `Notification`
- `NotificationCompat.Builder`
- `NotificationManager`

### iOS
Di iOS, notifikasi juga bisa dibuat dengan komponen bawaan:
- framework `UserNotifications`

### Flutter
Flutter tidak menyediakan komponen notifikasi bawaan seperti Android/iOS.
Solusinya: pakai package pihak ketiga.

Package yang digunakan:
- **`flutter_local_notifications`**

Kelebihannya:
- bisa dipakai lintas platform:
  - Android
  - iOS
  - macOS
  - Linux

---

## 4) Apa yang akan dipelajari di modul ini?
Di modul ini kamu akan belajar:
- membuat & menampilkan notifikasi sederhana di Android dan iOS memakai `flutter_local_notifications`
- mengirim notifikasi, lalu saat user mengetuk notifikasi:
  - aplikasi bisa diarahkan ke halaman tertentu (deep navigation)

Materi detail package tersebut akan dibahas di pembahasan berikutnya.
```
