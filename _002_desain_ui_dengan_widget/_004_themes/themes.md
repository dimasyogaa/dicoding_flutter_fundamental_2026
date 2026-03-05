
# Themes di Flutter (Versi Super Mudah + Pemula)

## 0) Inti Gampangnya
Banyak aplikasi Android/web terlihat mirip karena sama-sama pakai Material Design.

Supaya aplikasi tetap:
- **unik** (sesuai brand),
- tapi tetap **rapi** dan **konsisten**,

Google mengenalkan **Material Theming**.

Di Flutter, “theming” itu artinya:
> kita mengatur gaya aplikasi dari satu tempat, lalu otomatis dipakai di seluruh aplikasi.

---

## 1) Dua Bagian Theming yang Dibahas
Di materi ini fokusnya 2 hal utama:

1. **Warna (Color)**
2. **Tipografi (Typography / gaya tulisan)**

Keduanya sangat berpengaruh ke “rasa” UI:
- warna → identitas brand & suasana
- tipografi → kenyamanan membaca & kesan profesional

---

# 2) Theming Warna (Color Scheme)

## A) Material 3 sudah default
Di Flutter versi baru, Material 3 umumnya sudah aktif secara default.
Jadi kamu sering **tidak perlu** menulis `useMaterial3: true`.

Yang penting: set **colorScheme**.

## B) Cara paling mudah: pakai `fromSeed`
Kamu cukup pilih 1 warna “bibit” (seed color),
Flutter akan membuat kombinasi warna turunan yang cocok.

Contoh:
```dart
MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
  ),
  initialRoute: '/',
  routes: {...},
);
````

✅ Hasilnya:

* tombol, app bar, komponen lain akan otomatis ikut skema warna yang selaras

---

# 3) Theming Tipografi (Text Theme)

## Kenapa tipografi penting?

Teks bukan sekadar “isi informasi”.
Kalau tipografi bagus:

* lebih enak dibaca
* hierarki informasi jelas (judul vs isi)
* UI terasa lebih rapi & serius

## Cara mengatur tipografi

Set di `ThemeData` lewat `textTheme`, lalu isi gaya untuk jenis teks tertentu.

Contoh:

```dart
MaterialApp(
  theme: ThemeData(
    colorScheme: ...,
    textTheme: const TextTheme(
      titleLarge: TextStyle(...),
      headlineMedium: TextStyle(...),
      bodySmall: TextStyle(...),
    ),
  ),
);
```

> Intinya: kamu atur “gaya standar” untuk judul, headline, body, dll.

---

# 4) Kenapa Theming enak dipakai?

Karena `ThemeData` akan **diwariskan** ke seluruh widget di aplikasi.

✅ Artinya:

* kamu tidak perlu set warna/font satu-satu di setiap widget
* tampilan jadi konsisten
* perubahan jadi cepat (ubah di theme, semua ikut)

---

# 5) Light Mode & Dark Mode

## A) Theme (mode terang)

Parameter:

* `theme: ThemeData(...)`

## B) Dark theme (mode gelap)

Tambahkan:

* `darkTheme: ThemeData(...)`

Contoh:

```dart
MaterialApp(
  theme: ThemeData(...),      // terang
  darkTheme: ThemeData(...),  // gelap
);
```

---

# 6) Mengatur Mode Tema: `themeMode`

Flutter menyediakan 3 pilihan:

* `ThemeMode.light`  → paksa selalu terang
* `ThemeMode.dark`   → paksa selalu gelap
* `ThemeMode.system` → ikut tema perangkat (paling umum)

Contoh:

```dart
MaterialApp(
  theme: ThemeData(...),
  darkTheme: ThemeData(...),
  themeMode: ThemeMode.system,
);
```

✅ Ini bikin aplikasi kamu adaptif:

* user pakai dark mode di HP → aplikasi ikut gelap
* user pakai light mode → aplikasi ikut terang

---

# 7) Ringkasan Hafalan Cepat (Cheat Sheet)

## Theming = atur sekali, dipakai semua

* pusatnya di: **ThemeData**

## Dua fokus utama

* **ColorScheme** (warna)
* **TextTheme** (tipografi)

## Mode tema

* `theme` = terang
* `darkTheme` = gelap
* `themeMode` = pilih: light / dark / system

## Cara termudah bikin warna bagus

* `ColorScheme.fromSeed(seedColor: ...)`

---

## 8) Kesimpulan

Dengan theming:

* aplikasi tidak “generik” walau pakai Material
* UI lebih konsisten
* mudah dukung light/dark mode
* perubahan desain jadi cepat dan terpusat

```
```
