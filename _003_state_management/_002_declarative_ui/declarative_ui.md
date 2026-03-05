
# Declarative UI di Flutter (Versi Super Mudah + Pemula)

## 0) Inti Gampangnya
Flutter memakai **Declarative UI**.

Artinya:
> Kamu tidak “mengubah UI langsung”.
> Kamu **mengubah state (data)**, lalu UI otomatis “mengikuti” state terbaru.

Ini berbeda dengan **Imperative UI** (misalnya Android XML / iOS UIKit) yang sering memakai cara:
- “ubah teks ini sekarang”
- “sembunyikan tombol itu”
- “ganti warna ini”

---

# 1) Imperative vs Declarative (Analogi Otak Biar Nempel)

## Kasus: angka 1–5 mau dikali 2

### A) Imperative = langkah demi langkah
Kamu harus menjelaskan prosesnya detail:
1. siapkan daftar angka
2. loop satu-satu
3. kali 2
4. simpan hasil
5. selesai

Contoh gaya imperative:
```dart
List<num> numbers = [1,2,3,4,5];
List<num> doubledNumbers = [];

for (int i = 0; i < numbers.length; i++) {
  doubledNumbers.add(numbers[i] * 2);
}
````

✅ Ciri imperative:

* fokus ke **HOW (bagaimana langkahnya)**
* kalau ada langkah yang lupa → hasil bisa salah

---

### B) Declarative = fokus ke hasil yang diinginkan

Kamu cukup bilang:

> “Buat daftar baru yang isinya setiap angka dikali 2.”

Contoh gaya declarative:

```dart
List<num> numbers = [1,2,3,4,5];
List<num> doubledNumbers = numbers.map((n) => n * 2).toList();
```

✅ Ciri declarative:

* fokus ke **WHAT (mau hasil apa)**
* lebih ringkas dan jelas tujuannya

---

# 2) Declarative UI di Flutter: Cara Berpikir Baru

## Hal penting:

Di Flutter kamu tidak melakukan:

* `widget.setText("...")`
* “ubah UI langsung”

Karena widget (terutama `StatelessWidget`) itu **immutable**:

> widget yang sudah dibuat tidak “diutak-atik”.

### Jadi gimana cara UI berubah?

✅ UI berubah lewat **state**.

Alur paling gampang:

1. **state berubah**
2. Flutter menjalankan `build()` lagi
3. Flutter menggambar UI baru yang sesuai state terbaru

> “UI adalah gambaran dari state saat ini.”

---

# 3) Kenapa Flutter Tidak Pakai Cara Imperative untuk UI?

Kalau UI diubah secara imperative, biasanya pola pikirnya:

* simpan widget lama dalam variabel
* kalau ada interaksi, ganti variabel itu jadi widget baru

Contoh “gaya imperative” (analogi):

```dart
var textWidget = Text('Initial Text');
if (userInteracts) {
  textWidget = Text('Updated Text');
}
```

Masalah pendekatan ini:

* cepat jadi rumit saat UI besar
* rawan tidak konsisten (ada bagian UI lupa di-update)
* sulit menjaga “satu sumber kebenaran”

---

# 4) Contoh Gaya Declarative di Flutter

Kamu cukup buat widget yang **mendeskripsikan** UI berdasarkan data.

Contoh:

```dart
class MyWidget extends StatelessWidget {
  final String text;

  MyWidget(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text);
  }
}
```

Di sini:

* UI tergantung pada `text`
* kalau `text` berubah (state berubah),
  Flutter akan membangun ulang widget dengan nilai terbaru

---

# 5) Keuntungan Declarative UI (Yang Paling Kerasa)

1. **Kode lebih pendek & bersih**
2. **Lebih mudah dikembangkan** (karena fokus “hasil UI”)
3. **State lebih mudah diatur** (karena UI mengikuti state)
4. **Reusable** (komponen UI mudah dipakai ulang)
5. **Single Source of Truth**

    * hanya ada **1 sumber data**
    * UI jadi lebih konsisten (tidak beda-beda antar layar)

---

# 6) Ringkasan Hafalan Cepat (Cheat Sheet)

## Imperative UI

* fokus: **HOW**
* ubah UI langsung
* langkah detail

## Declarative UI (Flutter)

* fokus: **WHAT**
* UI = “hasil” dari state
* ubah state → UI ikut berubah

## Kalimat kunci Flutter

> **Kalau state berubah, UI ikut berubah.**

---

## 7) Penutup

Sekarang kamu sudah paham:

* Declarative UI bukan sekadar “kode lebih singkat”
* tapi cara berpikirnya berbeda: **state adalah pusat**

Pertanyaan berikutnya yang penting:

> Kalau satu state dipakai di banyak tempat, gimana cara ngaturnya biar rapi?

Itulah alasan kita belajar **state management** lebih dalam.

```
```
