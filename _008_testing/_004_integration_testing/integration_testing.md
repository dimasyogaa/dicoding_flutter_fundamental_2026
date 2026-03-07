
# Integration Testing (Flutter)

## Kenapa butuh Integration Testing?
**Unit test** dan **widget test** hanya menguji bagian kecil aplikasi:
- unit test → logika kecil (fungsi/class)
- widget test → UI widget/halaman (tanpa menjalankan app di device sungguhan)

Keduanya penting, tapi **belum cukup** untuk memastikan seluruh aplikasi bekerja sebagai satu kesatuan.

Karena di dunia nyata, aplikasi berjalan sebagai sistem lengkap:
- banyak halaman
- banyak widget saling terhubung
- ada navigasi, input, API, storage, dll

Di sinilah **integration testing** dibutuhkan.

---

## 1) Apa itu Integration Testing?
**Integration testing** adalah pengujian yang memverifikasi:
- seluruh komponen aplikasi **berinteraksi** dan **berintegrasi** dengan benar
- berbagai skenario berjalan sesuai ekspektasi, dari awal sampai akhir

Analogi:
> seperti kamu benar-benar “memakai aplikasi”:
buka app → interaksi → navigasi → tutup.

Karena itu, integration testing butuh **target device** aktif:
- emulator (Android)
- simulator (iOS)
- desktop (Windows/Linux/macOS)
- (web butuh setup tambahan)

---

## 2) Apa saja yang bisa diuji dengan Integration Test?
Integration test cocok untuk skenario end-to-end seperti:
- navigasi antar layar
- interaksi: tap, scroll, input teks
- memastikan halaman tampil aktif
- verifikasi data antar widget/halaman
- simpan & ambil data lokal
- interaksi dengan Web API

> Memang mirip widget test (tap, enterText, dsb.), karena integration test juga memakai `flutter_test`.
Bedanya:
- **widget test** biasanya fokus satu widget/halaman
- **integration test** fokus alur aplikasi **menyeluruh** (multi halaman & real time di device)

---

# 3) Memulai Integration Testing

## 3.1 Aktifkan package `integration_test`
Tambahkan di `pubspec.yaml`:

```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
  integration_test:
    sdk: flutter
````

---

## 3.2 Lokasi file test

Berbeda dari unit/widget test:

* unit & widget test → folder `test/`
* integration test → folder **`integration_test/`**
* nama file tetap harus berakhiran: **`_test.dart`**

> Ilustrasi folder: `dos-a1e7f13ead6f201ea7a7e05f58bd862820240913150655.jpeg`

---

# 4) Contoh: Integration Test untuk Counter App

Misal aplikasi Counter App (punya FAB untuk increment).

Skenario test:

1. buka aplikasi
2. pastikan counter awal = 0
3. tap FAB
4. tunggu UI stabil
5. pastikan counter berubah jadi 1

## 4.1 Kode integration test (contoh)

```dart
void main() {
  testWidgets('tap on the floating action button, verify counter',
      (tester) async {
    // Memuat aplikasi
    await tester.pumpWidget(const MyApp());

    // Memastikan counter dimulai dari angka 0
    expect(find.text('0'), findsOneWidget);

    // Mencari widget floating action button
    final fab = find.byType(FloatingActionButton);

    // Menekan widget floating action button
    await tester.tap(fab);

    // Menunggu perubahan frame / animasi sampai stabil
    await tester.pumpAndSettle();

    // Memastikan counter berubah menjadi angka 1
    expect(find.text('1'), findsOneWidget);
  });
}
```

Catatan:

* Banyak kode terlihat mirip widget test, karena memang sama-sama menggunakan `WidgetTester`.
* Tapi integration test dijalankan di **device target** sehingga menguji aplikasi secara lebih “nyata”.

---

# 5) Menjalankan Integration Test

## 5.1 Siapkan target device

Pilih device di IDE:

* Android emulator
* iOS simulator
* desktop runner (Windows/Linux/macOS)

> Contoh pemilihan target device: `dos-72b2db4bc2e9ff391865c15791dbe03220240913153816.png`

## 5.2 Jalankan perintah test

Contoh menjalankan 1 file test:

```bash
flutter test integration_test/app_test.dart
```

Flutter akan:

* build project
* menjalankan app di device target
* menjalankan script test otomatis
* menutup app setelah selesai

Output sukses biasanya:

* `All tests passed!`

---

## 6) Catatan soal Web

Kenapa web belum disebut di alur utama?
Karena integration test di web butuh langkah tambahan.
Jika kamu ingin menjalankan di web, rujuk dokumentasi “Test in a web browser” dari Flutter.

---

# 7) Ringkasan Cepat (Biar Nempel)

* Integration test menguji aplikasi sebagai sistem lengkap (end-to-end)
* Butuh target device aktif (emulator/simulator/desktop; web perlu setup tambahan)
* Setup:

    * aktifkan `integration_test`
    * taruh file di folder `integration_test/`
    * nama file tetap `_test.dart`
* Jalankan:

    * `flutter test integration_test/<nama_file>`

---

## Penutup

Dengan kombinasi:

* **unit test** (logika kecil),
* **widget test** (UI widget/halaman),
* **integration test** (alur aplikasi menyeluruh),

kamu dapat tingkat kepercayaan tinggi bahwa aplikasi stabil dan sesuai harapan.

```

Kalau kamu lanjutkan dengan **Latihan: Integration Testing** (misal login flow, multi-page navigation, atau test yang melibatkan local storage/API), kirim materinya—nanti aku susun step-by-step seperti latihan unit test sebelumnya.
```
