
# Cupertino Design di Flutter (Versi Super Mudah + Pemula)

## 0) Inti Gampangnya
Flutter itu **multiplatform**.
Kalau kamu cuma pakai **Material Design**, pengguna iOS bisa merasa UI-nya “bukan rumahnya”.

Solusinya:
- pakai **Cupertino Design** → gaya UI khas iOS (sesuai Apple HIG)
- atau pakai **Adaptive Widget** → otomatis menyesuaikan Android vs iOS

---

## 1) Apa itu Cupertino?
**Cupertino** = kumpulan widget & gaya UI ala iOS yang disediakan Flutter.

Tujuannya:
- tampilan dan perilaku UI terasa seperti aplikasi bawaan Apple

Untuk memakainya:
```dart
import 'package:flutter/cupertino.dart';
````

---

# 2) Root App: MaterialApp vs CupertinoApp

## Material (biasanya Android-style)

* root widget: **MaterialApp**
* style mengikuti Material Design

## Cupertino (iOS-style)

* root widget: **CupertinoApp**
* style mengikuti Cupertino

Contoh bentuknya:

```dart
CupertinoApp(
  theme: CupertinoThemeData(...),
  initialRoute: '/',
  routes: {...},
);
```

> Jadi kalau ingin full iOS-style, biasanya kamu pakai `CupertinoApp`, bukan `MaterialApp`.

---

# 3) Widget Cupertino yang Sering Dipakai

## A) CupertinoPageScaffold (pengganti Scaffold)

Untuk layout dasar satu halaman ala iOS.

Mirip: `Scaffold` (Material)

Contoh:

```dart
CupertinoPageScaffold(
  backgroundColor: CupertinoColors.extraLightBackgroundGray,
  navigationBar: ...,
  child: ...,
);
```

---

## B) CupertinoNavigationBar (pengganti AppBar)

Navigation bar di atas ala iOS.

Mirip: `AppBar` (Material)

Parameter umum:

* `middle` (judul di tengah)
* `leading` (kiri)
* `trailing` (kanan)

---

## C) CupertinoButton (tombol ala iOS)

Mirip tombol Material (FilledButton/TextButton), tapi gaya iOS.

Punya 2 varian:

1. **tanpa background**

```dart
CupertinoButton(
  onPressed: () {},
  child: Text('CupertinoButton'),
);
```

2. **dengan background**

```dart
CupertinoButton.filled(
  onPressed: () {},
  child: Text('CupertinoButton.filled'),
);
```

---

## D) CupertinoListTile (mirip ListTile, gaya iOS)

Mirip list item seperti di Settings iOS, Notes, Reminders.

Parameter umum:

* `title`, `subtitle`
* `leading`, `trailing`
* `onTap`, `padding`, dll

---

## E) CupertinoActivityIndicator (loading ala iOS)

Mirip: `CircularProgressIndicator`

Contoh:

```dart
CupertinoActivityIndicator(
  radius: 20,
  color: CupertinoColors.activeBlue,
  animating: true,
);
```

---

# 4) Perbandingan Cepat: Cupertino vs Material

| Fungsi            | Cupertino                    | Material                    |
| ----------------- | ---------------------------- | --------------------------- |
| Halaman dasar     | `CupertinoPageScaffold`      | `Scaffold`                  |
| App bar / nav bar | `CupertinoNavigationBar`     | `AppBar`                    |
| Tombol            | `CupertinoButton`            | (Material buttons)          |
| Item list         | `CupertinoListTile`          | `ListTile`                  |
| Loading           | `CupertinoActivityIndicator` | `CircularProgressIndicator` |

✅ Intinya:

* fungsi mirip
* tampilan & perilaku menyesuaikan platform

---

# 5) Adaptive Widget (Satu Kode, Dua Tampilan)

## Apa itu `.adaptive()`?

Flutter punya beberapa widget dengan constructor:

* `.adaptive()`

Artinya:

* kalau di Android → tampil seperti **Material**
* kalau di iOS → tampil seperti **Cupertino**

Contoh widget adaptive yang tersedia:

* `Switch.adaptive()`
* `Checkbox.adaptive()`
* `Radio.adaptive()`
* `Slider.adaptive()`
* `CircularProgressIndicator.adaptive()`
* `AlertDialog.adaptive()`
* dll

✅ Cocok untuk:

* aplikasi yang ingin “cukup native” tanpa bikin dua UI total

---

# 6) Jadi, perlu bikin dua kode (Android & iOS) atau tidak?

Jawabannya: **iya dan tidak**.

## IYA (perlu dua kode)

Kalau kamu ingin UI yang:

* benar-benar mirip native Android
* dan benar-benar mirip native iOS (detailnya full)

Biasanya kamu akan bikin dua versi layout (atau banyak percabangan).

## TIDAK (cukup satu kode)

Kalau kamu:

* cukup pakai Material untuk semua platform, atau
* pakai `.adaptive()` untuk beberapa komponen penting

---

# 7) Cara Cek Platform (iOS atau bukan)

Kalau adaptive widget belum tersedia untuk kebutuhanmu,
kamu bisa pakai percabangan:

```dart
defaultTargetPlatform == TargetPlatform.iOS
  ? WidgetIOS()
  : WidgetAndroid();
```

Atau untuk contoh kecil:

```dart
defaultTargetPlatform == TargetPlatform.iOS
  ? Text('iOS')
  : Text('Android');
```

---

# 8) Ringkasan Hafalan Cepat (Cheat Sheet)

## Kapan pakai Cupertino?

* target utama pengguna iOS
* ingin UI terasa “native Apple”

## Kapan pakai Adaptive?

* ingin satu kode tapi tetap terasa beda di iOS vs Android
* tidak mau bikin dua layout penuh

## Kata kunci penting

* `CupertinoApp` (root iOS-style)
* `CupertinoPageScaffold` (halaman dasar)
* `CupertinoNavigationBar` (nav bar)
* `.adaptive()` (otomatis menyesuaikan platform)
* `defaultTargetPlatform` (cek iOS/Android)

---

## 9) Kesimpulan

Cupertino Design membuat aplikasi Flutter terasa “rumah” bagi pengguna iOS.
Kamu bisa:

* full Cupertino (CupertinoApp + widget Cupertino)
* atau campuran (Material + adaptive + cek platform)

Pilihan terbaik tergantung:

* target pengguna
* kebutuhan desain (seberapa “native” harus terlihat)

```
```
