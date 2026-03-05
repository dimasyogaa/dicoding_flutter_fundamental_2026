

**Intinya:** `StatelessWidget` itu “tampilan yang tidak menyimpan perubahan dari dalam dirinya sendiri”.

Alur pada gambar:

1. **Constructor**

    * Dipanggil saat widget dibuat.
    * Biasanya untuk menerima data dari luar (misalnya `title`, `color`, dll).
    * Data ini **immutable** (tidak berubah) pada `StatelessWidget`.

2. **`build()`**

    * Flutter memanggil `build()` untuk “menggambar” UI.
    * `build()` bisa terpanggil **berulang kali** (misal parent-nya rebuild, ukuran layar berubah, theme berubah, dll).
    * Karena stateless, dia **tidak punya `setState()`**, jadi perubahan UI umumnya datang dari **input/parameter dari luar**.

> Analogi: `StatelessWidget` seperti **poster**. Poster bisa dicetak ulang (rebuild), tapi isi posternya tidak berubah sendiri kecuali kamu ganti file desainnya (data dari luar).

---

