
# Widget Lifecycle (Siklus Hidup Widget) — Versi Pemula

Seperti perjalanan hidup Bima (mulai sekolah, kuliah, sampai menghadapi tugas akhir), **widget di Flutter juga punya “perjalanan”**:  
muncul → aktif → berubah → lalu hilang dari layar.

Saat widget **muncul di layar**, ia ada di **widget tree**.  
Saat widget **tidak tampil lagi**, ia keluar dari widget tree dan dianggap selesai.

---

## 1) Ingat Lagi: Stateless vs Stateful

Flutter punya 2 tipe widget utama:

### ✅ StatelessWidget
- **statis**
- tidak menyimpan state yang berubah-ubah
- biasanya **build sekali** (kecuali parent memaksa rebuild)

> Kalau mau berubah, harus “dibangun ulang” dari luar (misal karena parent rebuild).

### ✅ StatefulWidget
- **dinamis**
- punya **state** yang bisa berubah
- ketika state berubah → UI bisa ikut berubah

> Inilah yang punya lifecycle lebih lengkap.

---

## 2) Lifecycle pada StatelessWidget (Simpel)

Karena stateless tidak punya state internal, siklusnya sederhana:
1. constructor dipanggil
2. `build()` dipanggil untuk menggambar UI
3. selesai (tetap begitu sampai widget dibuang atau dibangun ulang)

Intinya:
> StatelessWidget itu seperti “foto” — tampilannya tidak berubah sendiri.

---

## 3) Lifecycle pada StatefulWidget (Lebih Lengkap)

StatefulWidget punya 2 bagian:
- **Widget-nya** (class `StatefulWidget`) → “wadah”
- **State-nya** (class `State<...>`) → “otak” yang menyimpan data berubah-ubah

Karena ada state, lifecycle-nya lebih banyak.

---

## 4) Method Lifecycle yang Wajib Kamu Kenal

### 1) `createState()`
Dipanggil **saat StatefulWidget dibuat**, untuk membuat objek `State`.

```dart
class MyStatefulWidget extends StatefulWidget {
  const MyStatefulWidget({super.key});

  @override
  State<MyStatefulWidget> createState() => _MyStatefulWidgetState();
}
````

> Biasanya kamu jarang “ngapa-ngapain” di `createState()`. Flutter yang mengatur.

---

### 2) `initState()`

Method pertama di dalam `State` yang dipanggil **sekali saja**.

Dipakai untuk:

* inisialisasi variabel
* start timer
* subscribe stream
* panggil API (biasanya)
* inisialisasi controller (AnimationController, TextEditingController, dll)

```dart
@override
void initState() {
  super.initState();
  // inisialisasi awal
}
```

> Rule penting: **selalu panggil `super.initState()`**.

---

### 3) `didChangeDependencies()`

Dipanggil setelah `initState()`, dan bisa dipanggil lagi saat dependensi berubah.

Dipakai untuk kasus seperti:

* akses `InheritedWidget`
* perubahan dari `Theme`, `Localizations`, dll
* logic yang butuh `context` dan bisa berubah seiring dependensi

```dart
@override
void didChangeDependencies() {
  super.didChangeDependencies();
}
```

---

### 4) `build()`

Ini method yang paling sering kamu pakai.

Tugasnya:

* menyusun UI (widget tree)

`build()` akan dipanggil ulang ketika:

* `setState()` dipanggil
* parent rebuild
* dependensi tertentu berubah

```dart
@override
Widget build(BuildContext context) {
  return const Placeholder();
}
```

> Anggap `build()` itu seperti “menggambar ulang UI” berdasarkan state terbaru.

---

### 5) `setState()`

Ini bukan “lifecycle method murni”, tapi sangat terkait lifecycle.

Fungsinya:

* memberi tahu Flutter: “State berubah, tolong gambar ulang.”

```dart
setState(() {
  index = index + 1;
});
```

> Setelah `setState()`, Flutter akan memanggil `build()` lagi.

---

### 6) `didUpdateWidget(oldWidget)`

Dipanggil ketika widget “wadahnya” berubah dari parent, tapi State-nya masih dipakai.

Kasus umum:

* parent mengirim nilai baru lewat constructor ke child stateful

```dart
@override
void didUpdateWidget(covariant MyStatefulWidget oldWidget) {
  super.didUpdateWidget(oldWidget);
}
```

> Gunanya: membandingkan `oldWidget` vs `widget` (yang baru).

---

### 7) `deactivate()`

Dipanggil saat widget **sementara dilepas** dari widget tree.

Contoh umum:

* pindah halaman dengan `Navigator.push()` → halaman lama biasanya “tidak aktif”
* ketika balik lagi, widget bisa dipasang lagi

```dart
@override
void deactivate() {
  super.deactivate();
}
```

> Ini bukan akhir. Bisa saja widget balik aktif lagi.

---

### 8) `dispose()`

Dipanggil saat widget benar-benar **selesai** dan akan dihapus permanen dari widget tree.

Dipakai untuk “bersih-bersih”:

* `TextEditingController.dispose()`
* `AnimationController.dispose()`
* cancel timer
* unsubscribe stream
* stop listener

```dart
@override
void dispose() {
  // bersih-bersih resource
  super.dispose();
}
```

> Rule penting: **jangan lupa `super.dispose()`** (biasanya di paling akhir).

---

### 9) `reassemble()`

Khusus saat **hot reload** (biasanya untuk development).

Dipakai kalau kamu butuh menjalankan ulang logic saat hot reload.

```dart
@override
void reassemble() {
  super.reassemble();
}
```

---

## 5) Alur Umum Lifecycle StatefulWidget (Yang Paling Sering Terjadi)

Urutan paling umum:

1. constructor `StatefulWidget`
2. `createState()`
3. `initState()`
4. `didChangeDependencies()`
5. `build()`
6. (jika state berubah) `setState()` → kembali ke `build()`
7. (jika parent kirim properti baru) `didUpdateWidget()` → `build()`
8. (saat widget hilang) `deactivate()`
9. (saat benar-benar selesai) `dispose()`

---

## 6) BuildContext dan `mounted` (Poin Penting Pemula)

### Apa itu BuildContext?

`context` adalah objek yang menunjukkan posisi widget di widget tree.
Dengan `context`, widget bisa:

* akses theme: `Theme.of(context)`
* akses ukuran layar: `MediaQuery.of(context)`
* akses navigator: `Navigator.of(context)`
* akses inherited widget/provider

### Apa itu `mounted`?

`mounted` adalah tanda apakah state masih “hidup” (masih terpasang di widget tree).

* `mounted == true` → widget masih aktif
* `mounted == false` → widget sudah dibuang (jangan update UI lagi)

Biasanya penting ketika:

* habis `await` (API call)
* lalu mau `setState()`

Contoh aman:

```dart
final result = await fetchData();
if (!mounted) return;
setState(() {
  data = result;
});
```

---

## Ringkasan Super Cepat

* **Stateless**: simpel, biasanya hanya `build()`.
* **Stateful**: punya state, lifecycle lengkap.
* `initState()` → tempat inisialisasi.
* `setState()` → memicu `build()` ulang.
* `dispose()` → tempat bersih-bersih resource.
* `context` melekat selama widget hidup.
* `mounted` membantu cek widget masih hidup sebelum update UI.

---

```

Kalau kamu mau, aku bisa bikin **contoh mini** yang menunjukkan urutan lifecycle secara nyata (pakai `print()` di tiap method) biar kamu bisa lihat log-nya saat hot reload, pindah halaman, dan saat state berubah.
```
