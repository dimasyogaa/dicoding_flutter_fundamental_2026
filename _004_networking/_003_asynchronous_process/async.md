
## Kenapa perlu async?

Kalau kamu menjalankan proses lama (mis. ambil data internet) **di UI thread**, UI bisa **freeze / hang** karena thread yang sama juga dipakai untuk gambar ulang tampilan.

Dua aturan penting:

1. **Jangan blok UI thread** untuk kerja yang lama.
2. **Jangan akses widget/UI dari “pekerjaan background”** (di Flutter, UI tetap dibangun di UI thread).

---

## Dart “async” itu apa sih?

Di Dart, async yang umum kamu pakai (`Future`, `async`, `await`) itu **bukan bikin thread baru**.
Dia pakai **event loop**: pekerjaan yang “nunggu” (I/O) ditaruh antrean, UI tetap bisa jalan.

### Makanya:

* **I/O-bound** (HTTP, file, database) → cocok pakai `Future/async/await` (biasanya tidak nge-freeze).
* **CPU-bound** (hitung berat, decode JSON super besar, kompresi, image processing) → `async/await` **tidak cukup**, perlu **Isolate/compute**.

---

## Bedanya synchronous vs asynchronous (versi kode)

### 1) Synchronous (berpotensi ngeblok)

```dart
void onPressed() {
  final result = doHeavyWorkSync(); // lama
  setState(() => text = result);    // UI baru update setelah selesai
}
```

### 2) Asynchronous untuk I/O (UI tetap responsif)

```dart
Future<void> onPressed() async {
  setState(() => loading = true);

  final data = await fetchUsers(); // HTTP, nunggu jaringan
  setState(() {
    loading = false;
    users = data;
  });
}
```

---

## `Future`, `async`, `await` dalam 30 detik

* **Future<T>** = “janji” bahwa nilai `T` akan ada **nanti**.
* **async** = fungsi boleh pakai `await` dan otomatis return `Future`.
* **await** = “pause” eksekusi fungsi async sampai Future selesai, **tanpa ngeblok thread** untuk kasus I/O.

Contoh:

```dart
Future<int> getNumber() async {
  await Future.delayed(const Duration(seconds: 1));
  return 10;
}
```

---

## Callback itu apa?

Callback = fungsi yang dikirim sebagai argumen untuk dijalankan saat event terjadi.

```dart
TextButton(
  onPressed: () {
    // ini callback
  },
  child: const Text('Click'),
);
```

---

## Kapan async masih bisa bikin UI terasa berat?

Kalau kamu melakukan **CPU-bound** di UI thread, meskipun kamu bungkus `async`, tetap berat karena CPU kerja keras di thread yang sama.

Contoh yang sering kejadian:

* parsing JSON super besar langsung di UI thread
* loop jutaan iterasi

Solusi: **Isolate / compute**

```dart
import 'package:flutter/foundation.dart';

final parsed = await compute(parseJson, rawJsonString);

Map<String, dynamic> parseJson(String s) => jsonDecode(s);
```

---

Kalau kamu mau, kirim contoh kasusmu (mis. “ambil API + parsing JSON + tampilkan list”), nanti aku bikinin contoh implementasi Flutter yang **benar-benar non-freeze** (loading state, error handling, dan best practice `FutureBuilder` vs `initState`).
