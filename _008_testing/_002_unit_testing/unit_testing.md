
# Unit Testing (Flutter/Dart)

## Apa itu Unit Testing?
**Unit testing** adalah pengujian yang memvalidasi unit kode secara **individual** (terpisah/terisolasi), seperti:
- fungsi
- method
- class

Tujuannya: memastikan setiap bagian kecil kode **berjalan sesuai tugasnya**.

Contoh:
- fungsi menghitung total harga di e-commerce
- dicek apakah hasilnya benar untuk berbagai input (harga & jumlah)

---

## Kenapa Unit Testing itu Penting?
Alasan utama menerapkan unit testing:
- mudah diterapkan & cepat dijalankan
- membantu menemukan bug lebih awal
- membantu developer lain memahami alur program (test = contoh nyata cara kode bekerja)
- membuat kode lebih aman saat refactor / tambah fitur

---

## Konsep Kunci: Terisolasi
Unit testing menguji logika bisnis dalam kondisi **terisolasi**:
- unit yang diuji **tidak bergantung** pada komponen lain
- fokus pada “bagian ini harus benar”, tanpa dipengaruhi sistem lain

---

## Apa saja yang biasanya diuji?
Seringnya mencakup:
- nilai variabel (termasuk global)
- pemanggilan fungsi/method
- argumen fungsi
- return value (nilai kembalian)

Contoh kasus uji:
- memastikan nilai variabel benar
- memastikan tipe data benar
- menguji elemen list
- memastikan fungsi terpanggil / berjalan
- membandingkan dua data/objek

---

# 1) Membuat Berkas Testing di Flutter

## Aturan Wajib
Agar unit test (dan widget test) bisa dikenali:
1) file test harus berada di folder: **`test/`**
2) nama file harus diakhiri: **`_test.dart`**

Contoh:
- `test/cart_test.dart`
- `test/result_test.dart`

> Ilustrasi: `dos-8838712b8893a722c7ae5fdb86a6416620240912170602.jpeg`

### Catatan
- aturan ini **wajib** untuk unit & widget testing
- integration testing berada di folder/konsep lain (dibahas terpisah)

## Shortcut VS Code
Jika kamu punya file di `lib/`, kamu bisa:
- klik kanan → **Go to Test**

> Ilustrasi: `dos-e9967bd01c2945fd9bbf027ac2387bb020240912170602.jpeg`

---

# 2) Package `test` (untuk Unit Test)

Unit testing berjalan di level Dart (tanpa UI).

Tambahkan `test` di `dev_dependencies`:

```yaml
dev_dependencies:
  test: <latest-version>
````

---

# 3) Struktur Dasar Unit Test

## 3.1 Buat `main()`

```dart id="2c2w2j"
void main() {}
```

## 3.2 Pakai `test()`

```dart id="2t0d8p"
import 'package:test/test.dart';

void main() {
  test('test name', () {
    // isi aksi test di sini
  });
}
```

* parameter 1 (String) = deskripsi test (harus jelas)
* parameter 2 (callback) = isi pengujiannya

---

# 4) `expect()` (yang paling sering dipakai)

`expect(actual, matcher)` membandingkan:

* **actual** = nilai asli hasil unit (variabel/fungsi/method)
* **matcher** = nilai yang diharapkan

Contoh:

```dart id="6tqnnc"
import 'package:test/test.dart';

void main() {
  test('Ekspektasi variabel result bernilai 0', () {
    const result = 0;
    expect(result, 0);
  });
}
```

---

## Cara Menjalankan Test

### Via terminal:

```bash
flutter test
```

### Via IDE:

* tekan tombol Run di area `main()` atau di tiap `test()`

Output sukses biasanya ditandai ✓

> Contoh output sukses: `dos-fa5c32bc3092f0aceb210cd249c902c420240912171150.png`

Kalau gagal, output ditandai ✗ dan ditampilkan perbandingan expected vs actual

> Contoh output gagal: `dos-2628496f83021ede28cc854bf086b43d20240912171212.png`

> Ingat: deskripsi test harus selaras dengan `expect()` yang kamu tulis.

---

# 5) Matcher `equals()` (khususnya untuk objek)

Untuk primitive (int/double/string) `expect(result, 0)` dan `expect(result, equals(0))` terlihat sama.
Tapi untuk **objek class**, `equals()` penting karena ia memakai operator equality `==`.

Contoh (yang akan gagal kalau class belum override `==`):

```dart id="ym2c0r"
import 'package:test/test.dart';

void main() {
  test('Ekspektasi result bernilai Result(0)', () {
    final result = Result(0);
    expect(result, equals(Result(0)));
  });
}

class Result {
  final int value;
  Result(this.value);
}
```

Kenapa gagal?

* Dart default membandingkan **referensi memori**, bukan isi nilai.
* `Result(0)` dan `Result(0)` dianggap beda objek.

> Ilustrasi error: `dos-9646fb241d5b81148494c803ce37b9d720240912171311.png`

## Solusi: override `==` dan `hashCode`

```dart id="t8i7qg"
import 'package:test/test.dart';

void main() {
  test('Ekspektasi result bernilai Result(0)', () {
    final result = Result(0);
    expect(result, equals(Result(0)));
  });
}

class Result {
  final int value;
  Result(this.value);

  @override
  bool operator ==(covariant Result other) {
    if (identical(this, other)) return true;
    return other.value == value;
  }

  @override
  int get hashCode => value.hashCode;
}
```

> Setelah override, test akan sukses: `dos-f8e5c5142bb4de535bac10c745f5dcd120240912171550.png`

### Alternatif lebih ringkas: `equatable`

Kalau ingin lebih simpel untuk `toString`, `==`, `hashCode`,
kamu bisa pakai package `equatable`.

> Ilustrasi: `dos-da773800378ab21da90053a10219183120240912171623.png`

---

# 6) Type Matcher (cek tipe data)

Kadang kita tidak hanya cek nilainya, tapi juga tipe datanya.

Ada 3 cara umum:

* `isA<T>()` → cek sebuah objek bertipe T
* `isList` → cek bertipe List
* `isMap` → cek bertipe Map

Contoh:

```dart id="bdoz4x"
import 'package:test/test.dart';

void main() {
  test('Ekspektasi result bertipe Result', () {
    final result = Result(0);
    expect(result, isA<Result>());
  });

  test('Ekspektasi food bertipe list', () {
    final food = ["Nasi Goreng", "Mi Ayam"];
    expect(food, isList);
  });

  test('Ekspektasi profile bertipe map', () {
    final profile = {"name": "John Doe", "age": 23};
    expect(profile, isMap);
  });
}

class Result {
  final int value;
  Result(this.value);
}
```

> Contoh output sukses: `dos-a92cc9bdb30a11bdfef23a530d3af88d20240912171723.png`

---

## 6.1 TypeMatcher (biar reusable)

Kalau pengecekan tipe yang sama dipakai berkali-kali:

```dart id="l2q3g2"
import 'package:test/test.dart';

void main() {
  const isResultResponseFromAPI = TypeMatcher<ResultResponseFromAPI>();

  test('result1 bertipe ResultResponseFromAPI', () {
    final result1 = ResultResponseFromAPI();
    expect(result1, isResultResponseFromAPI);
  });

  test('result2 bertipe ResultResponseFromAPI', () {
    final result2 = ResultResponseFromAPI();
    expect(result2, isResultResponseFromAPI);
  });
}

class ResultResponseFromAPI {}
```

---

# 7) Grouping Test (mengelompokkan test)

Kalau test-test kamu punya tema yang sama, bungkus dengan `group()`.

```dart id="jhty7s"
import 'package:test/test.dart';

void main() {
  group("ResultResponseFromAPI test", () {
    const isResultResponseFromAPI = TypeMatcher<ResultResponseFromAPI>();

    test('result1 bertipe ResultResponseFromAPI', () {
      final result1 = ResultResponseFromAPI();
      expect(result1, isResultResponseFromAPI);
    });

    test('result2 bertipe ResultResponseFromAPI', () {
      final result2 = ResultResponseFromAPI();
      expect(result2, isResultResponseFromAPI);
    });
  });
}

class ResultResponseFromAPI {}
```

Keuntungan `group()`:

* hasil test jadi lebih rapi di tab Testing/Run
* gampang mencari bagian test tertentu

> Ilustrasi grouping: `dos-9b8d227a1bc157b28f26558ef01be8ef20240912170603.jpeg`

---

# Ringkasan Cepat (Biar Nempel)

* Unit test menguji unit kecil: fungsi/method/class
* Wajib:

    * file di folder `test/`
    * nama berakhiran `_test.dart`
* Pakai package `test`
* `expect(actual, matcher)` adalah inti pengujian
* Untuk objek, biasanya perlu override `==` & `hashCode` (atau pakai `equatable`)
* Cek tipe data pakai `isA<T>()`, `isList`, `isMap`, atau `TypeMatcher`
* Kelompokkan test dengan `group()`

---

```

Kalau materi berikutnya masuk ke **contoh unit test yang realistis** (misal fungsi hitung total harga, validasi input, parsing JSON), kirim saja—nanti aku buatkan versi “latihan” step-by-step + contoh beberapa test case (normal, edge case, error case).
```
