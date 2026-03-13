
# Background Process di Flutter

## Apa Itu Background Process?

**Background process** adalah proses yang tetap berjalan di belakang layar, meskipun:

- aplikasi sedang terbuka,
- aplikasi sedang tidak aktif,
- atau pada kasus tertentu aplikasi sedang tertutup.

Dengan kata lain, aplikasi bisa tetap menjalankan tugas tertentu **tanpa harus terus-menerus dibuka dan digunakan oleh pengguna**.

### Contoh sederhana
Bayangkan Anda punya aplikasi yang:

- menghitung mundur waktu (**countdown**),
- memperbarui data secara otomatis,
- melacak lokasi,
- mengunduh file,
- atau memutar musik.

Semua itu bisa memanfaatkan **background process**.

---

## Inti Gampangnya

Background process memungkinkan aplikasi:

- bekerja **otomatis** di belakang layar,
- tidak selalu menunggu interaksi pengguna,
- dan tetap menjalankan tugas saat dibutuhkan.

Biasanya proses ini dijalankan ketika ada **trigger**, misalnya:

- waktu tertentu sudah tiba,
- ada perubahan data,
- atau pengguna melakukan aksi tertentu.

---

# Manfaat Background Process

## 1. Membuat aplikasi lebih efisien
Aplikasi bisa menjalankan tugas penting tanpa harus menunggu pengguna menekan tombol atau membuka layar tertentu.

Contohnya:
- sinkronisasi data otomatis,
- pengecekan pembaruan,
- pengiriman data tertentu ke server.

## 2. Meningkatkan pengalaman pengguna
Pengguna merasa aplikasi lebih “cerdas” karena beberapa pekerjaan dilakukan otomatis.

Contohnya:
- konten diperbarui otomatis,
- file selesai diunduh tanpa harus menunggu di layar aplikasi,
- data tersinkron dengan sendirinya.

## 3. Memperluas kemampuan aplikasi
Beberapa tugas memang butuh waktu lama. Dengan background process, tugas itu bisa tetap berjalan tanpa mengganggu aktivitas utama pengguna.

Contohnya:
- backup data,
- upload file besar,
- pelacakan lokasi,
- proses sinkronisasi berkala.

---

# Contoh Penggunaan Background Process pada Aplikasi Mobile

## Aplikasi musik
Tetap memutar musik walaupun pengguna membuka aplikasi lain.

## Aplikasi navigasi
Tetap melacak lokasi dan memberi petunjuk arah meskipun aplikasi tidak sedang dibuka di layar.

## Aplikasi olahraga
Tetap mencatat:

- langkah kaki,
- jarak tempuh,
- kalori terbakar.

## Aplikasi backup
Membuat cadangan data otomatis pada waktu tertentu tanpa mengganggu pengguna.

---

# Hal Penting: Tanggung Jawab Developer

Sebagai developer, kita harus menggunakan background process dengan **bijak**.

## Jangan disalahgunakan
Jangan memakai background process untuk hal yang merugikan pengguna, misalnya:

- mengambil data pribadi tanpa izin,
- menjalankan proses tersembunyi yang tidak perlu,
- memakai sumber daya perangkat secara berlebihan.

## Yang harus dijaga
- privasi pengguna,
- keamanan data,
- kepatuhan terhadap kebijakan platform,
- efisiensi baterai dan performa perangkat.

> **Ingat:** background process itu kuat, tetapi harus digunakan secara bertanggung jawab.

---

# Teknologi Background Process pada Mobile

Setiap platform punya cara sendiri untuk menangani background process.

| Platform | Teknologi |
|---|---|
| Android | AlarmManager, WorkManager |
| iOS | Background Fetch, Background Processing |

---

# Background Process di Android

Di Android, salah satu solusi yang sering dipakai adalah **WorkManager**.

## Apa itu WorkManager?
**WorkManager** adalah API untuk menjadwalkan pekerjaan di background.

WorkManager cocok untuk tugas yang:

- **tidak harus berjalan tepat di detik tertentu**,
- tetapi tetap perlu dijalankan dengan efisien,
- dan hemat baterai.

## Contoh penggunaan WorkManager
- sinkronisasi data,
- pembaruan konten,
- pemulihan data,
- pengiriman laporan berkala.

## Hal yang perlu diingat
WorkManager lebih mementingkan:

- efisiensi baterai,
- kestabilan,
- fleksibilitas jadwal,

bukan ketepatan waktu super presisi.

---

# Background Process di iOS

Di iOS, aplikasi bisa menjalankan background task melalui **background modes**.

Dua istilah penting:

## 1. Background Fetch
Dipakai untuk menjalankan tugas di background, biasanya untuk mengambil atau memperbarui data.

## 2. Background Processing
Dipakai untuk menjalankan tugas terjadwal atau berkala di background.

## Catatan penting di iOS
Apple sangat ketat dalam urusan background process karena ingin menjaga:

- performa perangkat,
- daya tahan baterai,
- dan kenyamanan pengguna.

Karena itu, penggunaan background mode biasanya perlu izin dan konfigurasi khusus.

---

# Background Process di Flutter

Di Flutter, kode Dart juga bisa dijalankan di background.

Untuk melakukannya, Flutter menggunakan konsep bernama **isolate**.

---

# Apa Itu Isolate?

## Pengertian sederhana
**Isolate** adalah cara Dart menjalankan pekerjaan secara terpisah dari program utama.

### Gampangnya:
Kalau aplikasi utama sedang bekerja di “jalur utama”, maka isolate bekerja di “jalur lain”.

Dengan begitu:

- tugas berat tidak mengganggu UI,
- aplikasi tetap responsif,
- dan proses background bisa berjalan terpisah.

## Perbedaan isolate dengan thread biasa
Walaupun mirip multithreading, isolate punya perbedaan penting:

- isolate **tidak berbagi memori langsung** dengan program utama.

Artinya, isolate lebih aman dari bentrok data, tetapi cara komunikasinya juga berbeda.

---

# Dua Istilah Penting: Reference Callback dan Callback Dispatcher

Saat mengerjakan background process di Flutter, ada dua istilah yang sering muncul.

## 1. Reference Callback
Ini adalah fungsi yang kita buat untuk dijalankan saat event tertentu terjadi atau saat tugas selesai.

### Gampangnya:
Reference callback = **fungsi yang akan dipanggil untuk melakukan pekerjaan tertentu**.

---

## 2. Callback Dispatcher
Ini adalah fungsi khusus untuk **mengatur dan menjalankan callback** pada background.

Biasanya callback dispatcher dibuat sebagai **top-level function**.

### Apa itu top-level function?
Artinya fungsi tersebut:

- ditulis di luar class,
- ditulis di luar fungsi lain.

Ini penting agar sistem tetap bisa memanggilnya saat aplikasi berjalan di background.

---

# Paket Flutter yang Mempermudah: Workmanager

Di Flutter, kita tidak harus mengurus semua hal native secara manual.

Ada package bernama **Workmanager** yang membantu proses ini.

## Apa itu Workmanager?
**Workmanager** adalah package Flutter untuk menjalankan background task pada:

- Android
- iOS

Package ini merupakan pembungkus (**wrapper**) dari:

- **WorkManager** di Android
- **Background Fetch** di iOS

---

# Langkah Dasar Menggunakan Workmanager

## 1. Buat callback dispatcher

```dart
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) {
    print("Native called background task: $task");
    return Future.value(true);
  });
}
````

## 2. Inisialisasi di `main()`

```dart
void main() {
  Workmanager().initialize(
    callbackDispatcher,
    isInDebugMode: true,
  );
  runApp(MyApp());
}
```

---

# Penjelasan Kode dengan Bahasa Sederhana

## `@pragma('vm:entry-point')`

Anotasi ini dipakai agar fungsi tetap dikenali oleh sistem saat runtime.

### Gampangnya:

Tanpa anotasi ini, ada risiko fungsi background tidak bisa dipanggil saat dibutuhkan.

Jadi, anotasi ini membantu memastikan fungsi seperti `callbackDispatcher` tetap tersedia.

---

## `callbackDispatcher()`

Ini adalah pintu masuk untuk tugas background.

Saat sistem menjalankan background task, fungsi inilah yang akan dipanggil terlebih dahulu.

---

## `executeTask(...)`

Method ini digunakan untuk mengeksekusi tugas background.

Di dalamnya, kita menuliskan apa yang harus dilakukan saat task berjalan.

---

# Nilai Kembalian `executeTask`

Method `executeTask` harus mengembalikan **Future**.

Ada 3 kemungkinan hasil:

## 1. `Future.value(true)`

Artinya tugas **berhasil** diselesaikan.

## 2. `Future.value(false)`

Artinya tugas **gagal selesai** dan kemungkinan perlu dijalankan ulang.

### Catatan:

* di **Android**, task bisa dijalankan ulang otomatis,
* di **iOS**, pengulangan biasanya perlu penanganan lebih lanjut.

## 3. `Future.error(...)`

Artinya terjadi error saat tugas dijalankan.

---

# Cara Menjalankan Background Task

Agar background process berjalan, kita perlu **trigger**.

Trigger ini bisa berasal dari:

* aksi pengguna,
* atau jadwal otomatis.

Di package Workmanager, ada dua cara umum:

---

## 1. One Off Task

Task ini dijalankan **sekali saja**.

### Cocok untuk:

* sinkronisasi sekali,
* upload sekali,
* kirim data sekali.

### Contoh:

```dart
Workmanager().registerOneOffTask(
  "my-one-task-id",
  "my-one-task-name",
);
```

---

## 2. Periodic Task

Task ini dijalankan **berulang secara berkala**.

### Cocok untuk:

* pembaruan data rutin,
* backup berkala,
* sinkronisasi berkala.

### Contoh:

```dart
Workmanager().registerPeriodicTask(
  "my-periodic-task-id",
  "my-periodic-task-name",
);
```

---

# Perbedaan One Off Task dan Periodic Task

| Jenis Task    | Fungsi                                    |
| ------------- | ----------------------------------------- |
| One Off Task  | Menjalankan tugas satu kali               |
| Periodic Task | Menjalankan tugas berulang secara teratur |

### Cara mudah menghafal

* **One Off** = sekali jalan
* **Periodic** = jalan berkala

---

# Hal yang Perlu Diketahui Tentang Workmanager

## 1. Hanya untuk Android dan iOS

Package ini memang difokuskan untuk platform mobile:

* Android
* iOS

## 2. Tetap perlu konfigurasi native

Walaupun Flutter membantu menyederhanakan, kita tetap perlu konfigurasi tambahan di sisi:

* Android
* iOS

Artinya, package ini **tidak cukup hanya di Dart saja**. Ada beberapa pengaturan native yang harus dilakukan.

---

# Ringkasan Besar Materi

## Pengertian

Background process adalah proses yang berjalan di belakang layar tanpa interaksi langsung dari pengguna.

## Manfaat

* membuat aplikasi lebih efisien,
* meningkatkan pengalaman pengguna,
* memperluas kemampuan aplikasi.

## Teknologi per platform

* Android: WorkManager
* iOS: Background Fetch / Background Processing

## Di Flutter

Background process bisa dijalankan menggunakan **isolate** dan dibantu package **Workmanager**.

## Konsep penting

* **callback dispatcher** = pintu masuk task background
* **executeTask** = menjalankan tugas background
* **one off task** = task sekali jalan
* **periodic task** = task berkala

---

# Inti Hafalan untuk Pemula

## Hafalan super singkat

**Background process** = proses yang tetap berjalan di belakang layar.

**Flutter** memakai bantuan:

* isolate,
* callback dispatcher,
* dan package Workmanager.

**Jenis task:**

* one off = sekali
* periodic = berulang

---

# Analogi Agar Lebih Mudah Paham

Bayangkan aplikasi adalah sebuah restoran.

* **Foreground** = pelayan yang melayani pelanggan langsung.
* **Background process** = dapur yang tetap bekerja meskipun pelanggan tidak melihat langsung.

Pelanggan mungkin tidak melihat proses di dapur, tetapi makanan tetap disiapkan.

Begitu juga aplikasi:
pengguna tidak selalu melihat prosesnya, tetapi tugas tetap berjalan di belakang layar.

---

# Kesimpulan

Background process adalah fitur penting dalam aplikasi modern karena memungkinkan aplikasi tetap bekerja tanpa harus selalu aktif di layar pengguna.

Dalam Flutter, implementasi background process bisa dipermudah dengan package **Workmanager**, yang menjadi jembatan ke mekanisme native di Android dan iOS.

Namun, sebagai developer, kita tetap harus:

* menjaga efisiensi,
* menghormati privasi pengguna,
* dan mematuhi aturan platform.

---

# Referensi Konfigurasi Native

* Android Setup: `https://github.com/fluttercommunity/flutter_workmanager/blob/main/ANDROID_SETUP.md`
* iOS Setup: `https://github.com/fluttercommunity/flutter_workmanager/blob/main/IOS_SETUP.md`


