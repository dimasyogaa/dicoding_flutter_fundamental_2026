
# Latihan: Unit Testing (Calculator App)

Setelah paham teori unit testing, sekarang kita praktik di project nyata.

---

## Tujuan Latihan
Kita akan menambahkan **unit testing** pada *Calculator App* yang punya fitur:
- field untuk input formula matematika
- tombol untuk mengeksekusi formula
- teks untuk menampilkan hasil

> Preview UI: `dos-52777c77efdba6699730fc08968a437920240913103019.jpeg`

Kenapa perlu diuji?
- supaya aplikasi lebih tangguh
- menghindari bug pada unit operasi kalkulasi

Latihan ini menjawab:
1) Cara menguji unit di berkas Dart  
2) Cara mocking unit di Flutter  
3) Cara menjalankan unit test di Flutter  

Target akhir:
- total **7 test** dari 2 file:
  - `math_expression.dart` (2 test)
  - `math_provider.dart` (5 test)

> Hasil akhir test: `dos-c18adce3fb8172fda97923f74762278b20240913103215.png`

---

# Alur Latihan
1. Buka starter project  
2. Pahami struktur project & cara kerja app  
3. Tambahkan unit test untuk `math_expression.dart`  
4. Tambahkan unit test untuk `math_provider.dart` (pakai mocking)  
5. Jalankan unit testing  

---

# 0) Inisialisasi

## 0.1 Unduh dan jalankan starter project
- Unduh: **Calculator App (starter)**
- Jalankan aplikasi → tampilan awal:
  - `dos-b41c7f93b97e651b8eb03a62a41aaaeb20240913103019.jpeg`

## 0.2 Struktur project
Project punya folder:
- `providers/`
- `screens/`
- `services/`
- `static/`

Dan file di root:
- `calculator_app.dart`
- `main.dart`

> Struktur: `dos-331b5c06a77d518b98903294d0dea70f20240913103020.jpeg`

---

# 1) Kenali Unit yang akan diuji

## 1.1 `MathExpression` (di `services/math_expression.dart`)
- Kelas `MathExpression` bertugas:
  - menerima `String formula`
  - menghitung formula
  - menghasilkan nilai (String)

Library `math_expression` yang dipakai:
- **Parser**: mengubah string jadi ekspresi matematika
- **ContextModel**: konteks evaluasi (variabel/nilai)
- **EvaluationType**:
  - REAL
  - VECTOR
  - INTERVAL

---

## 1.2 `EvaluateFormulaState` (di `static/evaluate_formula_state.dart`)
Ada 2 state turunan:
- `SuccessEvaluate(value)`
- `FailedEvaluate(message)`

Menggunakan **sealed class** + **Equatable** supaya:
- `==` dan `hashCode` otomatis berdasarkan `props`

Contoh:
```dart id="5y4yl7"
import 'package:equatable/equatable.dart';

sealed class EvaluateFormulaState extends Equatable {}

final class SuccessEvaluate extends EvaluateFormulaState {
  final String value;
  SuccessEvaluate(this.value);

  @override
  List<Object?> get props => [value];
}

final class FailedEvaluate extends EvaluateFormulaState {
  final String message;
  FailedEvaluate(this.message);

  @override
  List<Object?> get props => [message];
}
````

Kalau properti banyak:

```dart id="0v7h1w"
final class OtherState extends EvaluateFormulaState {
  final String statusCode;
  final String message;

  OtherState(this.statusCode, this.message);

  @override
  List<Object?> get props => [statusCode, message];
}
```

---

## 1.3 `MathProvider` (di `providers/math_provider.dart`)

`MathProvider` mengelola state `EvaluateFormulaState`.

* kalau sukses → `SuccessEvaluate(value)`
* kalau gagal → `FailedEvaluate(error)`

```dart id="exg2qv"
class MathProvider extends ChangeNotifier {
  final MathExpression _mathExpression;

  MathProvider(this._mathExpression);

  EvaluateFormulaState? _state;
  EvaluateFormulaState? get state => _state;

  void evaluate(String formula) {
    try {
      final value = _mathExpression.evaluate(formula);
      _state = SuccessEvaluate(value);
      notifyListeners();
    } catch (e) {
      _state = FailedEvaluate(e.toString());
      notifyListeners();
    }
  }
}
```

---

# 2) Setup Dependencies untuk Testing

Tambahkan `test` dan `mocktail` di `dev_dependencies`:

```yaml
dev_dependencies:
  test: ^1.25.2
  mocktail: ^1.0.4
```

Lalu jalankan:

```bash
flutter pub get
```

> `mocktail` dipakai untuk membuat **mock object** tanpa code generation.

---

# 3) Menguji `MathExpression`

## 3.1 Buat file test

Buat file:

* `test/services/math_expression_test.dart`

Struktur folder:

* `test/` sejajar dengan `lib/`

> Contoh struktur: `dos-f53f49aaa926ccf58711eb1ce421e3c120240913103020.jpeg`

## 3.2 Tulis skeleton test + setUp

```dart id="9zv4np"
import 'package:calculator_app/services/math_expression.dart';
import 'package:test/test.dart';

void main() {
  late MathExpression mathExpression;

  setUp(() {
    mathExpression = MathExpression();
  });

  group("math expression", () {});
}
```

> Pastikan `setUp` diambil dari `package:test/test.dart`.

---

## 3.3 Test 1: formula benar (happy path)

Kita uji `"3*25"` harus menghasilkan `"75.0"`.

```dart id="s4bwk8"
test('should return 75.0 when the formula is "3*25".', () {
  const String formula = "3*25";

  final eval = mathExpression.evaluate(formula);

  expect(eval, "75.0");
});
```

---

## 3.4 Test 2: formula salah (unhappy path)

Formula `"math"` harus melempar error `"Cannot evaluate that formula."`.

```dart id="4wtycz"
test('should throw "Cannot evaluate that formula." when the formula is "math".',
    () {
  const String formula = "math";

  evalFunc() => mathExpression.evaluate(formula);

  expect(evalFunc, throwsA("Cannot evaluate that formula."));
});
```

> Pesan error ini berasal dari implementasi `MathExpression`, jadi harus cocok.

---

## 3.5 Jalankan test

```bash
flutter test
```

> Contoh hasil: `dos-82e7022177986560fded367868ac8d8420240913103019.jpeg`

---

# 4) Menguji `MathProvider` (pakai Mocking)

## 4.1 Buat file test

Buat file:

* `test/providers/math_provider_test.dart`

## 4.2 Buat mock untuk `MathExpression`

```dart id="jz1s3b"
import 'package:calculator_app/services/math_expression.dart';
import 'package:mocktail/mocktail.dart';

class MockMathExpression extends Mock implements MathExpression {}

void main() {}
```

---

## 4.3 Setup variabel test

```dart id="v7jotk"
import 'package:calculator_app/providers/math_provider.dart';
import 'package:calculator_app/static/evaluate_formula_state.dart';
import 'package:calculator_app/services/math_expression.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

class MockMathExpression extends Mock implements MathExpression {}

void main() {
  late MockMathExpression mathExpression;
  late MathProvider mathProvider;

  const String successFormula = "3*25";
  const String failureFormula = "math";
  const String resultOfSuccess = "75.0";
  const String resultOfError = "Cannot evaluate that formula.";

  setUp(() {
    mathExpression = MockMathExpression();
    mathProvider = MathProvider(mathExpression);
  });

  group("math provider", () {});
}
```

---

## 4.4 Test 1: state awal harus null

```dart id="xptp2q"
test('should return null when provider initialize.', () {
  final initState = mathProvider.state;
  expect(initState, null);
});
```

---

## 4.5 Test 2: formula benar → state bertipe `SuccessEvaluate`

```dart id="3q9x0p"
test('should return SuccessEvaluate type when formula is right.', () {
  // arrange
  when(() => mathExpression.evaluate(successFormula))
      .thenReturn(resultOfSuccess);

  // act
  mathProvider.evaluate(successFormula);
  final state = mathProvider.state;

  // assert
  expect(state, isA<SuccessEvaluate>());
});
```

---

## 4.6 Test 3: formula benar → state bernilai `SuccessEvaluate("75.0")`

```dart id="poo6sc"
test('should return 75 when formula is right.', () {
  // arrange
  when(() => mathExpression.evaluate(successFormula))
      .thenReturn(resultOfSuccess);

  // act
  mathProvider.evaluate(successFormula);
  final state = mathProvider.state;

  // assert
  expect(state, equals(SuccessEvaluate(resultOfSuccess)));
});
```

---

## 4.7 Test 4: formula salah → state bertipe `FailedEvaluate`

```dart id="7j6zbc"
test('should return FailedEvaluate type when formula is wrong.', () {
  // arrange
  when(() => mathExpression.evaluate(failureFormula))
      .thenThrow(resultOfError);

  // act
  mathProvider.evaluate(failureFormula);
  final state = mathProvider.state;

  // assert
  expect(state, isA<FailedEvaluate>());
});
```

---

## 4.8 Test 5: formula salah → state bernilai `FailedEvaluate(error)`

```dart id="7w2l69"
test('should return "Cannot evaluate that formula." Error when formula is wrong.',
    () {
  // arrange
  when(() => mathExpression.evaluate(failureFormula))
      .thenThrow(resultOfError);

  // act
  mathProvider.evaluate(failureFormula);
  final state = mathProvider.state;

  // assert
  expect(state, FailedEvaluate(resultOfError));
});
```

---

## 4.9 Jalankan semua test

```bash
flutter test
```

> Contoh output: `dos-6052c6b5661c49489a2b063f16bdbcb020240913103019.jpeg`

---

# 5) Bedah Kode (Yang Harus Kamu Ingat)

## A) Pola deskripsi test yang bagus

Gunakan format:
**should [expected] when [condition]**

Contoh:

* `should return 75 when formula is right`
* `should return FailedEvaluate when formula is wrong`

Ini membantu:

* kamu sendiri ngerti maksud test
* orang lain gampang melanjutkan project

---

## B) `group()` itu untuk apa?

`group()` mengelompokkan test yang serupa.

Keuntungan:

* output test lebih rapi
* di IDE, kamu bisa run 1 group saja (bukan semua test)

> Ilustrasi ikon run: `dos-4e37a9039f4a962f1060c60d9f29ce2020240913103019.jpeg`
> Ilustrasi output group: `dos-8a5706ab93b80e7f6312f56b77e0faf420240913103020.jpeg`

---

## C) Pola AAA: Arrange – Act – Assert

Struktur umum test:

1. **Arrange**: siapkan data, mock, variabel
2. **Act**: jalankan fungsi yang diuji
3. **Assert**: cek hasil dengan `expect()`

Contoh:

```dart id="vdhf4w"
// arrange
when(() => mathExpression.evaluate(successFormula))
    .thenReturn(resultOfSuccess);

// act
mathProvider.evaluate(successFormula);
final state = mathProvider.state;

// assert
expect(state, equals(SuccessEvaluate(resultOfSuccess)));
```

> Kadang Arrange diletakkan di `setUp()`, jadi terlihat seperti test hanya Act+Assert.

---

## D) `setUp()` vs `setUpAll()` (juga `tearDown`)

* `setUp()` → jalan **sebelum setiap test**
* `setUpAll()` → jalan **sekali sebelum semua test**
* `tearDown()` → jalan **setelah setiap test**
* `tearDownAll()` → jalan **sekali setelah semua test**

---

# 6) Mocking dengan `mocktail` (inti konsep)

## Kenapa perlu mocking?

Agar test tetap **isolated** (tidak bergantung implementasi asli),
dan kamu bisa kontrol skenario:

* sukses
* gagal
* error tertentu

Manfaat mocking:

* mengurangi dependency berantai
* menghindari fungsi berat (internet/database)
* mudah buat banyak skenario
* hasil lebih konsisten & cepat
* bisa bypass proses yang butuh waktu lama (scheduling)

## Komponen penting `mocktail`

* `Mock` → membuat kelas tiruan
* `when()` → menentukan kondisi pemanggilan
* `thenReturn()` → return sinkron
* `thenAnswer()` → return async
* `thenThrow()` → lempar error
* `verify()` → memastikan method dipanggil

Contoh:

```dart
when(() => mathExpression.evaluate(successFormula))
  .thenReturn(resultOfSuccess);

when(() => mathExpression.evaluate(failureFormula))
  .thenThrow(resultOfError);
```

---

# 7) Tantangan Tambahan (Eksplorasi)

Kalau mau nambah “jam terbang”, coba buat test tambahan:

* MathExpression should return error ketika formula rusak: `"2*3/)"`
* MathProvider should return `FailedEvaluate` type ketika formula rusak: `"2*3/)"`
* MathProvider should return error message yang tepat untuk formula rusak: `"2*3/)"`

---

```

Kalau kamu kirim isi kode asli `math_expression.dart` (atau minimal pesan error & bagaimana dia throw), aku bisa bantu bikin **3 test tambahan** di bagian “tantangan” supaya benar-benar match dengan implementasinya (misal apakah error-nya String, Exception, atau FormatException).
```
