
# Widget Testing (Flutter)

## Gambaran Singkat
Sebagai Flutter developer, kita sering fokus membuat UI yang menarik. Tapi UI juga harus **benar**:
- tampil sesuai harapan
- interaksi berjalan benar
- perubahan state memicu update UI

Karena widget adalah komponen UI paling kecil dan paling sering dilihat user, maka widget perlu diuji.

> Ilustrasi: `dos-f75db8f09239df0ff4e24b6219650b4c20240913111310.jpeg`

---

## 1) Apa itu Widget Testing?
**Widget testing** adalah teknik menguji widget secara mandiri (tanpa menjalankan seluruh aplikasi end-to-end).

Tujuannya:
- memastikan widget **berfungsi, berperilaku, dan berinteraksi** sesuai ekspektasi
- memverifikasi tampilan berjalan benar di level widget tree

Kenapa lebih menantang dari unit test?
- bukan hanya cek output fungsi
- tapi juga melibatkan **interaksi antar widget** (tap, input teks, gesture, rebuild UI)

---

## 2) Hal-hal yang bisa diuji dengan Widget Testing
Widget test bisa dipakai untuk:
- memeriksa tipe widget (`byType`)
- memastikan widget tampil (`findsOneWidget`, `findsWidgets`)
- menekan/tap widget (`tester.tap`)
- menemukan widget di halaman tertentu (`Finder`)
- menulis teks ke TextField (`tester.enterText`)
- membuat gesture (scroll/drag)
- mencari semantik (aksesibilitas)

Contoh kasus login:
- field email & password muncul
- validasi error muncul jika input salah
- tombol login styling sesuai
- tombol login merespon tap
- saat login tampil loading dan handle response dengan benar

---

# 3) Memulai Widget Testing

## 3.1 Lokasi & nama file (sama seperti unit test)
- file test di folder: `test/`
- nama file berakhiran: `_test.dart`

## 3.2 Dependency: `flutter_test`
Untuk widget test, gunakan package bawaan Flutter:

```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
````

---

# 4) Jenis Widget Testing di Flutter

Ada 3 jenis yang dibahas:

1. **Finder Test** (paling umum)
2. **Golden Test** (opsional, fokus visual snapshot)
3. **PaintPattern Test** (opsional, fokus custom painting)

---

# 5) Finder Test (yang paling sering dipakai)

## 5.1 Inti konsep

Finder test fokus pada:

* menemukan widget di widget tree
* memverifikasi widget (ada/tidak, teksnya benar, dsb.)
* mensimulasikan interaksi (tap, input, drag)

Bayangannya: seperti pengguna yang “mencari” widget dan berinteraksi,
tapi dilakukan otomatis.

---

## 5.2 Contoh: cek komponen saat pertama kali MyApp dibuka

```dart
void main() {
  testWidgets('Check every component on first look of MyApp',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(AppBar), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);
    expect(find.text('You have pushed the button this many times:'),
        findsOneWidget);
    expect(find.text('0'), findsOneWidget);
  });
}
```

### Komponen penting di contoh di atas

* `testWidgets()` = “test” versi widget
* `WidgetTester tester` = alat untuk:

    * render widget (`pumpWidget`)
    * interaksi (`tap`, `enterText`, dll)
* `find` = Finder untuk mencari widget
* `expect(..., matcher)` = verifikasi hasil pencarian
* `pumpWidget` = render widget ke widget tree test environment

---

## 5.3 Finder yang sering dipakai

* `find.byType(MyWidget)` → cari berdasarkan tipe widget
* `find.text("Halo")` → cari berdasarkan teks
* `find.byKey(Key("id"))` → cari berdasarkan key
* `find.byTooltip("...")`
* `find.bySemanticsLabel("...")`
* (dan lainnya)

---

## 5.4 Matcher yang sering dipakai

* `findsOneWidget` → harus ketemu tepat 1
* `findsNothing` → tidak boleh ada
* `findsWidgets` → ketemu lebih dari 1 (atau minimal 1, tergantung kasus)
* `findsNWidgets(n)` → ketemu tepat n

---

## 5.5 Contoh kegagalan (kriteria salah)

Kalau kamu mencari teks `"1"` padahal tampilan awal harusnya `"0"`,
maka test gagal karena Finder tidak menemukan widget itu.

> Contoh output gagal: `dos-2ed754ebdceb1acfd97f360543c0643420240913112022.png`

---

## 5.6 Interaksi: tap + tunggu frame update

Contoh:

1. render MyApp
2. tap FAB
3. `pump()` untuk menunggu rebuild
4. cek angka berubah jadi `"1"`

```dart
void main() {
  testWidgets('Check component on MyApp after FAB is clicked',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
  });
}
```

> Contoh output sukses: `dos-16e75fc11807690a4b2da80efe6f988c20240913112317.png`

### `pump()` vs `pumpAndSettle()`

* `pump()` → tunggu 1 frame / rebuild
* `pumpAndSettle()` → tunggu sampai **semua animasi selesai** dan UI stabil
  (bagus untuk animasi atau perubahan UI bertahap)

---

# 6) Golden Test (opsional)

## 6.1 Inti konsep

Golden test membandingkan tampilan widget saat ini dengan **gambar acuan** (snapshot) yang disebut **golden image**.

Tujuan:

* memastikan UI konsisten
* mendeteksi perubahan visual yang tidak diinginkan (hingga pixel)

Alur:

1. generate golden image pertama kali
2. run test untuk membandingkan UI saat ini vs golden image

---

## 6.2 Contoh Golden Test

```dart
void main() {
  testWidgets('Golden test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await expectLater(find.byType(MyApp), matchesGoldenFile('main.png'));
  });
}
```

Kenapa pakai `expectLater`?

* karena proses pencocokan golden bersifat async (Future)

---

## 6.3 Generate golden image

```bash
flutter test --update-goldens
```

Setelah itu, file `main.png` muncul di folder `test/`.

> Contoh folder berisi golden: `dos-210dc6fa21bd1c03caff2ea91be953a820240913111308.jpeg`

---

## 6.4 Error yang umum

### A) File golden tidak ada

Pesan seperti:

* “Could not compare against non-existent file”

> Contoh error: `dos-84f262be21b5972269dde6080e17f05420240913111308.jpeg`

### B) Ada perubahan UI (pixel mismatch)

Misal widget dihapus/berubah layout → “Pixel test failed”

> Contoh error: `dos-9bc0b3efa6de6c159fde426e41471e2120240913111308.jpeg`

Biasanya Flutter membuat folder `failures/` berisi:

* `*_isolatedDiff.png` → highlight area berbeda

    * `dos-03e1be03c0972e53cc7597219e833f4b20240913112706.png`
* `*_maskedDiff.png` → gabungan master & test image

    * `dos-2051fe84fd6c327368a7897257e6657a20240913111308.jpeg`
* `*_masterImage.png` → gambar acuan

    * `dos-f1f73213e68962180599b108a439376420240913111308.jpeg`
* `*_testImage.png` → gambar hasil test saat ini

    * `dos-ac0003693a913e724371d738d782139620240913111308.jpeg`

---

## 6.5 Plus & minus Golden Test

**Kelebihan**

* menjaga konsistensi UI
* debugging lebih mudah karena terlihat perbedaan visual
* menghemat waktu dibanding cek manual

**Kekurangan**

* maintenance golden image bisa merepotkan (kalau UI berubah memang sengaja)
* bisa berbeda antar perangkat (ketergantungan device)
* potensi false positive (beda kecil tapi test fail)
* snapshot menambah file di repo

---

# 7) PaintPattern Test (opsional)

## 7.1 Inti konsep

PaintPattern test fokus pada:

* memastikan widget me-render bentuk/pola grafis tertentu dengan benar
* cocok untuk `CustomPainter` atau dekorasi visual presisi (`BoxDecoration`)

Digunakan ketika UI visual harus sangat presisi dan ingin memverifikasi hasil paint.

---

## 7.2 Contoh CustomPainter

Widget punya:

* `CustomPaint` dengan `key: Key('my-painter')`
* painter menggambar rounded-rect biru radius 20

> Tampilan: `dos-a66b9b87072f0f7d83d63e625bc6251020240913112857.png`

## 7.3 Test PaintPattern

```dart
void main() {
  testWidgets("Check all property on MyPainter", (widgetTester) async {
    await widgetTester.pumpWidget(const MyApp());

    final customPaintFinder = find.byKey(const Key('my-painter'));

    expect(
      customPaintFinder,
      paints
        ..rrect(
          rrect: RRect.fromRectAndRadius(
            Rect.fromCircle(
              center: const Offset(0, 0),
              radius: 100,
            ),
            const Radius.circular(20),
          ),
          color: const Color(0xff2196f3),
        ),
    );
  });
}
```

> Output sukses: `dos-66947e4bc8a6040d483279745b2d681720240913112952.png`

`paints` bisa memeriksa banyak bentuk Canvas:

* line, rect, rrect, arc, dll.

---

# 8) Cheat Sheet Cepat (Biar gampang dipakai lagi)

## Pola umum widget test

1. `pumpWidget()` render widget
2. `find...` cari widget
3. `expect(..., matcher)` verifikasi
4. interaksi: `tap / enterText / drag`
5. `pump()` atau `pumpAndSettle()` untuk menunggu perubahan UI
6. verifikasi ulang

## Finder favorit

* `find.byType`
* `find.text`
* `find.byKey`

## Matcher favorit

* `findsOneWidget`
* `findsNothing`
* `findsNWidgets(n)`

## Golden command

* generate/update golden: `flutter test --update-goldens`
* run test: `flutter test`

---

```

Kalau materi selanjutnya adalah **Latihan: Widget Testing** (misal test halaman login / form / list), kirim saja — nanti aku ubah jadi modul latihan step-by-step seperti latihan unit testing (plus contoh `enterText`, `drag`, `pumpAndSettle`, dan penggunaan `Key` biar finder stabil).
```
