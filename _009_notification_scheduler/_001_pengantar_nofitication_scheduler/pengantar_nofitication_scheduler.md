
# Pengantar Notification & Scheduler (Flutter)

## Kenapa fitur ini penting?
Dalam pengembangan aplikasi, pengalaman pengguna (user experience) tidak hanya ditentukan oleh tampilan UI yang bagus. Aplikasi yang “terasa hidup” biasanya juga:
- bisa **mengabari pengguna** saat ada hal penting,
- bisa **menjalankan tugas otomatis** tanpa harus dibuka terus-menerus.

Dua fitur yang sering dipakai untuk itu adalah:
1) **Notification (Notifikasi)**
2) **Scheduler (Penjadwalan Tugas)**

> Ilustrasi: `dos-84e2e3e26cdc821ad2247c532c17388720240925114924.jpeg`

---

## 1) Notification (Notifikasi)

### Apa itu notifikasi?
Notifikasi adalah cara aplikasi **berkomunikasi langsung** dengan pengguna.

Notifikasi muncul di **notification bar** (status bar) sebagai informasi, **tanpa pengguna harus membuka aplikasi**.

### Contoh kegunaan
- pengingat (reminder)
- pemberitahuan penting (misal: pembayaran, jadwal, update)
- informasi terbaru (misal: promo, berita, status pesanan)

### Dampak ke UX
- meningkatkan interaksi pengguna dengan aplikasi
- membuat pengguna lebih “terhubung” dengan aplikasi

---

## 2) Scheduler (Penjadwal Tugas)

### Apa itu scheduler?
Scheduler adalah mekanisme untuk menjalankan tugas otomatis pada:
- waktu tertentu, atau
- secara berkala (misal: tiap jam / tiap hari)

Sering disebut juga **background process**, karena bisa berjalan “di belakang layar”.

### Contoh kegunaan
- sinkronisasi data rutin
- mengingatkan pengguna di jam tertentu
- membersihkan cache berkala
- memperbarui konten secara otomatis

---

## 3) Apa yang akan dipelajari di modul ini?
Di modul ini, kamu akan berlatih:

### A) Menampilkan Notifikasi dengan berbagai variasi
Misalnya notifikasi dengan:
- judul
- deskripsi
- ringtone/suara
- gambar
- dan variasi lainnya

### B) Menjalankan Task Terjadwal (Scheduler)
- menjalankan proses otomatis pada background
- penjadwalan pada waktu tertentu atau berkala

---

## Ringkasan 10 Detik (Biar Nempel)
- **Notifikasi** = aplikasi “ngabarin” pengguna tanpa perlu buka app.
- **Scheduler** = aplikasi “kerja otomatis” di waktu tertentu/berkala.

---
```
