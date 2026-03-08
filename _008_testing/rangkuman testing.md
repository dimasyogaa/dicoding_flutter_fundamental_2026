
# Rangkuman Testing (Flutter)

Selamat! Kamu sudah menyelesaikan materi **Testing**. Di Flutter, ada 3 jenis automated testing utama:
1) **Unit Testing**  
2) **Widget Testing**  
3) **Integration Testing**  

Ditambah 1 konsep penting untuk memastikan cakupan pengujian:
4) **Test Coverage**

---

## 1) Pengenalan Testing

### Kenapa testing itu penting?
Testing adalah bagian krusial dalam pengembangan aplikasi untuk memastikan kode layak masuk **production**.

Dua tujuan utama testing:
- Mendapatkan informasi tentang **kualitas aplikasi**
- Memastikan aplikasi berjalan **sesuai harapan**

### Manual vs Automated Testing
Perbedaan besar:
- **Manual testing**: diuji manusia (lebih fleksibel tapi rentan tidak konsisten dan makan waktu).
- **Automated testing**: diuji program (lebih cepat, konsisten, bisa diulang berkali-kali).

Keunggulan automated testing:
- lebih cepat dan konsisten
- bisa dijalankan berulang-ulang setiap ada perubahan kode
- bisa diuji di berbagai device/konfigurasi

### 3 Jenis Automated Testing di Flutter
- **Unit testing**: menguji unit kecil (fungsi/method/class) → fokus ke logika.
- **Widget testing**: menguji widget UI → fokus ke tampilan dan perilaku widget.
- **Integration testing**: menguji alur fitur/halaman sebagai satu sistem → fokus ke end-to-end flow.

### Piramida Testing
Piramida menjelaskan proporsi ideal:
- unit test paling banyak
- widget test cukup
- integration test paling sedikit (paling mahal dan lambat)

> Gambar piramida: `dos-2b3ae06854b816fab06931cbd79d6c7d20241031103656.jpeg`

**Trade-off tiap jenis test**

| Trade-off | Unit | Widget | Integration |
|---|---|---|---|
| Tingkat Kepercayaan Hasil Tes | Rendah | Lebih tinggi | Tertinggi |
| Biaya Pemeliharaan | Rendah | Lebih tinggi | Tertinggi |
| Dependensi | Sedikit | Lebih banyak | Paling banyak |
| Kecepatan Eksekusi | Cepat | Cepat | Lambat |

---

## 2) Happy Path dan Unhappy Path

Reliabilitas aplikasi berarti aplikasi stabil dalam kondisi:
- normal (ideal)
- error (gagal / input salah / gangguan eksternal)

### Happy Path Testing
Pengujian pada skenario ideal:
- user mengikuti alur yang benar
- tidak ada error

### Unhappy Path Testing
Pengujian pada skenario gagal:
- input salah
- error server / jaringan
- kondisi edge case

Kenapa keduanya penting?
- bug sering muncul di kondisi error/edge case
- aplikasi harus tetap stabil + memberi feedback yang jelas ke user

---

## 3) Unit Testing

### Definisi
Unit testing menguji logika bisnis secara **terisolasi**:
- fungsi/method/class diuji satu per satu
- tidak bergantung komponen lain

### Kenapa unit test dipakai?
- mudah dibuat dan dijalankan
- menemukan bug lebih awal
- jadi dokumentasi hidup (contoh nyata bagaimana unit bekerja)
- aman saat refactor / tambah fitur

### Hal yang biasa diuji
- variabel global
- pemanggilan variabel/fungsi
- argumen fungsi
- return value

### Aturan file unit test
- file harus di folder: `test/`
- nama file harus berakhiran: `_test.dart`

### Package utama
- `test` (Dart)

### Output konsol
- `✓` = test lulus
- `x` = test gagal

### Matcher penting
- `equals()` untuk membandingkan nilai (terutama objek)
- type matcher untuk memeriksa tipe data

### expect vs expectLater
- `expect()` → sinkron (hasil langsung)
- `expectLater()` → asinkron (Future, ada penundaan)

### Grouping & format deskripsi
Gunakan `group()` untuk mengelompokkan test yang serupa.

Format deskripsi yang disarankan:
**should [expectation] when [condition]**  
Contoh:
- `Math provider should return ... when ...`

### Pola AAA (Arrange–Act–Assert)
- **Arrange**: siapkan variabel/unit/mock
- **Act**: jalankan aksi (panggil method/fungsi)
- **Assert**: verifikasi hasil (`expect`)

### Lifecycle test
- `setUp()` / `setUpAll()` → sebelum test
- `tearDown()` / `tearDownAll()` → setelah test  
Khusus yang berakhiran **All** dijalankan sekali untuk semua test.

### Mocking
Mocking = objek tiruan pengganti objek asli (agar test tetap isolated).

Manfaat mocking:
- mengurangi dependency berantai
- menghindari fungsi berat (internet/db)
- mudah buat banyak skenario
- hasil konsisten
- tidak bergantung resource eksternal

---

## 4) Widget Testing

### Definisi
Widget testing menguji widget secara mandiri:
- memastikan widget tampil dan berperilaku benar
- bisa simulasi interaksi tanpa menjalankan full app end-to-end

### Hal yang bisa diuji
- cek tipe widget
- cek widget muncul
- tap/klik
- cari widget di halaman
- input teks
- gesture (scroll/drag)
- semantik (aksesibilitas)

### Package utama
- `flutter_test` (bawaan Flutter)

Tools penting:
- `WidgetTester`
- `testWidgets()`
- `Finder` (`find.byType`, `find.text`, `find.byKey`, dll)
- `Matcher` (`findsOneWidget`, dll)
- `pumpWidget()` untuk render widget
- `pump()` / `pumpAndSettle()` untuk menunggu perubahan UI

### Jenis widget testing
- **Finder Test**: paling umum, fokus menemukan & memverifikasi widget di widget tree
- **Golden Test**: membandingkan UI dengan snapshot gambar (golden image)
- **PaintPattern Test**: menguji hasil rendering grafis (misal CustomPainter)

---

## 5) Integration Testing

### Definisi
Integration testing menguji aplikasi sebagai sistem:
- banyak widget
- banyak halaman
- alur end-to-end (real time)

Butuh target device aktif:
- Emulator/Simulator
- desktop
- browser (butuh setup khusus)

### Hal yang bisa diuji
- navigasi antar halaman
- tap/scroll/input
- memastikan halaman tampil
- data antar widget
- penyimpanan lokal
- Web API

### Package utama
- `integration_test` (bawaan Flutter)

Catatan:
- materi menyebut tambahan `flutter_driver` untuk performa (sebagai catatan historis/opsional di beberapa konteks).

### Lokasi file integration test
- folder: `integration_test/`
- nama file tetap: `_test.dart`

> Ilustrasi: `dos-79bbc2cc5cff1ac64497d06626ee405120240913165730.jpeg`

### Robot Pattern (konsep)
Robot pattern = memisahkan aksi umum (tap, type, scroll) ke kelas robot:
- test lebih rapi
- lebih mudah dirawat
- lebih mudah dibaca

---

## 6) Test Coverage

### Definisi
Test coverage mengukur seberapa banyak kode yang tercakup oleh test.

Manfaat:
- tahu bagian mana yang belum diuji
- semakin tinggi coverage → semakin yakin risiko bug lebih kecil

### Perintah penting
```bash
# Generate berkas coverage/lcov.info
flutter test --coverage

# Generate laporan HTML (butuh lcov/genhtml)
genhtml coverage/lcov.info -o coverage/html

# Buka hasilnya
open coverage/html/index.html
````

---

## Ringkasan Super Cepat

* **Unit test** → cepat, murah, banyak, fokus logika kecil
* **Widget test** → fokus UI widget + interaksi dasar
* **Integration test** → fokus alur app menyeluruh, butuh device, paling mahal/lambat
* **Coverage** → ukuran “berapa banyak kode sudah diuji”

Kalau kamu menjaga piramida testing + menguji happy/unhappy path + memantau coverage,
kualitas aplikasi akan jauh lebih stabil dan siap production.

```
```
