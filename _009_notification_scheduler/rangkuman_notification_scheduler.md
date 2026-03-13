
# Rangkuman Notification & Scheduler

## Gambaran Umum

Pada materi **Notification & Scheduler**, kita mempelajari dua hal besar:

1. **Notification** → cara aplikasi memberi tahu pengguna tentang sesuatu
2. **Scheduler / Background Process** → cara aplikasi menjalankan tugas otomatis, termasuk di latar belakang

Materi ini penting karena banyak aplikasi modern memakai dua fitur ini, misalnya:

- aplikasi chat
- email
- pengingat
- musik
- navigasi
- backup data

---

# 1. Apa Itu Notifikasi?

**Notifikasi** adalah pesan dari aplikasi yang ditampilkan kepada pengguna untuk memberi tahu bahwa ada informasi atau kejadian tertentu.

## Contoh
- ada pesan baru
- ada email masuk
- ada pengingat jadwal
- ada update dari aplikasi

### Inti gampangnya
Notifikasi membantu aplikasi **berkomunikasi dengan pengguna**, bahkan saat aplikasi tidak sedang dibuka.

---

# 2. Komponen Utama Notifikasi

Umumnya, notifikasi memiliki 3 bagian utama.

## 1. Header Area (Judul)
Bagian ini menampilkan ringkasan singkat dari notifikasi.

Biasanya:
- teks lebih besar
- teks lebih tebal
- dibuat agar cepat menarik perhatian

### Contoh
`Pesan Baru`

---

## 2. Content Area (Isi)
Bagian ini berisi informasi utama dari notifikasi.

Ciri-cirinya:
- singkat
- jelas
- langsung ke inti

### Contoh
`Andi mengirimkan pesan kepada Anda`

---

## 3. Action Area (Tombol Aksi)
Bagian ini berisi tombol atau aksi yang bisa langsung ditekan pengguna.

### Contoh
- **Balas**
- **Lihat**
- **Buka**
- **Arsipkan**

---

# 3. Jenis-Jenis Notifikasi

Ada beberapa jenis notifikasi yang bisa dibuat dalam aplikasi.

## 1. Simple Notification
Notifikasi sederhana yang biasanya hanya berisi:

- judul
- isi pesan
- atau keduanya

### Cocok untuk:
- pengingat singkat
- pesan info sederhana
- notifikasi status

---

## 2. Big Picture Notification
Notifikasi yang menampilkan gambar besar.

Biasanya juga disertai:
- gambar kecil
- judul
- isi

### Cocok untuk:
- promo
- berita
- informasi visual
- artikel bergambar

---

## 3. Big Text Notification
Notifikasi yang menampilkan isi teks lebih panjang dari notifikasi biasa.

### Cocok untuk:
- pesan panjang
- penjelasan detail
- ringkasan informasi yang lebih lengkap

---

## 4. Media Notification
Notifikasi yang menampilkan kontrol media.

### Biasanya ada tombol:
- play
- pause
- next
- previous

### Cocok untuk:
- aplikasi musik
- podcast
- video player

---

## 5. Messaging Group Notification
Notifikasi yang tampil seperti percakapan chat.

### Cocok untuk:
- aplikasi chat
- grup diskusi
- percakapan banyak pesan

---

# 4. Package Flutter untuk Notifikasi

Di Flutter, tidak ada widget bawaan khusus untuk membuat notifikasi lokal secara lengkap.

Karena itu, biasanya kita memakai package pihak ketiga, yaitu:

## `flutter_local_notifications`

Package ini dibuat oleh komunitas Flutter dan sangat sering dipakai untuk membuat fitur notifikasi lokal.

### Keuntungannya
Developer tidak perlu membuat sistem notifikasi dari nol.

Cukup memakai fungsi-fungsi yang sudah disediakan package tersebut.

---

# 5. Teknologi Native di Balik Flutter Local Notifications

Package `flutter_local_notifications` bekerja dengan memanfaatkan teknologi native di tiap platform.

| Platform | Teknologi |
|---|---|
| Android | NotificationCompat APIs |
| iOS | UserNotification APIs |
| macOS | NSUserNotification APIs |
| Linux | Desktop Notifications Specification |

---

# 6. Istilah Penting dalam Notifikasi Android

Saat membuat notifikasi di Android, ada beberapa istilah penting yang harus dipahami.

## 1. Notification ID
Angka unik untuk membedakan satu notifikasi dengan notifikasi lain.

### Fungsi
- mengidentifikasi notifikasi
- memperbarui notifikasi tertentu
- menghapus notifikasi tertentu

---

## 2. Notification Channel
Sistem di Android untuk mengelompokkan notifikasi berdasarkan kategori.

### Contoh channel
- pesan
- promo
- pengingat
- update sistem

### Manfaat
Pengguna bisa mengatur perilaku notifikasi berdasarkan kategori tersebut.

---

## 3. Channel ID
String unik untuk mengidentifikasi sebuah channel.

### Gampangnya
Kalau channel itu “wadah”, maka `channelId` adalah identitas unik dari wadah tersebut.

---

## 4. Channel Name
Nama channel yang terlihat oleh pengguna.

### Contoh
`Pesan`
`Promo`
`Reminder`

---

## 5. Channel Description
Deskripsi singkat yang menjelaskan fungsi channel.

### Contoh
`Channel untuk notifikasi pesan masuk`

---

# 7. Navigasi Saat Notifikasi Ditekan

Aplikasi bisa diarahkan ke halaman tertentu saat pengguna menekan notifikasi.

Ini bisa terjadi dalam dua kondisi:

- aplikasi sedang **foreground**
- aplikasi dibuka dari kondisi **background / tertutup**

---

## A. Saat aplikasi sedang foreground

Ketika notifikasi dipilih saat aplikasi sedang aktif, kita bisa menangani aksinya menggunakan `StreamController`.

Contoh:

```dart
void _configureSelectNotificationSubject() {
  selectNotificationStream.stream.listen((String? payload) {
    context.read<PayloadProvider>().payload = payload;
    Navigator.pushNamed(context, MyRoute.detail.name, arguments: payload);
  });
}
````

### Penjelasan sederhana

Saat notifikasi ditekan:

1. payload dibaca
2. payload disimpan
3. aplikasi diarahkan ke halaman detail

---

## B. Saat aplikasi dibuka dari background / tertutup

Kita bisa memakai method:

```dart
getNotificationAppLaunchDetails()
```

Contoh:

```dart id="x6g1k3"
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final notificationAppLaunchDetails =
      await flutterLocalNotificationsPlugin.getNotificationAppLaunchDetails();

  String route = MyRoute.home.name;
  String? payload;

  if (notificationAppLaunchDetails?.didNotificationLaunchApp ?? false) {
    final notificationResponse =
        notificationAppLaunchDetails!.notificationResponse;
    route = MyRoute.detail.name;
    payload = notificationResponse?.payload;
  }
}
```

### Penjelasan sederhana

Kode ini memeriksa:

* apakah aplikasi dibuka karena notifikasi
* jika ya, aplikasi langsung diarahkan ke halaman tertentu

---

# 8. Notifikasi Terjadwal dengan `zonedSchedule`

Method `zonedSchedule` dipakai untuk menjadwalkan notifikasi berdasarkan zona waktu pengguna.

## Kenapa penting?

Karena waktu pengguna bisa berbeda-beda tergantung lokasi atau timezone.

Dengan `zonedSchedule`, notifikasi tetap muncul pada waktu yang benar sesuai zona waktu pengguna.

---

## Kelebihan `zonedSchedule`

* bisa menjadwalkan notifikasi di waktu tertentu
* bisa menyesuaikan dengan timezone
* bisa dipakai untuk notifikasi berulang
* cocok untuk pengingat harian atau mingguan

### Contoh penggunaan

* pengingat minum obat tiap jam 8 pagi
* pengingat belajar tiap malam
* pengingat meeting mingguan

---

# 9. Apa Itu Background Process?

**Background process** adalah proses yang berjalan di belakang layar tanpa perlu interaksi langsung dari pengguna.

### Artinya

Aplikasi bisa tetap melakukan pekerjaan tertentu meskipun:

* tidak sedang digunakan secara aktif
* sedang berada di background
* atau dalam kondisi tertentu tidak terbuka di layar

---

# 10. Manfaat Background Process

Ada beberapa manfaat utama dari background process.

## 1. Efisiensi penggunaan aplikasi

Aplikasi bisa tetap bekerja tanpa menunggu pengguna menekan tombol atau membuka layar tertentu.

---

## 2. Meningkatkan pengalaman pengguna

Pengguna merasa aplikasi lebih praktis karena beberapa proses berjalan otomatis.

### Contoh

* sinkronisasi data otomatis
* update konten otomatis
* pengunduhan berjalan sendiri

---

## 3. Memperluas fungsionalitas aplikasi

Background process membuat aplikasi bisa mengerjakan tugas yang butuh waktu lama tanpa mengganggu pengguna.

### Contoh

* backup data
* upload file
* pelacakan lokasi
* sinkronisasi berkala

---

# 11. Contoh Background Process pada Aplikasi Mobile

## Aplikasi musik

Tetap memutar musik walaupun pengguna membuka aplikasi lain.

## Aplikasi navigasi

Tetap melacak lokasi dan memberi petunjuk arah walaupun aplikasi tidak sedang terbuka.

## Aplikasi olahraga

Tetap mencatat:

* langkah kaki
* jarak tempuh
* kalori terbakar

## Aplikasi backup

Tetap membuat cadangan data otomatis tanpa mengganggu aktivitas pengguna.

---

# 12. Teknologi Background Process di Mobile

Setiap platform punya teknologi sendiri untuk background process.

| Platform | Teknologi                               |
| -------- | --------------------------------------- |
| Android  | AlarmManager, WorkManager               |
| iOS      | Background Fetch, Background Processing |

---

# 13. Package Flutter untuk Background Process

Dalam Flutter, package yang sering dipakai untuk background process di mobile adalah:

## `workmanager`

Package ini membantu Flutter menjalankan tugas background pada:

* Android
* iOS

---

## Workmanager adalah wrapper dari:

* **WorkManager** di Android
* **Background Fetch** di iOS

### Gampangnya

`workmanager` adalah jembatan Flutter agar bisa memakai sistem background process native.

---

# 14. Trigger pada Workmanager

Agar task background berjalan, Workmanager butuh **trigger**.

Trigger ini bisa berasal dari:

* aksi pengguna
* penjadwalan otomatis

Ada dua bentuk task utama pada Workmanager.

---

## 1. One Off Task

Task yang dijalankan **sekali saja**.

### Cocok untuk:

* satu kali sinkronisasi
* satu kali ambil data
* satu kali proses tertentu

### Cara mudah ingat

**One Off = sekali jalan**

---

## 2. Periodic Task

Task yang dijalankan **berulang secara berkala**.

### Cocok untuk:

* update data berkala
* pengambilan konten rutin
* backup otomatis

### Cara mudah ingat

**Periodic = berulang terus sesuai jadwal**

---

# 15. Hubungan Notification dan Scheduler

Materi Notification & Scheduler saling berhubungan.

## Notification

Dipakai untuk **memberi tahu pengguna**.

## Scheduler / Background Process

Dipakai untuk **menjalankan tugas otomatis**, termasuk yang bisa memicu notifikasi.

### Contoh gabungan keduanya

* aplikasi menjadwalkan task di background
* task berjalan pada waktu tertentu
* lalu aplikasi menampilkan notifikasi ke pengguna

---

# 16. Inti Hafalan untuk Pemula

## Tentang Notifikasi

* notifikasi = pesan dari aplikasi untuk pengguna
* bagian notifikasi = judul, isi, aksi
* Flutter biasa memakai `flutter_local_notifications`

## Tentang Scheduler / Background Process

* background process = tugas yang berjalan di belakang layar
* Flutter biasa memakai `workmanager`
* one off task = sekali jalan
* periodic task = berulang

## Tentang penjadwalan

* `zonedSchedule` = menjadwalkan notifikasi berdasarkan timezone

---

# 17. Ringkasan Super Singkat

Kalau diringkas sangat singkat:

* **Notification** dipakai untuk memberi tahu pengguna
* **flutter_local_notifications** dipakai untuk membuat notifikasi di Flutter
* **zonedSchedule** dipakai untuk menjadwalkan notifikasi
* **background process** dipakai untuk menjalankan tugas otomatis di belakang layar
* **workmanager** dipakai untuk menjalankan background task di Flutter mobile
* **one off task** berjalan sekali
* **periodic task** berjalan berulang

---

# 18. Kesimpulan

Materi **Notification & Scheduler** mengajarkan dua kemampuan penting dalam pengembangan aplikasi Flutter.

Pertama, aplikasi bisa **berkomunikasi dengan pengguna** melalui notifikasi.
Kedua, aplikasi bisa **bekerja secara otomatis** melalui scheduler dan background process.

Kombinasi keduanya membuat aplikasi menjadi:

* lebih berguna
* lebih pintar
* lebih responsif
* dan lebih nyaman digunakan

Materi ini adalah fondasi penting untuk membuat fitur seperti:

* reminder
* alarm
* update otomatis
* notifikasi terjadwal
* sinkronisasi data background
* pelacakan aktivitas

