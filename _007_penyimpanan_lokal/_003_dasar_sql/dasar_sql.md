
# Dasar SQL (Structured Query Language)

## Kenapa Perlu Belajar SQL dulu sebelum SQLite?
Karena **SQLite itu database yang pakai SQL** (versi ringan/mini yang cocok untuk aplikasi).
Kalau kamu paham SQL dasar, kamu akan jauh lebih mudah memahami cara kerja SQLite di Flutter.

---

## 1) Apa itu SQL?
**SQL (Structured Query Language)** adalah bahasa standar untuk *berkomunikasi dengan database*.

Dengan SQL, kita bisa:
- mengambil data
- menambah data
- mengubah data
- menghapus data

> Anggap SQL seperti “bahasa perintah” untuk database.

---

## 2) SQL itu Deklaratif (konsep penting)
Saat kamu menulis query SQL, kamu **menyebutkan apa yang kamu mau**, bukan menjelaskan langkah-langkah bagaimana database mencarinya.

Contoh query:
```sql
SELECT * FROM karyawan WHERE nama_lengkap = 'Dimas Maulana';
````

Artinya (bahasa manusia):

> “Ambil semua kolom dari tabel karyawan yang nama lengkapnya Dimas Maulana.”

Kamu tidak perlu pusing:

* database mencari di mana,
* bagaimana proses pencariannya,
* tabel mana yang dicek dulu, dll.

Itu yang disebut **deklaratif**: fokus ke *tujuan*, bukan *cara*.

> Ilustrasi gambar: `dos-924e184f6dab678b2074dc2a98dafe6720241031101529.jpeg`

---

## 3) Pecah Query SELECT (biar ngerti struktur)

Query:

```sql
SELECT * FROM karyawan WHERE nama_lengkap = 'Dimas Maulana';
```

Penjelasan bagian-bagiannya:

* `SELECT` → perintah untuk mengambil data (READ)
* `*` → artinya ambil **semua kolom**

    * kalau mau sebagian: `SELECT id, nama_lengkap ...`
* `FROM karyawan` → ambil dari tabel **karyawan**
* `WHERE ...` → syarat/criteria pencarian

---

# 4) CRUD (inti dari SQL dasar)

CRUD adalah 4 operasi utama mengelola data:

| CRUD       | Makna                  | Query yang umum    |
| ---------- | ---------------------- | ------------------ |
| C (Create) | membuat/menambah data  | `CREATE`, `INSERT` |
| R (Read)   | membaca/mengambil data | `SELECT`           |
| U (Update) | memperbarui data       | `UPDATE`, `ALTER`  |
| D (Delete) | menghapus data         | `DELETE`           |

> Cara cepat ingat: **C**reate (tambah), **R**ead (lihat), **U**pdate (ubah), **D**elete (hapus)

---

# 5) TABLE: Konsep tabel, kolom, tipe data, constraint

## 5.1 Kenapa “spesifikasi tabel” penting?

Karena struktur tabel sebaiknya ditentukan di awal.
Kalau sudah ada data banyak, mengubah struktur bisa jadi sulit.

## 5.2 Contoh Spesifikasi Tabel Karyawan

Nama tabel: `karyawan`

| Nama Kolom     | Tipe Data | Constraint       |
| -------------- | --------- | ---------------- |
| `id`           | INTEGER   | PRIMARY KEY      |
| `nama_lengkap` | TEXT      | NOT NULL         |
| `email`        | TEXT      | UNIQUE, NOT NULL |
| `alamat`       | TEXT      | (boleh kosong)   |

### Catatan penamaan kolom

* SQL **tidak case-sensitive** (huruf besar/kecil tidak membedakan)
* nama kolom **tidak boleh pakai spasi**
* kalau butuh 2 kata, pakai underscore: `nama_lengkap` (snake_case)

### Tipe data yang sering dipakai

* `INTEGER` → bilangan bulat
* `TEXT` → teks panjang (misal: isi catatan/notes yang tidak bisa diprediksi)

### Constraint (aturan kolom)

Constraint itu aturan yang harus dipatuhi saat mengisi data.

* `NOT NULL` → tidak boleh kosong
* `UNIQUE` → harus unik (tidak boleh kembar)
* `PRIMARY KEY` → identitas unik untuk setiap baris (biasanya `id`)

> Kenapa PRIMARY KEY penting?
> Karena dia “kunci identitas” yang paling aman untuk mencari/mengubah/menghapus data.

---

# 6) CREATE TABLE (membuat tabel)

Struktur umum:

```sql
CREATE TABLE table_name (
  column1 datatype constraint,
  column2 datatype constraint,
  column3 datatype constraint
);
```

Contoh untuk tabel `karyawan`:

```sql
CREATE TABLE karyawan (
  id INTEGER PRIMARY KEY,
  nama_lengkap TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  alamat TEXT
);
```

> Catatan: SQL tidak case-sensitive. Huruf besar dipakai hanya agar mudah dibaca.

Gambar contoh hasil create table:

* `dos-424b0d513286fe6c41d9ada34ae3d39820240923133546.jpeg`

---

# 7) INSERT (menambahkan data)

Struktur umum:

```sql
INSERT INTO table_name(column1, column2, ...)
VALUES (value1, value2, ...);
```

Contoh:

```sql
INSERT INTO karyawan (id, nama_lengkap, email, alamat)
VALUES (1, 'Dimas Maulana', 'dimas@dicoding.com', 'Batik Kumeli No. 50 Bandung');
```

## 7.1 Wajib patuh tipe data & constraint

* Jika `id` harus `INTEGER`, lalu kamu isi `'A1'` → ditolak.
* Jika `email` `UNIQUE`, lalu kamu isi email yang sudah ada → error.

Contoh error UNIQUE (email sama):

```sql
INSERT INTO karyawan (id, nama_lengkap, email, alamat)
VALUES (2, 'Dimas Maulana', 'dimas@dicoding.com', 'Batik Kumeli No. 50 Bandung');
```

Gambar error:

* `dos-3be91b0840edf1dbf0e5d0d733530c9820240923133546.jpeg`

## 7.2 Insert sebagian kolom (boleh)

```sql
INSERT INTO karyawan(id, email, nama_lengkap)
VALUES (3, 'gilang@dicoding.com', 'Gilang Ramadhan');
```

Yang penting:

* urutan value di `VALUES(...)` harus sama dengan urutan kolom di `INSERT INTO(...)`

## 7.3 Shorthand INSERT (tanpa kolom)

Boleh kalau kamu mengisi **semua kolom** sesuai urutan tabel:

```sql
INSERT INTO karyawan VALUES (4, 'Arif Faizin', 'arif@dicoding.com', 'Batik Kumeli No. 50 Bandung');
```

---

# 8) SELECT (membaca data)

Struktur umum:

```sql
SELECT kolom1, kolom2 FROM table_name;
```

Contoh ambil sebagian kolom:

```sql
SELECT id, nama_lengkap FROM karyawan;
```

Gambar hasil:

* `dos-40e137b666fea5ddcc646de05386dd7c20240923133546.jpeg`

Contoh ambil semua kolom:

```sql
SELECT * FROM karyawan;
```

Gambar hasil:

* `dos-8a8a36526c455023fb4217517258440720240923133546.jpeg`

## 8.1 SELECT dengan kondisi: WHERE

```sql
SELECT * FROM karyawan WHERE nama_lengkap = 'Gilang Ramadhan';
```

Gambar hasil:

* `dos-ba9e7519d29398faa95cefb6ec33e1e220240923133547.jpeg`

## 8.2 Cari yang “mirip” pakai LIKE

Kamu bisa cari pola teks pakai `LIKE` dan `%`:

* `Batik%` → yang diawali “Batik”
* `%Rucita` → yang diakhiri “Rucita”
* `%Kumeli%` → yang mengandung “Kumeli” di tengah

Gambar contoh LIKE:

* `dos-74860bae715afdecabbd24db440b69bc20240923133547.jpeg`

## 8.3 Logika AND / OR / NOT

Kamu bisa gabungkan kondisi pakai:

* `AND`
* `OR`
* `NOT`

Gambar contoh:

* `dos-32d5d31ec868ad6e0db9b5d37c477c2a20240923133547.jpeg`

## 8.4 Urutkan data: ORDER BY

* `ASC` = kecil → besar
* `DESC` = besar → kecil

Gambar contoh:

* `dos-6d21d1733843fba532b79b27a93a8cae20240923133547.jpeg`

## 8.5 Batasi hasil: LIMIT

```sql
SELECT * FROM karyawan LIMIT 2;
```

Gambar contoh:

* `dos-0ac17ab610568e0a0b5130d74d73f1b920240923133547.jpeg`

---

# 9) UPDATE (mengubah data)

Struktur umum:

```sql
UPDATE table_name
SET column1 = value1,
    column2 = value2
WHERE condition;
```

Contoh: mengisi alamat Gilang yang kosong

```sql
UPDATE karyawan
SET alamat = 'Batik Kumeli No. 68 Bandung'
WHERE id = '3';
```

Gambar hasil:

* `dos-bee6fb529d6cd9b58cccd031e4e2934920240923133548.jpeg`

⚠️ **Wajib pakai WHERE**
Kalau tidak pakai WHERE, bisa-bisa **semua baris ikut berubah**.

> Best practice: pakai `id` (PRIMARY KEY) untuk WHERE karena unik dan stabil.

---

# 10) DELETE (menghapus data)

Struktur umum:

```sql
DELETE FROM table_name WHERE condition;
```

Contoh hapus karyawan id 1:

```sql
DELETE FROM karyawan WHERE id = '1';
```

Gambar hasil:

* `dos-0ea584bdc79b9f9887158b6a0c4095d120240923133548.jpeg`

⚠️ Sama seperti UPDATE: **wajib pakai WHERE**
Kalau tidak, bisa menghapus semua data.

---

# 11) Ringkasan 1 Menit (biar gampang diingat)

## SQL itu untuk ngapain?

* **Bicara dengan database** (ambil, tambah, ubah, hapus data)

## 4 query paling penting (CRUD)

* CREATE → `CREATE TABLE`, `INSERT`
* READ → `SELECT`
* UPDATE → `UPDATE`
* DELETE → `DELETE`

## Kunci Aman

* Selalu pakai `WHERE` di UPDATE & DELETE
* Lebih aman pakai `id` (PRIMARY KEY) untuk kondisi

---

## Next: SQLite

Materi ini penting karena SQLite di aplikasi menerapkan SQL versi ringan.
Setelah ini, kamu akan lebih siap masuk ke pembahasan SQLite di Flutter.

```

Kalau kamu kirim bagian **SQLite** berikutnya, aku bisa lanjutkan dengan format yang sama (lebih “catatan belajar” + ringkasan + checklist).
```
