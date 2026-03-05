# Pengenalan Penyimpanan Lokal (Local Storage) di Flutter

## Tujuan Materi Ini
Setelah membaca bagian ini, kamu akan paham:
- Kenapa aplikasi butuh data
- Bedanya data **online** vs **offline**
- 3 cara umum penyimpanan lokal di Flutter:
  1) Shared Preferences  
  2) SQLite Database  
  3) File Storage  

---

## 1) Kenapa Aplikasi Selalu Butuh Data?
Dalam pengembangan aplikasi, **data itu “isi” aplikasi**.

Tanpa data:
- aplikasi tidak punya informasi untuk ditampilkan,
- fitur jadi kosong,
- aplikasi terasa “tidak hidup”.

Contoh data:
- nama user, status login
- daftar produk
- daftar berita
- pengaturan aplikasi (theme, bahasa, dll)

> **Intinya:** aplikasi butuh data supaya bisa menampilkan informasi dan bekerja normal.

---

## 2) Sumber Data: Online vs Offline (Penyimpanan Lokal)

### A. Data Online (dari internet)
Dipakai saat aplikasi butuh informasi yang **selalu terbaru**, misalnya:
- berita terbaru
- hasil pencarian
- update dari layanan online (misal server)

Kelebihan:
- data bisa selalu up-to-date

Kekurangan:
- butuh internet
- bisa lambat kalau jaringan jelek
- boros kuota

---

### B. Data Offline (dari penyimpanan lokal)
Dipakai saat aplikasi butuh data yang bisa diakses **tanpa internet**.

Contoh:
- menyimpan status login
- menyimpan setting user (bahasa, tema)
- menyimpan cache data agar loading lebih cepat
- menyimpan file (gambar, dokumen, hasil unduhan)

Kelebihan:
- bisa dipakai tanpa internet
- lebih cepat dan hemat kuota

Kekurangan:
- data bisa jadi tidak terbaru (kalau tidak disinkronkan)

---

## (Gambar Ilustrasi)
> Gambar: `dos-1fb60a1f0eeef38d1d73e1933395d2e120240923093126.jpeg`  
Tambahkan gambar ini ke folder yang sama dengan file `.md` kalau ingin tampil di markdown:

```md
![Ilustrasi penyimpanan lokal](dos-1fb60a1f0eeef38d1d73e1933395d2e120240923093126.jpeg)
````

---

## 3) Cara Flutter Menyimpan Data di Lokal

Flutter menyediakan beberapa pendekatan. Di modul ini kita fokus ke **3 yang paling umum**:

### 1) Shared Preferences

**Konsep:** penyimpanan **key-value** (seperti “kunci dan nilai”).

Cocok untuk:

* data sederhana seperti:

    * `String`
    * `bool`
    * `int`
    * `double`
* contoh use-case:

    * sudah login atau belum (`isLoggedIn = true/false`)
    * tema gelap/terang (`theme = dark`)
    * bahasa (`language = id`)

Bayangkan seperti **cookies** di web:

* kecil, cepat, untuk hal-hal sederhana.

---

### 2) SQLite Database

**Konsep:** penyimpanan dalam bentuk **tabel** (baris & kolom).

Cocok untuk:

* data yang lebih kompleks dan banyak
* butuh query (filter, sorting, relasi)
* contoh use-case:

    * daftar produk, daftar transaksi
    * data catatan (notes)
    * data offline yang terstruktur

> Kalau datanya sudah mirip “data aplikasi sungguhan” dan banyak, biasanya pakai database.

---

### 3) File Storage

**Konsep:** menyimpan data sebagai **file/berkas**.

Cocok untuk:

* file gambar, pdf, audio, video
* file hasil ekspor/impor
* cache file

Ada dua lokasi umum:

* **Temporary directory**

    * sifatnya sementara
    * bisa dihapus otomatis oleh sistem kapan saja
    * cocok untuk cache sementara
* **Documents directory**

    * sifatnya lebih permanen
    * tidak dihapus otomatis
    * cocok untuk file yang ingin disimpan lama

---

## 4) Ringkasan Perbedaan (Tabel)

| Jenis Penyimpanan  | Bentuk/Tipe Data           | Lama Penyimpanan                                               |
| ------------------ | -------------------------- | -------------------------------------------------------------- |
| Shared Preferences | Key-value (data sederhana) | Sampai app di-uninstall / clear data                           |
| SQLite Database    | Tabel (baris & kolom)      | Sampai app di-uninstall / clear data                           |
| File Storage       | File/berkas                | Temporary bisa terhapus otomatis; Documents cenderung permanen |

---

## 5) Cara Cepat Memilih (Cheat Sheet)

Gunakan aturan gampang ini:

* **Shared Preferences** → “setting kecil” / status sederhana
  Contoh: `isLoggedIn`, `theme`, `language`

* **SQLite Database** → “data banyak & terstruktur”
  Contoh: daftar transaksi, daftar produk, notes

* **File Storage** → “data berupa file”
  Contoh: gambar, PDF, audio, cache file

> Mnemonik gampang:
> **SP = Settings Paling kecil**
> **SQL = Struktur & banyak**
> **File = ya file beneran**

---

## 6) Recap (Inti yang Harus Diingat)

1. Aplikasi butuh data supaya bisa menampilkan informasi dan berfungsi.
2. Data bisa berasal dari:

    * **online** (internet, data terbaru)
    * **offline** (lokal, hemat kuota, cepat)
3. 3 penyimpanan lokal umum di Flutter:

    * Shared Preferences (key-value sederhana)
    * SQLite (tabel data)
    * File Storage (berkas, temporary vs documents)

---

