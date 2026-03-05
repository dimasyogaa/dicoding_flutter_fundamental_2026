
# File Storage (Penyimpanan Berkas) di Flutter

## Gambaran Singkat
Selain **Shared Preferences** (key-value) dan **SQLite** (tabel), Flutter juga bisa menyimpan data sebagai **file/berkas** di disk (**file storage**).

File storage cocok untuk data:
- besar (misal: gambar, video, audio)
- tidak terstruktur (misal: catatan panjang, dokumen)
- berbentuk biner (binary) atau teks

Contoh use case:
- catatan pengguna (teks panjang)
- foto profil
- dokumen yang diunggah / diunduh

---

## 1) Dua Jenis Lokasi Penyimpanan File
File storage umumnya dibagi 2 tipe direktori:

### A. Temporary Directory
- untuk file **sementara**
- file bisa **hilang** saat aplikasi ditutup atau kapan pun sistem butuh mengosongkan ruang

Cocok untuk:
- cache sementara
- file hasil proses yang tidak wajib disimpan lama

### B. Documents Directory
- untuk file **lebih permanen**
- **tidak dihapus otomatis** oleh sistem
- bisa diakses lagi kapan pun

Cocok untuk:
- file yang penting untuk pengguna
- hasil unduhan yang ingin disimpan
- data aplikasi yang perlu bertahan lama

> Gambar ilustrasi: `dos-d520f14adfe82c3a645f430bacf4776720240924164353.jpeg`

---

## 2) Kenapa Butuh `path_provider`?
Agar Flutter tahu **lokasi folder yang aman** untuk aplikasi menyimpan file.

Flutter menyediakan package resmi:
- **path_provider**

`path_provider` membantu mengambil lokasi direktori seperti:
- documents directory
- cache directory
- temporary directory
- application support, dll

Setelah dapat direktori, kita bisa:
- membuat file
- menulis isi file
- membaca isi file
- menghapus file

### Catatan Platform
- `path_provider` bisa dipakai di: Android, iOS, Windows, Linux, macOS
- untuk Web, perilakunya berbeda (umumnya tidak sama seperti file system native)

---

## 3) Direktori yang Bisa Diakses per Platform
> Intinya: tidak semua direktori tersedia di semua platform.

| Direktori | Android | iOS | Linux | macOS | Windows |
|---|:---:|:---:|:---:|:---:|:---:|
| Temporary | ✅ | ✅ | ✅ | ✅ | ✅ |
| Application Support | ✅ | ✅ | ✅ | ✅ | ✅ |
| Application Library | ❌ | ✅ | ❌ | ✅ | ❌ |
| Application Documents | ✅ | ✅ | ✅ | ✅ | ✅ |
| Application Cache | ✅ | ✅ | ✅ | ✅ | ✅ |
| External Storage | ✅ | ❌ | ❌ | ❌ | ❌ |
| External Cache Directories | ✅ | ❌ | ❌ | ❌ | ❌ |
| External Storage Directories | ✅ | ❌ | ❌ | ❌ | ❌ |
| Download | ❌ | ✅ | ✅ | ✅ | ✅ |

---

## 4) Cheat Sheet: Fungsi Direktori + Method-nya
Berikut ringkasan fungsi dan method `path_provider`:

| Direktori | Fungsi | Ketersediaan Data | Method |
|---|---|---|---|
| Temporary | Data sementara yang tidak perlu bertahan lama | Bisa dihapus kapan pun | `getTemporaryDirectory()` |
| Application Support | Data aplikasi yang tidak dibagikan dengan app lain | Hilang saat uninstall | `getApplicationSupportDirectory()` |
| Application Library (Apple) | Data persisten yang dibutuhkan aplikasi | Hilang saat uninstall | `getLibraryDirectory()` |
| Application Documents | Data pengguna yang dihasilkan aplikasi | Hilang saat uninstall | `getApplicationDocumentsDirectory()` |
| Application Cache | Data sementara seperti cache | Bisa dihapus kapan pun | `getApplicationCacheDirectory()` |
| External Storage | Data di penyimpanan eksternal | Hilang jika user hapus / storage dicabut | `getExternalStorageDirectory()` |
| External Cache Directories | Cache di penyimpanan eksternal | Bisa dihapus kapan pun | `getExternalCacheDirectories()` |
| External Storage Directories | Direktori khusus di external storage | Hilang jika user hapus / storage dicabut | `getExternalStorageDirectories()` |
| Download | Direktori unduhan | Hilang jika user hapus / storage dicabut | `getDownloadsDirectory()` |

> “Hilang saat uninstall” = datanya ikut hilang kalau aplikasi dihapus.

---

# 5) Contoh Implementasi: Ambil Path Direktori

Misalnya kamu ingin menyimpan file di **Application Documents**:

```dart
import 'package:path_provider/path_provider.dart' as pp;

class DicodingFile {
  Future<String> get _localPath async {
    final directory = await pp.getApplicationDocumentsDirectory();
    return directory.path;
  }
}
````

Hasilnya adalah **path** (alamat folder) yang bisa dipakai untuk membuat file.

---

# 6) Menulis File (Write)

Setelah dapat folder, buat file dan tulis isinya:

```dart
import 'dart:io';

class DicodingFile {
  Future<String> get _directoryPath async {
    // contoh: documents directory
    final directory = await pp.getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<void> writeToFile(String fileName, String data) async {
    final directoryPath = await _directoryPath;

    // absolute path: folder + nama file
    final path = '$directoryPath/$fileName';

    final file = File(path);
    await file.writeAsString(data);
  }
}
```

---

# 7) Membaca File (Read)

Baca file menggunakan path yang sama:

```dart
import 'dart:io';

class DicodingFile {
  Future<String> readFromFile(String fileName) async {
    try {
      final directoryPath = await _directoryPath;
      final path = '$directoryPath/$fileName';
      final file = File(path);

      final data = await file.readAsString();
      return data;
    } catch (e) {
      return 'Error reading file: $e';
    }
  }
}
```

> Jika path salah / file tidak ada, biasanya akan error → makanya pakai try-catch.

---

# 8) Menghapus File (Delete)

Kalau perlu hapus file:

```dart
import 'dart:io';

class DicodingFile {
  Future<void> deleteFile(String fileName) async {
    final directoryPath = await _directoryPath;
    final path = '$directoryPath/$fileName';
    final file = File(path);

    if (await file.exists()) {
      await file.delete();
    }
  }
}
```

---

# 9) Bonus: Pakai package `path` biar gabung path lebih rapi

Daripada menggabungkan string manual:

```dart
final path = '$directoryPath/$fileName';
```

Pakai `path.join()`:

```dart
import 'package:path/path.dart' as p;

final path = p.join(directoryPath, fileName); // directoryPath/fileName
```

Kalau mau taruh di subfolder:

```dart
import 'package:path/path.dart' as p;

final path = p.join(directoryPath, 'new-directory', fileName);
// directoryPath/new-directory/fileName
```

---

# 10) Ringkasan Super Cepat (Biar Nempel)

* File Storage cocok untuk **data besar / tidak terstruktur**
* Ada dua konsep lokasi:

    * **Temporary** → bisa hilang kapan pun
    * **Documents** → lebih permanen
* Flutter pakai **path_provider** untuk dapat lokasi folder
* Operasi umum:

    * `writeAsString()` → simpan
    * `readAsString()` → baca
    * `delete()` → hapus
* Untuk gabung path yang rapi, gunakan package **path** (`join()`)

---

```

Kalau kamu kirim materi berikutnya (misal latihan File Storage atau integrasi dengan UI/Provider), aku bisa lanjutkan jadi **modul latihan** yang step-by-step seperti materi Shared Preferences kemarin.
```
