# Panduan Pemula: Integration Testing di Flutter

Dokumentasi ini menjelaskan dasar-dasar melakukan **Integration Testing** menggunakan contoh aplikasi *Calculator*, mulai dari konfigurasi awal hingga menjalankan *Robot Testing*. Lingkup panduan ini berfokus pada file-file yang baru saja diubah.

---

## 1. Persiapan Awal (`pubspec.yaml`)
Agar kita bisa menjalankan pengujian yang dapat menyimulasikan interaksi nyata di atas perangkat virtual (bukan sekadar tes kode logika unit), kita membutuhkan integrasi SDK.

Pastikan menambahkan `integration_test` pada bagian `dev_dependencies`:
```yaml
dev_dependencies:
  flutter_test:
   sdk: flutter

  # Menambahkan dependensi integration_test untuk menjalankan pengujian di level UI (Integration Testing).
  integration_test:
   sdk: flutter
```

---

## 2. Mempersiapkan Layar / UI (`result_text_widget.dart`)
Agar skrip pengujian atau "Robot" bisa menemukan elemen spesifik di layar (seperti tombol, kolom input, atau teks hasil), kita wajib memberikan penanda pengenal yang unik. Tanda ini disebut **`Key`**.

Contoh penerapannya pada *widget* `Text`:
```dart
Text(
    text,
    // 'ValueKey' memberikan identitas unik "result" pada widget Text ini
    // agar kelak robot mudah menemukan teks hasil perhitungannya.
    key: const ValueKey("result"),
    textAlign: TextAlign.center,
)
```

---

## 3. Mengenal Pola Robot (`robot/evaluate_robot.dart`)
Daripada menumpuk kode interaksi layar ("tekan layar", "ketik teks") di dalam file skenario pengujian utama, jauh lebih rapi untuk membungkus perintah-perintah aksi tersebut ke dalam satu bagian yang disebut **Robot Pattern**. *Robot* ini ibarat kepanjangan tangan dari pengguna (manusia).

```dart
class EvaluateRobot {
  // WidgetTester adalah alat utama penggerak robot kita.
  final WidgetTester tester; 
  
  const EvaluateRobot(this.tester);

  // 1. Simpan Key widget yang ingin kita sentuh/interaksikan...
  final formulaFieldKey = const ValueKey("formulaField");
  
  // 2. Buat fungsi untuk menyimulasikan tindakan...
  Future<void> typeFormula(String formula) async {
    // Minta robot mencari letak widget di layar lewat Key-nya
    final formulaFieldFinder = find.byKey(formulaFieldKey);
    // Minta robot menyentuh (tap) widget tersebut agar aktif
    await tester.tap(formulaFieldFinder);
    // Minta robot mengetikkan angka/teks
    await tester.enterText(formulaFieldFinder, formula);
    // Beri tahu keyboard bahwa proses mengetik sudah 'Done'
    await tester.testTextInput.receiveAction(TextInputAction.done);
  }
}
```

---

## 4. Merangkai Skenario Pengujian (`app_test.dart`)
File ini berfungsi layaknya sebuah sutradara yang mengatur jalan cerita apa saja yang harus diujikan sang Robot. 

```dart
void main() {
  // Wajib dipanggil untuk menginisialisasi lingkungan pengujian
  // bahwa proses testing akan dijalankan di emulator/device sungguhan.
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // Memulai skenario layaknya manusia berinteraksi dengan layar
  testWidgets("integrate all feature", (tester) async {
    // 1. Nyalakan dan panggil Robot helper kita
    final evaluateRobot = EvaluateRobot(tester);

    // 2. Muat aplikasi utamanya terlebih dulu ke memori
    await evaluateRobot.loadUI(const CalculatorApp());

    // 3. Skenario Sukses: Berikan instruksi perhitungan yang valid
    await evaluateRobot.typeFormula("3*25");
    await evaluateRobot.tapButton();
    await evaluateRobot.checkResultText("75.0"); // Memastikan tampil di layar persis 75.0

    // 4. Skenario Gagal: Berikan instruksi salah ("Math") lalu pastikan muncul kalimat Error
    await evaluateRobot.typeFormula("Math");
    await evaluateRobot.tapButton();
    await evaluateRobot.checkResultText("Cannot evaluate that formula.");
  });
}
```

---

## 💡 Cara Mempraktikkannya

Setelah semua kode disiapkan, kamu bisa langsung melihat sang Robot beraksi dengan menjalankan perintah berikut melalui Terminal aplikasi:

```bash
flutter test integration_test/app_test.dart
```

Selamat mencoba Integration Testing! Pendekatan Robot Pattern ini akan sangat memudahkan seiring membesarnya fitur aplikasi yang harus kamu uji.
