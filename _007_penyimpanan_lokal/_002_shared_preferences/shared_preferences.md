# Shared Preferences di Flutter

## Gambaran Singkat
Aplikasi butuh data untuk menampilkan informasi ke pengguna. Data bisa berasal dari:
- **Online (internet)** → biasanya untuk data terbaru (contoh: berita, hasil pencarian).
- **Offline (penyimpanan lokal)** → untuk data yang ingin tetap ada walau tanpa internet.

Salah satu cara penyimpanan lokal yang paling sederhana di Flutter adalah **Shared Preferences**.

---

## 1) Apa itu Shared Preferences?
**Shared Preferences** adalah penyimpanan lokal berbentuk **key-value** (pasangan *kunci* dan *nilai*).

- **Key** = kata kunci untuk memanggil data (wajib **String/teks**).
- **Value** = data yang disimpan (bisa String, int, double, bool, List<String>).

> Anggap seperti **Map** atau seperti **cookies** di web: kecil, cepat, simpel.

### Padanan di Platform Lain
- iOS: **NSUserDefaults**
- Android: **SharedPreferences** (namanya sama)

---

## 2) Konsep Key-Value (Biar Kebayang)
Misal ada kalimat:

> “Seorang mahasiswa bernama Bima berumur 22 tahun dan ia menyukai coding.”

Kita ekstrak jadi key-value:

| Key (Kunci)        | Value (Nilai/Data)           |
|--------------------|------------------------------|
| `"name"`           | `"Bima"`                     |
| `"job"`            | `"Mahasiswa"`                |
| `"age"`            | `24`                         |
| `"isLoveCoding"`   | `true`                       |

### Catatan Penting
- **Key selalu teks (String)**
- **Value bisa**: teks, angka, atau boolean.

---

## 3) Data Bisa Berubah: Update, Tambah, Hapus
Misal skenario berubah:

> “Setelah lulus kuliah, Bima bekerja 4 tahun. Sekarang dia jadi Senior Flutter Developer. Selain itu, Bima sudah menikah.”

Perubahan:
- `job` berubah
- `age` berubah
- tambah `isMarried`

Jadi:

| Key (Kunci)        | Value (Nilai/Data)               |
|--------------------|----------------------------------|
| `"name"`           | `"Bima"`                         |
| `"job"`            | `"Senior Flutter Developer"`     |
| `"age"`            | `26`                             |
| `"isLoveCoding"`   | `true`                           |
| `"isMarried"`      | `true`                           |

> Mengubah data = tinggal **set lagi** dengan key yang sama.  
> Menambah data = **set key baru**.  
> Menghapus data = **remove**.

---

## 4) Cocok untuk Data Apa?
Shared preferences cocok untuk data **sederhana**, seperti:
- `String`
- `int`
- `double`
- `bool`
- `List<String>`

Tidak cocok untuk data kompleks besar (misal banyak relasi) — itu lebih cocok ke database (contoh: SQLite).

### Kalau ingin menyimpan data class (objek)
Triknya:
1. Ubah objek → **JSON String**
2. Simpan JSON String ke shared preferences
3. Ambil lagi → parse JSON → jadi objek lagi

---

## 5) Sifat Atomik (Penting!)
Shared preferences bersifat **atomik**:
- tiap pasangan key-value **berdiri sendiri**
- tidak bergantung pada data lainnya

Contoh:
- pengaturan `fontSize` dan `theme` disimpan terpisah
- ambil salah satu tidak mengganggu yang lain

---

# Implementasi Shared Preferences

## 1) Tambahkan Package
Shared preferences bukan fitur inti Flutter, jadi butuh package:

`shared_preferences`

Tambahkan ke `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  shared_preferences: <latest-version>
````

---

## 2) Ambil Instance SharedPreferences

Sebelum read/write, ambil instance:

```dart
final SharedPreferences prefs = await SharedPreferences.getInstance();
```

---

## 3) Menyimpan Data (set...)

Gunakan method sesuai tipe datanya:

* `setInt()` → int
* `setBool()` → bool
* `setDouble()` → double
* `setString()` → string
* `setStringList()` → List<String>

Contoh:

```dart
await prefs.setString("name", "Bima");
await prefs.setString("job", "Mahasiswa");
await prefs.setInt("age", 24);
await prefs.setBool("isLoveCoding", true);
```

### Kenapa pakai `await`?

Semua `set...()` mengembalikan `Future<bool>`:

* `true` = berhasil menyimpan
* `false` = gagal

---

## 4) Membaca Data (get...)

Untuk membaca, gunakan method `get...()`:

```dart
final String? name = prefs.getString("name");
final String? job = prefs.getString("job");
final int? age = prefs.getInt("age");
final bool? isLoveCoding = prefs.getBool("isLoveCoding");
final bool? isMarried = prefs.getBool("isMarried");
```

### Penting: hasil `get...()` bisa null

Karena key bisa saja:

* belum pernah disimpan
* salah penulisan

Jadi outputnya **nullable** (`String?`, `int?`, dll).

---

## 5) Mengubah Data

Mengubah data = **set lagi** dengan key yang sama:

```dart
await prefs.setString("job", "Senior Flutter Developer");
await prefs.setInt("age", 28);
await prefs.setBool("isMarried", true);
```

---

## 6) Menghapus Data

Hapus satu key:

```dart
await prefs.remove("key");
```

`remove()` juga `Future<bool>`:

* `true` = berhasil
* `false` = gagal

---

# Use Case Shared Preferences di Aplikasi

## 1) Status Login

* Simpan `isLoggedIn = true` saat login sukses.
* Saat aplikasi dibuka, cek nilai ini:

    * `true` → langsung ke halaman utama
    * `false/null` → tampilkan halaman login

## 2) Pengaturan Pengguna

Cocok untuk preferensi seperti:

* light/dark mode
* bahasa
* ukuran font

## 3) Data Sederhana Lainnya

Contoh:

* nama user
* userId
* counter sederhana

---

# Di Balik Layar: Lokasi Penyimpanan per Platform

Package `shared_preferences` adalah “jembatan” Flutter ↔ native platform.

| Platform | Teknologi / Lokasi Penyimpanan |
| -------- | ------------------------------ |
| Android  | SharedPreferences              |
| iOS      | NSUserDefaults                 |
| Web      | LocalStorage                   |
| Windows  | Direktori roaming AppData      |
| macOS    | NSUserDefaults                 |
| Linux    | Direktori XDG_DATA_HOME        |

---

# Ringkasan Super Cepat (Biar Nempel)

* Shared preferences = **key-value** (key selalu String)
* Cocok untuk **data sederhana** (String/int/double/bool/List<String>)
* `set...()` untuk simpan/update (Future<bool>)
* `get...()` untuk baca (nullable)
* `remove()` untuk hapus (Future<bool>)
* Untuk objek/class → simpan sebagai **JSON String**

---

