
# Material Design di Flutter (Versi Super Mudah + Pemula)

## 0) Inti Gampangnya
**Material Design** adalah “aturan + komponen siap pakai” buatan Google (sejak 2014)
untuk membuat tampilan aplikasi yang:
- rapi
- konsisten
- modern
- mudah digunakan

Di Flutter, Material Design sudah “siap” lewat:
```dart
import 'package:flutter/material.dart';
````

Dan biasanya aplikasi Material dimulai dari:

* **MaterialApp** (widget paling atas / root)

---

## 1) Kenapa Material Design Berguna?

Kalau kamu bikin UI tanpa panduan, hasilnya bisa:

* warna tidak konsisten
* tombol beda gaya tiap halaman
* layout terasa “acak”

Dengan Material Design, kamu dapat:

* **komponen standar** (button, app bar, card, dll)
* UI jadi **lebih cepat dibuat**
* mengurangi **kesalahan desain**
* tampilan terasa **modern & familiar** bagi pengguna

---

## 2) “Komponen Material Design” itu apa saja?

Material punya banyak komponen yang sudah dikelompokkan.

### A) Actions (buat melakukan aksi)

Contoh:

* Button (tombol)
* FloatingActionButton (FAB)
* IconButton
* SegmentedButton

➡️ Intinya: **untuk user menekan sesuatu**

---

### B) Communication (memberi info / pesan ke user)

Contoh:

* Badge (penanda angka kecil, misal notifikasi)
* LinearProgressIndicator (loading garis)
* SnackBar (pesan muncul di bawah)

➡️ Intinya: **aplikasi “ngomong” ke user**

---

### C) Containment (wadah untuk mengatur konten)

Contoh:

* AlertDialog
* BottomSheet
* Card
* Divider
* ListTile

➡️ Intinya: **membungkus & merapikan konten**

---

### D) Navigation (untuk berpindah bagian/halaman)

Contoh:

* AppBar
* NavigationBar
* NavigationDrawer
* NavigationRail
* TabBar

➡️ Intinya: **memandu user menjelajah aplikasi**

---

### E) Selection (memilih sesuatu)

Contoh:

* Checkbox, Radio, Switch
* Chip
* Slider
* DatePicker, TimePicker
* Menu

➡️ Intinya: **user memilih/mengatur nilai**

---

### F) Text Inputs (untuk memasukkan teks)

Contoh:

* TextField

➡️ Intinya: **user mengetik input**

---

## 3) Hubungannya dengan Flutter (yang sering kamu pakai)

Kalau kamu pakai widget seperti:

* AppBar
* ElevatedButton
* SnackBar
* Card
* TextField

Itu sebenarnya **komponen Material Design** versi Flutter.

Karena itu, banyak aplikasi Flutter terasa “langsung bagus” walau sederhana.

---

## 4) Material 3 (Material You) — Versi Material yang Lebih Baru

Material Design terus berkembang.
Mulai Google I/O 2021, Google memperkenalkan:

* **Material You / Material 3**

Ciri utamanya:

* lebih **personal**
* memberi ruang lebih besar untuk **kustomisasi warna/tema**
* tetap konsisten, tapi lebih modern dan fleksibel

---

## 5) Material 3 di Flutter (Default di Project Baru)

Mulai **Flutter 3.16**, project baru biasanya otomatis memakai **Material 3**.

Kuncinya ada di ThemeData:

* `useMaterial3: true`

Contoh:

```dart
MaterialApp(
  theme: ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
  ),
  initialRoute: '/',
  routes: {...},
);
```

### Kalau kamu ingin mematikan Material 3

Cukup ubah:

```dart
useMaterial3: false
```

---

# 6) Ringkasan Hafalan Cepat (Cheat Sheet)

## Material Design itu apa?

✅ “Sistem desain” + “komponen UI standar” dari Google.

## Di Flutter, Material Design aktif lewat:

* `material.dart`
* `MaterialApp`

## Material 3 itu apa?

✅ Versi terbaru Material Design yang lebih personal & modern.

## Cara memastikan Material 3 aktif:

* `ThemeData(useMaterial3: true)`

---

```
```
