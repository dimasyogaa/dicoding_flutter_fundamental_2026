
# LAB Flutter: Memahami `didUpdateWidget()` (Pemula & Awam)

> Target lab ini: kamu **paham**, **tahu kapan dipanggil**, dan **bisa menghafal** fungsi `didUpdateWidget()` dengan contoh yang **super sederhana**.

---

## 1) Gambaran super singkat (biar nempel di kepala)

### `didUpdateWidget()` itu apa?
`didUpdateWidget()` adalah “alarm” di `State` yang berbunyi ketika:

✅ **Widget yang sama (StatefulWidget yang sama) menerima data/parameter baru dari parent**  
❌ BUKAN saat `setState()` di dalam widget itu sendiri  
❌ BUKAN saat pertama kali dibuat (itu `initState()`)

### Kalimat hafalan (1 baris)
**“Parent ganti props → child rebuild → State child dipanggil `didUpdateWidget()`.”**

---

## 2) Kapan `didUpdateWidget()` dipanggil?

Bayangkan Parent itu seperti “bos” yang ngasih perintah ke Child.

- Parent mengirim **props** (misalnya `title`, `color`, `count`, dll) ke Child.
- Saat props berubah, Flutter:
  1. Membuat **widget baru** (objek widget baru)
  2. Tetapi **State lama tetap dipakai** (karena masih widget yang sama)
  3. Lalu Flutter memanggil: `didUpdateWidget(oldWidget)`

### Urutan mudah dihafal
1. `initState()` → **sekali** saat pertama kali dibuat  
2. `build()` → **sering**  
3. `didUpdateWidget()` → saat **props dari parent berubah** (State tetap)

---

## 3) Tujuan eksperimen lab
Kita akan buat:
- **Parent** punya tombol “Ganti Teks”
- **Child** menerima `label` dari parent
- Saat parent mengubah `label`, child akan:
  - Menangkap perubahan di `didUpdateWidget()`
  - Menyimpan “riwayat perubahan” ke sebuah list
  - Menampilkan hasilnya di UI

Dengan begini kamu “lihat” cara kerja `didUpdateWidget()` secara nyata.

---

## 4) Kode paling sederhana (copy-paste)

> Buat project Flutter lalu ganti `lib/main.dart` dengan ini.

```dart
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LabDidUpdateWidgetPage(),
    );
  }
}

class LabDidUpdateWidgetPage extends StatefulWidget {
  const LabDidUpdateWidgetPage({super.key});

  @override
  State<LabDidUpdateWidgetPage> createState() => _LabDidUpdateWidgetPageState();
}

class _LabDidUpdateWidgetPageState extends State<LabDidUpdateWidgetPage> {
  String labelFromParent = "Halo";

  void gantiLabel() {
    setState(() {
      labelFromParent = (labelFromParent == "Halo") ? "Selamat Datang" : "Halo";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("LAB didUpdateWidget()")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Parent mengirim data ke Child:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("labelFromParent = \"$labelFromParent\""),
            const SizedBox(height: 16),

            // Child menerima props `label`
            ChildBox(label: labelFromParent),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: gantiLabel,
              child: const Text("Ganti Teks (Parent)"),
            ),
          ],
        ),
      ),
    );
  }
}

class ChildBox extends StatefulWidget {
  final String label;

  const ChildBox({super.key, required this.label});

  @override
  State<ChildBox> createState() => _ChildBoxState();
}

class _ChildBoxState extends State<ChildBox> {
  final List<String> history = [];

  @override
  void initState() {
    super.initState();
    history.add("initState: label awal = \"${widget.label}\"");
  }

  @override
  void didUpdateWidget(covariant ChildBox oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Ini inti lab: cek apakah props dari parent berubah
    if (oldWidget.label != widget.label) {
      history.add(
        "didUpdateWidget: \"${oldWidget.label}\" -> \"${widget.label}\"",
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "ChildBox (StatefulWidget)",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text("widget.label sekarang = \"${widget.label}\""),
          const SizedBox(height: 12),
          const Text("Riwayat (history):"),
          const SizedBox(height: 6),
          ...history.map((e) => Text("• $e")),
        ],
      ),
    );
  }
}
````

---

## 5) Output UI yang akan kamu lihat (bayangan render)

Saat pertama run:

* Parent menampilkan:

    * `labelFromParent = "Halo"`
* Child menampilkan:

    * `widget.label sekarang = "Halo"`
    * History:

        * `initState: label awal = "Halo"`

Setelah kamu tekan tombol **“Ganti Teks (Parent)”** sekali:

* Parent berubah jadi:

    * `labelFromParent = "Selamat Datang"`
* Child:

    * `widget.label sekarang = "Selamat Datang"`
    * History bertambah:

        * `didUpdateWidget: "Halo" -> "Selamat Datang"`

Tekan lagi, balik ke `"Halo"`, history nambah lagi.

> Jadi kamu melihat: **setiap props berubah dari parent → `didUpdateWidget()` menambahkan catatan**.

---

## 6) Cara menghafal cepat: “3 Kata Kunci”

✅ **Parent** mengubah data
✅ **Props** dikirim ulang
✅ **Update** ditangkap `didUpdateWidget()`

Kalimat hafalan:
**“Update props dari parent → didUpdateWidget() kebagian tugas.”**

---

## 7) Kesalahan pemula yang sering terjadi

### Salah paham 1: “didUpdateWidget dipanggil kalau setState()”

Tidak selalu.

* `setState()` di **parent** yang mengubah props child → biasanya memicu `didUpdateWidget()`
* `setState()` di **child** (tanpa props berubah) → biasanya **tidak** memicu `didUpdateWidget()`

### Salah paham 2: “dipakai untuk pertama kali”

Untuk pertama kali itu:

* `initState()`

---

## 8) Latihan kecil (biar makin nempel)

1. Ubah contoh agar parent mengirim **angka** (misal `count`) bukan teks.
2. Di `didUpdateWidget()`, kalau angka naik, tambahkan history “naik”, kalau turun “turun”.
3. Tambah tombol di parent: “+” dan “-”.

---

## 9) Ringkasan 20 detik

* `initState()` = pertama kali dibuat
* `build()` = menggambar UI
* `didUpdateWidget()` = **props dari parent berubah**, State lama tetap dipakai

Satu kalimat:
**“didUpdateWidget dipanggil saat widget baru datang dengan props baru, tapi State-nya masih State lama.”**

```
```
