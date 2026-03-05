
# Rangkuman Penyimpanan Lokal (Flutter)

Selamat! Kamu sudah menyelesaikan materi **Penyimpanan Lokal**.  
Sekarang kamu sudah kenal 3 cara utama menyimpan data di perangkat (**offline**):

1) **Shared Preferences** (key-value)  
2) **SQLite Database** (tabel)  
3) **File Storage** (berkas/file)

---

## 1) Kenapa Butuh Penyimpanan Lokal?
Kita membutuhkan data dari penyimpanan lokal ketika aplikasi perlu:
- mengakses data **tanpa internet**
- menghemat kuota dan membuat akses lebih cepat
- menyimpan konfigurasi atau data yang ingin tetap ada saat aplikasi dibuka lagi

---

## 2) 3 Jenis Penyimpanan Lokal di Flutter

### A) Shared Preferences (Key-Value)
- Format: **key-value**
- Cocok untuk data sederhana:
  - `String`, `bool`, `int`, `double`, `List<String>`
- Mirip **cookies** di web
- **Atomik**: tiap data berdiri sendiri (tidak saling bergantung)

**Package utama:**
- `shared_preferences`

**Penyimpanan per platform:**
| Platform | Lokasi/Teknologi |
|---|---|
| Android | SharedPreferences |
| iOS | NSUserDefaults |
| Web | LocalStorage |
| Windows | Direktori roaming AppData |
| macOS | NSUserDefaults |
| Linux | Direktori XDG_DATA_HOME |

---

### B) SQLite Database (Tabel)
- Format: **tabel** (baris & kolom)
- Cocok untuk data:
  - lebih banyak
  - lebih terstruktur
  - butuh filter, urutkan, relasi sederhana, query

**SQL (dasar yang dipakai SQLite)**
- SQL = *Structured Query Language*
- Bahasa standar untuk mengakses database
- Inti operasi dasar = **CRUD**:
  - **Create** (membuat/menambah)
  - **Read** (membaca/mengambil)
  - **Update** (mengubah)
  - **Delete** (menghapus)

Struktur query penting:
```sql
-- INSERT
INSERT INTO table_name(column1, column2, ...)
VALUES (value1, value2, ...);

-- SELECT
SELECT kolom_yang_ingin_ditampilkan FROM table_name;

-- UPDATE
UPDATE table_name
SET column1 = value1, column2 = value2
WHERE condition;

-- DELETE
DELETE FROM table_name WHERE condition;
````

**Package SQLite di Flutter:**

* `sqflite` (mendukung Android, iOS, macOS)

Keunggulan `sqflite`:

* cepat & andal (berbasis SQLite)
* bisa menangani struktur data yang lebih kompleks dibanding key-value
* API CRUD simpel
* cross-platform

---

### C) File Storage (Berkas/File)

* Format: **file** (teks, gambar, video, biner, dll)
* Cocok untuk data:

    * besar
    * tidak terstruktur
    * berbentuk berkas (misal: dokumen, foto profil, cache file)

**2 direktori utama:**

* **Temporary directory**

    * untuk file sementara
    * bisa dihapus kapan pun oleh sistem
* **Documents directory**

    * untuk file lebih permanen
    * tidak dihapus otomatis oleh sistem

**Package utama untuk lokasi direktori:**

* `path_provider` (Android, iOS, Windows, Linux, macOS)

    * *tidak untuk web* (behavior berbeda)

---

## 3) Direktori penting dari `path_provider` (Cheat Sheet)

| Direktori                    | Fungsi                      | Ketersediaan Data                        | Method                               |
| ---------------------------- | --------------------------- | ---------------------------------------- | ------------------------------------ |
| Temporary                    | data sementara              | bisa dihapus kapan pun                   | `getTemporaryDirectory()`            |
| Application Support          | data aplikasi (internal)    | hilang saat uninstall                    | `getApplicationSupportDirectory()`   |
| Application Library (Apple)  | data persisten (Apple only) | hilang saat uninstall                    | `getLibraryDirectory()`              |
| Application Documents        | data pengguna dari aplikasi | hilang saat uninstall                    | `getApplicationDocumentsDirectory()` |
| Application Cache            | data cache sementara        | bisa dihapus kapan pun                   | `getApplicationCacheDirectory()`     |
| External Storage (Android)   | data di external storage    | hilang jika user hapus / storage dicabut | `getExternalStorageDirectory()`      |
| External Cache Directories   | cache di external storage   | bisa dihapus kapan pun                   | `getExternalCacheDirectories()`      |
| External Storage Directories | folder khusus external      | hilang jika user hapus / storage dicabut | `getExternalStorageDirectories()`    |
| Download                     | folder unduhan              | hilang jika user hapus / storage dicabut | `getDownloadsDirectory()`            |

---

## 4) Tabel Perbandingan (Paling Penting)

| Jenis Penyimpanan  | Bentuk Data                | Lama Penyimpanan                                               |
| ------------------ | -------------------------- | -------------------------------------------------------------- |
| Shared Preferences | Key-value (data sederhana) | sampai app di-uninstall / clear data                           |
| SQLite Database    | Tabel (baris & kolom)      | sampai app di-uninstall / clear data                           |
| File Storage       | File/berkas                | temporary bisa terhapus otomatis; documents cenderung permanen |

---

## 5) Cara Cepat Memilih (Pilih yang Mana?)

Gunakan aturan gampang ini:

* **Shared Preferences** → “setting kecil”

    * contoh: status login, tema, bahasa, preferensi user

* **SQLite** → “data banyak & terstruktur”

    * contoh: daftar transaksi, notes terstruktur, katalog offline

* **File Storage** → “data berbentuk file”

    * contoh: gambar, PDF, audio, dokumen, cache file

> Mnemonik:

* **SP** = *Setting Paling kecil*
* **SQL/SQLite** = *Struktur (tabel) + banyak*
* **File** = *file beneran (dokumen/gambar)*

---

```

Kalau kamu mau, aku juga bisa bantu menyatukan semua materi yang sudah kamu kirim tadi menjadi **1 file README.md besar** dengan daftar isi (TOC) dan navigasi antar bab, supaya jadi “buku catatan” Flutter yang rapi.
```
