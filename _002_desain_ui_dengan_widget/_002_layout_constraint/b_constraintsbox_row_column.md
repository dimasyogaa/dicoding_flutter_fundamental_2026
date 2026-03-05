
# Layout Constraints: ConstrainedBox, Row, dan Column (Versi Super Mudah + Pemula)

## 0) Inti Gampangnya
Kalau kamu ingin **mengatur ukuran widget dengan lebih “patuh aturan”**, Flutter punya alat penting:
- **ConstrainedBox** → memberi batas ukuran min/max
- **Expanded** → memaksa child mengisi ruang kosong
- **Flexible** → memberi ruang, tapi lebih “longgar” daripada Expanded
- **Row/Column** → menyusun widget, tapi bisa bikin overflow kalau tidak dibatasi

---

# 1) ConstrainedBox (Mengunci ukuran min/max)

## A) Apa itu ConstrainedBox?
**ConstrainedBox** = widget yang memberi “pagar ukuran” untuk child.
Kamu bisa menentukan:
- minimal lebar/tinggi
- maksimal lebar/tinggi

Format dasarnya:
```dart
ConstrainedBox(
  constraints: const BoxConstraints(
    // minWidth, maxWidth, minHeight, maxHeight
  ),
  child: ...,
)
````

> BoxConstraints itu “tambahan” aturan.
> Tapi tetap: constraints dari parent tetap berpengaruh.

---

## B) Kenapa ConstrainedBox kadang “tidak bekerja”?

Contoh: ConstrainedBox langsung jadi `home` di `MaterialApp`.
Walaupun kamu set min/max, hasilnya bisa tetap **full layar**.

**Penyebabnya:**
Parent paling atas (root/screen) memberi constraint:

> “Kamu harus sebesar layar.”

Akibatnya:

* ConstrainedBox dipaksa ikut sebesar layar
* child (Container) ikut menganggap ruangnya sebesar layar
* aturan min/max tadi jadi “kalah”

✅ Kesimpulan:
**ConstrainedBox tidak bisa menang melawan constraint parent yang memaksa penuh.**

---

## C) Solusi: beri parent yang “mengizinkan ukuran bebas”

Contoh mudah: bungkus dengan **Center**.

Kenapa Center membantu?

* Center membuat child boleh “sekecil apapun” **selama tidak melebihi layar**
* jadi ConstrainedBox bisa menjalankan batas min/max miliknya

---

## D) Apa efek min/max ke ukuran child?

Misal ConstrainedBox:

* min: 70x70
* max: 150x150

### Kasus 1: child minta 100x100

✅ aman, ditampilkan 100x100 (karena masih dalam rentang)

### Kasus 2: child tidak punya ukuran

Child (misal Container tanpa width/height) cenderung:

* mengisi ruang yang tersedia
  Tapi “ruang tersedia” sekarang dibatasi oleh max → jadi **150x150**

### Kasus 3: child minta 50x50

Karena ada min 70x70 → child “dipaksa” jadi **70x70**

✅ Ringkasnya:

* lebih kecil dari min → naik ke min
* lebih besar dari max → turun ke max
* di tengah-tengah → pakai ukuran yang diminta

---

# 2) Expanded (Menghabiskan ruang kosong)

## A) Apa itu Expanded?

**Expanded** = “ambil semua ruang kosong yang tersedia” (wajib).
Biasanya dipakai di dalam:

* `Row`
* `Column`
* `Flex`

Contoh ide:

* kamu punya teks panjang, biar tidak overflow → bungkus dengan Expanded
* teks akan menyesuaikan ruang, bisa jadi multi-line

> Catatan penting: Expanded tidak cocok dipasang sembarangan.
> Umumnya ia harus berada di dalam Row/Column/Flex (bukan langsung di Center sendirian).

---

## B) Kenapa Expanded membantu?

Karena Row/Column bisa membuat child “kebablasan” ukuran.
Expanded membuat child:

* **tidak melebar melebihi layar**
* tapi mengisi ruang yang ada secara terukur

Efek yang sering terlihat:

* teks yang tadinya melebar ke samping → jadi turun ke bawah (wrap jadi 2 baris)

---

# 3) Row & Overflow (Masalah klasik pemula)

## A) Row itu apa?

`Row` menyusun widget **horizontal** (kiri → kanan).

Masalah umum:

* kamu taruh teks panjang + widget lain
* total lebarnya melebihi layar
  → muncul **overflow**

Kenapa bisa?
Karena Row “menaruh apa adanya”.
Kalau child terlalu panjang, Row tidak otomatis membatasi kecuali kamu bantu.

✅ Solusi paling umum:

* bungkus widget yang bisa membesar (misal teks panjang) dengan **Expanded** atau **Flexible**

---

# 4) Expanded vs Flexible (Biar Nggak Ketukar)

## A) Expanded

* **wajib mengisi** ruang kosong yang tersedia
* cenderung bikin pembagian ruang lebih “tegas”
* jika dua child sama-sama Expanded (flex default = 1):

    * lebar dibagi **rata 1:1**

✅ Cocok untuk:

* membuat dua kolom sama lebar
* memastikan tidak overflow dan layout rapi

---

## B) Flexible

* boleh mengambil ruang yang tersedia, tapi **lebih fleksibel**
* tidak selalu “memaksa penuh” seperti Expanded
* hasilnya biasanya terlihat lebih natural sesuai kebutuhan konten

✅ Cocok untuk:

* konten panjang & pendek dalam satu Row, tapi kamu ingin pembagian tidak terlalu kaku

---

## C) Hafalan cepat

**Expanded = HARUS ngisi ruang kosong**
**Flexible = BOLEH ngisi ruang kosong (lebih santai)**

---

# 5) Cheat Sheet Cepat (Yang Wajib Diingat)

## ConstrainedBox

* untuk mengunci rentang ukuran:

    * minWidth/minHeight
    * maxWidth/maxHeight
* bisa “kalah” oleh parent yang memaksa full size
* sering “jadi” kalau dibantu parent seperti **Center**

## Row/Column

* bisa overflow kalau child terlalu besar
* butuh “pembatas” seperti Expanded/Flexible

## Expanded

* memaksa child mengisi ruang kosong
* bagus untuk mencegah overflow & membagi ruang sama rata

## Flexible

* memberi ruang secara fleksibel
* lebih tidak memaksa dibanding Expanded

---

## 6) Kesimpulan

Di tahap ini, kamu belajar:

* **ConstrainedBox** untuk mengatur ukuran min/max secara presisi
* **Row/Column** bisa overflow jika tidak dibatasi
* **Expanded & Flexible** adalah “alat pembagi ruang” agar layout aman dan rapi

Kalau kamu melihat overflow:

1. cek apakah di Row/Column ada widget yang “kebesaran”
2. bungkus dengan Expanded/Flexible
3. kalau butuh batas ukuran pasti, pertimbangkan ConstrainedBox

```
```
