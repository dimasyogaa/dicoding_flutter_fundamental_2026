
# Database Lokal dengan SQLite (Flutter)

## Kenapa butuh database lokal?
Kalau data aplikasi:
- jumlahnya **banyak**
- strukturnya **rapi & terorganisir**
- butuh **filter**, **urutkan**, dan **pencarian** yang fleksibel

…maka penyimpanan model **tabel** (database) biasanya lebih cocok daripada Shared Preferences.

---

## 1) Apa itu SQLite?
**SQLite** adalah database lokal (disimpan dalam file) yang:
- **open source**
- mendukung operasi relasional standar (tabel, kolom, query)
- memakai sintaks **SQL** standar
- **tanpa server** (serverless) → cocok untuk mobile/perangkat dengan resource terbatas
- ukurannya kecil (compact) tapi cukup kuat untuk banyak kebutuhan aplikasi

### Contoh penggunaan di dunia nyata
SQLite sering dipakai pada aplikasi native untuk data yang tidak terlalu kompleks, misalnya:
- browser (Chrome/Firefox) untuk menyimpan **bookmark**
- aplikasi catatan, daftar tugas, cache data, dsb.

---

## 2) Kelebihan & Batasan SQLite
### Kelebihan
- cepat
- tidak butuh server terpisah
- terintegrasi langsung di aplikasi
- cocok untuk offline-first / data lokal

### Batasan
SQLite hanya mendukung tipe data tertentu (umum):
- **TEXT** (teks)
- **INTEGER / REAL** (angka: int/double)
- **BLOB** (data biner: file)

> Dibanding database server seperti MySQL yang lebih “kaya fitur & tipe data”, SQLite dibuat lebih ringan.

---

# SQLite di Flutter: pakai `sqflite`

## 3) Kenapa perlu package?
Flutter tidak menyediakan SQLite secara langsung, jadi komunitas membuat solusi berupa package:
- **sqflite**

### Keuntungan `sqflite`
- berbasis SQLite → cepat & andal
- bisa menangani struktur data yang cukup kompleks
- API untuk CRUD cukup simpel
- cross-platform (Android, iOS, macOS)

---

## 4) Install `sqflite`
Tambahkan di `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  sqflite: <latest-version>
````

Lalu jalankan:

```bash
flutter pub get
```

---

# 5) Inisialisasi Database + Buat Tabel

## 5.1 Konsep penting

Saat awal, kita perlu:

1. menentukan lokasi & **nama database**
2. membuat **tabel** (biasanya di `onCreate`)
3. menyimpan instance database supaya bisa dipakai berulang

## 5.2 Contoh: `dicoding.db` dengan tabel `karyawan`

```dart id="m2g7zj"
class DicodingDatabase {
  static late final Database _database;

  Future<Database> _initializeDb() async {
    _database = await openDatabase(
      "dicoding.db", // nama database
      onCreate: (Database database, int version) async {
        await database.execute(
          """CREATE TABLE karyawan (
            id INTEGER PRIMARY KEY,
            nama_lengkap TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            alamat TEXT
          )
          """,
        );
      },
    );
    return _database;
  }
}
```

### Penjelasan singkat

* `openDatabase("dicoding.db")`:

    * membuka database jika sudah ada
    * membuat database baru jika belum ada
* `onCreate` dijalankan saat database pertama kali dibuat
* `database.execute("""CREATE TABLE ... """)` membuat tabel
* instance database disimpan ke `_database` supaya CRUD berikutnya pakai instance yang sama

---

# 6) Manipulasi Data (CRUD) dengan `sqflite`

> `sqflite` menyediakan method CRUD utama:

* `insert()`
* `query()`
* `update()`
* `delete()`

Dan ada versi “raw” jika kamu ingin menulis SQL langsung:

* `rawInsert()`
* `rawQuery()`
* `rawUpdate()`
* `rawDelete()`

---

## 6.1 INSERT (menambah data)

### Cara biasa: `insert()`

```dart id="wq5fyu"
class DicodingDatabase {
  Future<int> insert(Employee employee) async {
    final id = await _database.insert("karyawan", employee.toMap());
    return id;
  }
}
```

**Konsepnya:**

* data dikirim dalam bentuk `Map<String, dynamic>`
* key = nama kolom (misal: `id`, `nama_lengkap`)
* value = isi data

### Cara raw SQL: `rawInsert()`

```dart id="qcsb7e"
await database.rawInsert(
  "INSERT INTO karyawan (id, namalengkap, email, alamat) "
  "VALUES (1, 'Dimas Maulana', 'dimas@dicoding.com', 'Batik Kumeli No. 50 Bandung')"
);
```

---

## 6.2 QUERY (mengambil data)

### Ambil semua data: `query()`

```dart id="q1ny7d"
class DicodingDatabase {
  Future<List<Employee>> get() async {
    List<Map<String, dynamic>> results = await _database.query("karyawan");
    return results.map((res) => Employee.fromMap(res)).toList();
  }
}
```

**Kenapa perlu `map(...fromMap...)`?**

* `query()` mengembalikan `List<Map<String, dynamic>>`
* supaya enak dipakai di aplikasi, kita ubah jadi `List<Employee>`

### Ambil data dengan kriteria: `where` + `whereArgs`

```dart id="9vs0u5"
class DicodingDatabase {
  Future<Employee> getById(int id) async {
    List<Map<String, dynamic>> results =
        await _database.query("karyawan", where: 'id = ?', whereArgs: [id]);

    return Employee.fromMap(results.first);
  }
}
```

**Kenapa pakai `?` dan `whereArgs`?**

* lebih aman dan rapi
* memisahkan query dan nilai
* mengurangi risiko query error (dan biasanya lebih aman daripada string interpolation)

> `whereArgs` berupa list karena bisa lebih dari satu parameter.

### Raw query: `rawQuery()`

```dart id="2m2v6d"
List<Map<String, dynamic>> results =
    await _database.rawQuery("SELECT * FROM karyawan WHERE id = $id");
```

---

## 6.3 UPDATE (mengubah data)

### Cara biasa: `update()`

```dart id="k1j3xj"
class DicodingDatabase {
  Future<int> update(Employee employee) async {
    return await _database.update(
      "karyawan",
      employee.toJson(),
      where: 'id = ?',
      whereArgs: [employee.id],
    );
  }
}
```

### Cara raw SQL: `rawUpdate()`

```dart id="4mup6u"
await _database.rawUpdate(
  "UPDATE karyawan SET alamat = 'Batik Kumeli No. 50 Bandung' WHERE id = '3'"
);
```

---

## 6.4 DELETE (menghapus data)

### Cara biasa: `delete()`

```dart id="z5r8p0"
class DicodingDatabase {
  Future<int> delete(int id) async {
    final result =
        await _database.delete("karyawan", where: "id = ?", whereArgs: [id]);
    return result;
  }
}
```

### Cara raw SQL: `rawDelete()`

```dart id="e4u3yw"
await _database.rawDelete("DELETE FROM karyawan WHERE id = $id");
```

---

# 7) Cheat Sheet (pilih yang mana?)

## Kalau mau simpel (tanpa nulis SQL mentah)

* Insert → `insert()`
* Read → `query()`
* Update → `update()`
* Delete → `delete()`

## Kalau kamu nyaman nulis SQL

* Insert → `rawInsert()`
* Read → `rawQuery()`
* Update → `rawUpdate()`
* Delete → `rawDelete()`

---

# 8) Ringkasan 1 Menit (biar nempel)

* SQLite = database lokal berbasis file, ringan, tanpa server
* Flutter pakai package **sqflite**
* Inisialisasi: `openDatabase()` + `onCreate` untuk `CREATE TABLE`
* CRUD:

    * insert → `insert()` / `rawInsert()`
    * read → `query()` / `rawQuery()`
    * update → `update()` / `rawUpdate()`
    * delete → `delete()` / `rawDelete()`
* `query()` mengembalikan `List<Map>` → biasanya diubah ke `List<Model>` via `fromMap()`

---

```

Kalau materi selanjutnya masuk ke **latihan SQLite** atau **membuat model Employee (toMap/fromMap)**, kirim saja—nanti aku rapikan jadi satu modul yang nyambung dan mudah dipelajari ulang.
```
