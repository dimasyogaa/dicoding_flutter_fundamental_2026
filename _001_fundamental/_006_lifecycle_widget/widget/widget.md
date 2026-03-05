

Gambar ini menjelaskan “siapa memanggil siapa” ketika `StatefulWidget` hidup dari awal sampai selesai.

### Siapa saja aktornya?

* **Framework**: “mesin” Flutter yang mengatur kapan membuat, membangun, dan menghancurkan widget.
* **`MyStatefulWidget`**: objek widget-nya (konfigurasi/parameter, sifatnya **immutable**).
* **`StatefulWidgetState`**: objek **State** yang menyimpan data yang bisa berubah (misal counter, hasil API, loading, dsb).
* **State Status & Context**:

    * **State** punya fase: `created` → `initialized` → `ready` → `defunc`
    * **Context** jadi `mounted` saat State sudah “nempel” di widget tree (artinya aman untuk interaksi dengan tree).

### Urutan langkah pada gambar

1. **`constructor()` (Widget)**

    * Widget dibuat (menerima parameter).

2. **`createState()`**

    * Karena ini `StatefulWidget`, Flutter meminta widget membuat objek `State`.

3. **`constructor()` (State)**

    * Objek `State` dibuat.

4. **`initState()`** → `super.initState()`

    * Dipanggil **sekali** saat State pertama kali hidup.
    * Tempat cocok untuk:

        * inisialisasi awal,
        * mulai request data,
        * set listener (misal `ScrollController`, `TextEditingController`).

5. **`didChangeDependencies()`** → `super.didChangeDependencies()`

    * Dipanggil setelah `initState()` dan bisa dipanggil lagi kalau dependensi berubah.
    * Cocok untuk hal yang tergantung pada **InheritedWidget** (contoh: `Theme`, `MediaQuery`, Provider/Inherited).

6. **`build(context)`**

    * Menghasilkan UI yang ditampilkan.
    * Bisa terpanggil berkali-kali.

7. **`dispose()`** → `super.dispose()`

    * Dipanggil saat widget dihapus dari tree.
    * Tempat wajib untuk:

        * `controller.dispose()`,
        * remove listener,
        * tutup stream/subscription.

> Poin penting: **Widget itu “konfigurasi”, State itu “data yang berubah”**. Framework yang mengatur siklus hidupnya.

