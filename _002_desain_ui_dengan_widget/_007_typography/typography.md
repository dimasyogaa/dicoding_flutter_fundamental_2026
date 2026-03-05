
# Typography di Flutter (Material Design) — Versi Super Mudah + Pemula

## 0) Inti Gampangnya
**Tipografi (Typography)** = cara memilih dan menata huruf supaya:
- **mudah dibaca**
- **rapi**
- punya **hierarki** (mana judul, mana isi, mana catatan)
- memberi “kesan” (serius, elegan, santai, dll)

Kalau tipografi bagus:
- pengguna lebih nyaman membaca
- informasi tidak “ketuker” karena semuanya terlihat sama

---

## 1) Type Scale di Material Design (Kenapa Ada Banyak Jenis Teks?)
Material Design punya sistem bernama **type scale**.

Gampangnya:
- Material menyediakan **5 jenis teks utama**
- masing-masing punya **3 ukuran** (large, medium, small)

Jadi total ada:
> **5 × 3 = 15 gaya teks**

---

# 2) 5 Jenis Teks Utama (Wajib Hafal)

## A) Display (paling besar)
Untuk teks paling besar di layar.

Cocok untuk:
- angka besar
- judul super pendek
- headline yang benar-benar “hero”

Catatan:
- boleh pakai font ekspresif (handwritten / script), karena teksnya pendek

---

## B) Headline (besar, tapi di bawah Display)
Untuk teks yang:
- masih “menonjol”
- biasanya judul bagian
- cocok untuk layar kecil (tapi tetap tegas)

Catatan:
- font ekspresif boleh, tapi hati-hati spacing dan tinggi baris biar tetap terbaca

---

## C) Title (lebih kecil dari Headline)
Untuk teks pendek dengan penekanan sedang.

Cocok untuk:
- judul card
- judul section kecil
- nama menu

Catatan:
- jangan terlalu dekoratif (kalau terlalu “aneh” jadi susah dibaca)

---

## D) Body (untuk paragraf)
Untuk teks panjang yang lebih dari satu baris.

Cocok untuk:
- deskripsi
- artikel
- penjelasan panjang

Catatan:
- hindari font dekoratif untuk body, karena akan melelahkan mata

---

## E) Label (kecil, biasanya lebih tebal)
Untuk teks pendukung yang perlu cepat terbaca.

Cocok untuk:
- teks pada tombol
- chip
- label kecil/penanda

---

# 3) Large / Medium / Small (3 Ukuran untuk Tiap Jenis)
Setiap jenis punya 3 variasi:
- **Large**  → lebih besar
- **Medium** → sedang
- **Small**  → lebih kecil

Contoh kombinasi:
- `headlineLarge`, `headlineMedium`, `headlineSmall`
- `bodyLarge`, `bodyMedium`, `bodySmall`
- dst.

Total = **15 style**.

---

# 4) Cara Menerapkan Typography di Flutter

## A) Pakai `TextTheme` di `ThemeData`
Flutter menyediakan `TextTheme` untuk menampung semua style teks.

Kamu set di `MaterialApp` lewat:
- `theme: ThemeData(textTheme: ...)`

Contoh:
```dart
MaterialApp(
  theme: ThemeData(
    colorScheme: ...,
    textTheme: TextTheme(
      titleLarge: TextStyle(...),
      headlineMedium: TextStyle(...),
      bodySmall: TextStyle(...),
      // dst...
    ),
  ),
);
````

Lalu saat dipakai di widget:

```dart
Text(
  'Judul',
  style: Theme.of(context).textTheme.headlineMedium,
)
```

---

## B) `TextStyle` bisa diatur apa saja?

`TextStyle` punya banyak opsi, misalnya:

* `fontSize` (ukuran)
* `fontWeight` (ketebalan)
* `color` (warna)
* `letterSpacing` (jarak antar huruf)
* dll

---

# 5) “Gimana tahu ukuran yang bagus?”

Material punya guideline type scale.
Intinya: kamu bisa menjadikannya patokan agar ukuran teks:

* konsisten
* enak dibaca
* tidak terlalu besar/kecil

---

# 6) Lebih Praktis: Pakai `google_fonts`

Kalau kamu ingin cepat pakai font bagus tanpa ribet,
gunakan package **google_fonts**.

Keuntungannya:

* banyak pilihan font
* mudah menerapkan ke `TextTheme`

Contoh ide:

```dart
textTheme: GoogleFonts.latoTextTheme(defaultTheme.text *Theme),
```

> Intinya: `google_fonts` bisa “mengganti” set font untuk seluruh tema tulisan.

---

# 7) Pola Paling Enak untuk Pemula (Peta Penggunaan)

Kalau bingung mau pakai style yang mana, pakai peta ini:

* Judul besar halaman → `headlineMedium` / `headlineLarge`
* Subjudul → `headlineSmall` / `titleLarge`
* Judul card/section → `titleMedium` / `titleLarge`
* Isi paragraf → `bodyMedium`
* Kutipan/catatan kecil → `bodySmall`
* Teks tombol/label kecil → `labelMedium` / `labelSmall`

---

# 8) Ringkasan Hafalan Cepat (Cheat Sheet)

## 5 tipe utama

* Display (paling besar)
* Headline (judul besar)
* Title (judul sedang)
* Body (paragraf)
* Label (teks kecil untuk komponen)

## Total style

* 5 tipe × 3 ukuran (L/M/S) = **15**

## Cara pakai di Flutter

1. set `textTheme` di `ThemeData`
2. pakai via `Theme.of(context).textTheme...`

## Biar cepat dan rapi

* gunakan `google_fonts` untuk membangun text theme dengan font pilihan

---

## 9) Kesimpulan

Tipografi itu bukan sekadar “tulisan”.
Dengan type scale Material:

* kamu punya hierarki yang jelas
* UI terlihat profesional
* pengalaman membaca jauh lebih nyaman

Dan di Flutter, semua itu mudah karena sudah disiapkan lewat `TextTheme`.

```
```
