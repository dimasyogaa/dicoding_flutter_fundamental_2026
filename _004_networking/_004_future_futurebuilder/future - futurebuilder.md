## Future itu apa?

`Future<T>` = objek yang akan menghasilkan nilai `T` **di masa depan** (atau error).
Dipakai untuk **I/O-bound**: HTTP, baca file, database, dll.

Contoh:

```dart
Future<bool> myTypedFuture() async {
  await Future.delayed(const Duration(seconds: 1));
  return true;
}
```

## Menjalankan Future: `await` vs `.then()`

Keduanya valid.

### Pakai `await` (paling enak dibaca)

```dart
onPressed: () async {
  try {
    final v = await myTypedFuture();
    debugPrint('$v');
  } catch (e) {
    debugPrint('error: $e');
  }
}
```

### Pakai `.then()` + `.catchError()`

```dart
myTypedFuture()
  .then((v) => debugPrint('$v'))
  .catchError((e) => debugPrint('error: $e'));
```

> Catatan: `onError:` di `then` menangani error dari Future itu sendiri.
> `catchError` bisa menangani error dari rantai berikutnya (mis. error di dalam `then`).

---

## FutureBuilder itu apa?

`FutureBuilder<T>` = widget yang **membangun UI berdasarkan status Future** (loading, sukses, error).

Pola paling umum:

* **loading** → `CircularProgressIndicator`
* **error** → teks/pesan error
* **data** → tampilkan hasil

Contoh minimal yang rapi:

```dart
FutureBuilder<bool>(
  future: _futureFunc,
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const CircularProgressIndicator();
    }
    if (snapshot.hasError) {
      return Text('Error: ${snapshot.error}');
    }
    if (!snapshot.hasData) {
      return const Text('No data');
    }
    return Text('Data: ${snapshot.data}');
  },
)
```

---

## Best practice yang wajib: jangan bikin Future di dalam `build()`

Kalau kamu tulis begini:

```dart
FutureBuilder(
  future: myTypedFuture(), // ❌ dibuat ulang tiap rebuild
  ...
)
```

setiap `setState()` / rebuild akan memanggil Future lagi (request dobel, loading balik lagi, dll).

✅ Solusinya: simpan Future sekali (di field / `initState`)

```dart
class _MyHomeScreenState extends State<MyHomeScreen> {
  late final Future<bool> _futureFunc;

  @override
  void initState() {
    super.initState();
    _futureFunc = myTypedFuture();
  }

  Future<bool> myTypedFuture() async {
    return Future.delayed(const Duration(seconds: 1), () => true);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _futureFunc,
      builder: ...
    );
  }
}
```

---

## Kapan `ConnectionState.active` dipakai?

Hampir **nggak kepakai** di `FutureBuilder`. Itu lebih relevan untuk `StreamBuilder` (karena stream bisa terus mengalir).
Di `FutureBuilder`, biasanya cukup:

* `waiting` → loading
* `done` → sukses/error

---

## Pola “Refresh” (jalankan Future lagi saat user pull/klik)

Kamu bisa set ulang Future:

```dart
void _reload() {
  setState(() {
    _futureFunc = myTypedFuture(); // kalau variabelnya bukan final
  });
}
```

Kalau mau tetap `late final`, ya buat field biasa:

```dart
late Future<bool> _futureFunc;
```

---

Kalau kamu lanjut ke materi HTTP (mis. reqres.in), aku bisa bikinin contoh lengkap:

* fetch data user
* parsing model
* tampilkan list pakai `FutureBuilder<List<User>>`
* handle loading/error/empty + tombol refresh.
