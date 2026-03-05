
# Colors di Material 3 (Flutter) — Versi Super Mudah + Pemula

## 0) Inti Gampangnya
Warna itu penting karena:
- bikin aplikasi **enak dilihat**
- bikin teks **tetap terbaca**
- membantu membedakan elemen UI (tombol vs background, dll)
- membangun **identitas brand**

Material Design punya **color system** supaya warna aplikasi:
- serasi
- konsisten
- aman untuk keterbacaan

Di Material 3, ada 2 cara utama mengatur skema warna:
1. **Static color** (tetap)
2. **Dynamic color** (bisa berubah sesuai preferensi user)

---

# 1) Static Color (Warna Tetap)

## Apa itu?
**Static color** = skema warna ditentukan developer dan **tidak berubah-ubah**.
User memakai warna yang kamu tentukan saja.

✅ Cocok untuk:
- aplikasi yang ingin tampil **konsisten** sesuai brand
- aplikasi yang belum siap pakai dynamic color
- migrasi Material 2 → Material 3 tanpa banyak perubahan
- aplikasi untuk pengguna iOS (sering lebih menjaga konsistensi)

## Intinya
> Static = “warna brand kamu tetap sama untuk semua pengguna”.

---

# 2) Dynamic Color (Warna Bisa Berubah)

## Apa itu?
**Dynamic color** = aplikasi bisa menyesuaikan warna berdasarkan personalisasi user.
Jadi tiap orang **bisa punya tema berbeda**.

✅ Cocok untuk:
- aplikasi yang ingin memberi pengalaman **personal**
- aplikasi yang ingin warna mengikuti preferensi user

## Saran cara menerapkan (best practice)
1) desain dulu pakai **static color** (biar pemetaan warna rapi)  
2) setelah rapi, baru aktifkan **dynamic color**

Kenapa?
Karena dynamic itu berubah-ubah, jadi struktur warna harus benar dulu.

## 3 sumber warna dynamic (contoh)
Warna utama bisa digenerate dari:
1. **Wallpaper perangkat** (dianalisis → dipilih 1 warna utama)
2. **Konten aplikasi** (thumbnail/logo/gambar/preview video → dipilih 1 warna utama)
3. **Dipilih manual** oleh user dari opsi yang kamu sediakan

Setelah ada 1 warna utama,
Material akan “mengolah” jadi **palet lengkap** (berbagai nuansa & intensitas)
sesuai guideline Material.

---

# 3) Color Roles (Peran Warna)
Material tidak hanya punya “warna merah/biru”.
Material membagi warna berdasarkan **fungsi** (role) di UI.

Ini beberapa role penting yang wajib tahu:

## A) Primary
Untuk komponen paling menonjol / paling penting.
Contoh:
- FloatingActionButton
- tombol utama
- highlight penting

## B) Secondary
Untuk penekanan yang lebih ringan.
Contoh:
- chip filter
- elemen pendukung

## C) Tertiary
Untuk aksen kontras agar UI lebih seimbang.
Contoh:
- aksen pada komponen tertentu
- input field saat aktif (contoh kasus)

## D) Error
Untuk menunjukkan kondisi salah / gagal.
Contoh:
- validasi password salah
- form error

## E) Surface
Untuk background netral agar konten terlihat jelas.
Contoh:
- Card
- Sheet
- Dialog

## F) Outline
Untuk garis batas/border.
Contoh:
- border TextField saat non-aktif

### Cara cepat mengingat
- **Primary/Secondary/Tertiary** = warna aksen utama & pendukung
- **Surface** = “alas” netral (background komponen)
- **Outline** = garis/border
- **Error** = peringatan merah

---

# 4) Cara Pakai Color Scheme di Flutter

## A) Cara paling mudah: `fromSeed`
Cukup pilih 1 warna utama (seed).
Flutter/Material akan membuat color scheme lengkap.

```dart
MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
    // alternatif singkat:
    // colorSchemeSeed: Colors.indigo,
  ),
  initialRoute: '/',
  routes: {...},
);
````

✅ Enak untuk:

* cepat
* hasil warna biasanya sudah serasi

---

## B) Cara manual: bikin `ColorScheme` sendiri

Kalau ingin benar-benar sesuai brand,
kamu bisa isi role satu per satu:

```dart
MaterialApp(
  theme: ThemeData(
    colorScheme: lightColorScheme,
  ),
);
```

Lalu buat `lightColorScheme = ColorScheme(...)` dengan nilai detail.

✅ Cocok untuk:

* brand guideline ketat
* ingin kontrol penuh tiap role warna

---

# 5) Tool Bantu: Material Theme Builder

Karena bikin ColorScheme manual itu panjang,
Material menyediakan **Theme Builder**.

Ada 2 mode builder:

* **Dynamic** → untuk skema dinamis (berdasarkan wallpaper, dll)
* **Custom** → untuk skema statis (berdasarkan warna pilihan)

Dengan Custom Builder, kamu bisa:

* pilih core color (primary/secondary/tertiary/neutral)
* lihat preview (TextField, Chips, Button, Toggle, dll)
* otomatis dapat light + dark scheme
* export hasilnya ke file Dart untuk dipakai di Flutter

---

# 6) Ringkasan Hafalan Cepat (Cheat Sheet)

## Static vs Dynamic

* **Static**: warna tetap, semua user sama → kuat untuk brand
* **Dynamic**: warna bisa beda tiap user → terasa personal

## Color roles paling penting

* Primary = paling menonjol
* Secondary = pendukung
* Tertiary = aksen tambahan
* Error = error state
* Surface = background netral
* Outline = border/garis

## Cara pakai tercepat di Flutter

* `ColorScheme.fromSeed(seedColor: ...)`

---

## 7) Kesimpulan

Color system Material 3 membantu kamu bikin UI yang:

* serasi
* terbaca
* konsisten
* bisa tetap “brand banget” (static) atau lebih personal (dynamic)

Paling aman untuk mulai:

1. pakai `fromSeed` (static sederhana)
2. rapikan pemetaan warna
3. kalau perlu, lanjut ke dynamic atau custom ColorScheme

```
```
