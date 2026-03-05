Gambar ini meringkas lifecycle `StatefulWidget` dan menunjukkan kapan UI akan rebuild.

### Alur utama (atas ke bawah)

1. **Constructor**
2. **`createdState()`** *(maksudnya konsep `createState()`)*

    * Membuat objek `State`.
3. **`initState()`**
4. **`didChangeDependencies()`**
5. Masuk status **(dirty)**

    * Artinya: “UI perlu dibangun ulang (perlu `build()`).”
6. **`build()`**
7. Masuk status **(clean)**

    * Artinya: “UI sudah up-to-date.”
8. **`dispose()`**
9. **(defunc)**

    * State sudah mati, tidak boleh dipakai lagi.

### Dua jalur yang bikin rebuild (loop)

* **`setState()` → membuat (dirty) lagi**

    * Saat kamu memanggil `setState(() { ... })`, Flutter menandai State sebagai **butuh rebuild**, lalu `build()` dipanggil lagi.
    * `setState` tidak langsung “mengubah UI”, tapi **meminta Flutter menggambar ulang**.

* **`didUpdateWidget()` → membuat (dirty) lagi**

    * Dipanggil ketika **parent rebuild** dan mengirim **widget baru** dengan tipe yang sama, tapi parameter berbeda.
    * Cocok untuk merespons perubahan input dari parent (misal sebelumnya `userId=1`, sekarang `userId=2`).

### Makna “dirty” vs “clean”

* **dirty**: ada perubahan/permintaan rebuild → `build()` akan dipanggil.
* **clean**: tidak ada perubahan → `build()` tidak perlu dipanggil lagi sampai ada pemicu.

---

## Ringkasnya: kapan pakai Stateless vs Stateful?

* **StatelessWidget**: UI “pasif”, hanya tampil berdasarkan data dari luar (teks, layout, icon, card).
* **StatefulWidget**: UI perlu berubah karena aksi user / proses (counter, form input, loading, toggle, animasi sederhana, hasil API).

Kalau kamu mau, aku bisa bikin contoh kode kecil yang menunjukkan kapan `initState`, `didUpdateWidget`, `setState`, dan `dispose` kepanggil (biar kebayang urutannya).