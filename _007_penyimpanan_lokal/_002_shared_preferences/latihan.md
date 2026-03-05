
# Latihan: Shared Preferences (Flutter)

## Gambaran Latihan
Di latihan ini kita akan praktik memakai **shared_preferences** untuk:
- **menyimpan** data pengaturan email (offline/local)
- **membaca** data itu lagi saat aplikasi dibuka

Kasus latihan: **Email Settings**
- aktif/nonaktif notifikasi
- jumlah email per halaman (maximum page size)
- tanda tangan otomatis (signature)

---

## Tujuan Latihan
Setelah latihan ini, kamu bisa menjawab:
1) Gimana cara **menyimpan data** ke shared preferences?  
2) Gimana cara **mengambil data** dari shared preferences dan menampilkannya di UI?

---

## Hasil Akhir
> Preview hasil akhir (GIF):  
`dos-22ff3520a35e44b0af52bcc5c10597f020240923113327.gif`

---

# Alur Latihan (Step by Step)
1. Buka starter project  
2. Tambah layanan shared preferences  
3. Kelola shared preferences pakai Provider  
4. Jalankan aksi menyimpan data  
5. Saat app dibuka lagi → data otomatis tampil sesuai shared preferences  
6. Jalankan app di emulator/simulator/device

---

# 0) Inisialisasi (Starter Project)

## Yang kamu lakukan
1. Unduh starter project:
   - **Shared Preference App (starter)**
2. Jalankan project di emulator/simulator/device
3. UI akan terlihat seperti ini:
   - `dos-eeae3d8ce90de2aae0b0e07a1c863bdf20240923112212.jpeg`

## Kondisi awal aplikasi
- Ada pengaturan email:
  - notifikasi (enable/disable)
  - max item email per halaman
  - signature
- Ada tombol **Save**
- Tapi tombol Save **belum menyimpan data** (fiturnya belum dibuat)

---

## Struktur Folder (biar gak bingung)
> Ini penting agar kamu ngerti “mana tempat logika, mana UI”.

### `utils/`
Berisi hal kecil yang reusable dan tidak spesifik UI:
- `notification_state.dart` → enum `NotificationState`
- `page_size_number.dart` → konstanta default jumlah email per halaman

### `providers/`
Berisi pengelola state:
- `notification_state_provider.dart` → mengelola pilihan notifikasi

### `screens/`
Halaman utama UI:
- `setting_page.dart`

### `widgets/`
Widget pendukung UI:
- `TitleForm`, `SaveButton`, `NotificationField`, dll

### `main.dart`
Entrypoint aplikasi.

---

# 1) Menambahkan Shared Preferences

## 1.1 Tambah package
Di `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  shared_preferences: <latest-version>
````

Lalu jalankan:

```bash
flutter pub get
```

---

## 1.2 Buat Model: `Setting`

Buat file:

* `lib/models/setting.dart`

Isi:

```dart id="czsqbm"
class Setting {
  final bool notificationEnable;
  final int pageNumber;
  final String signature;

  Setting({
    required this.notificationEnable,
    required this.pageNumber,
    required this.signature,
  });
}
```

> Kenapa pakai model?
> Supaya data setting bisa dibawa sebagai **satu objek** (rapi & gampang dipakai).

---

## 1.3 Buat Service: `SharedPreferencesService`

Buat file:

* `lib/services/shared_preferences_service.dart`

Isi awal:

```dart id="ua9o8i"
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  final SharedPreferences _preferences;

  SharedPreferencesService(this._preferences);

  static const String _keyNotification = "MY_NOTIFICATION";
  static const String _keyPageNumber = "MY_PAGE_NUMBER";
  static const String _keySignature = "MY_SIGNATURE";
}
```

### Kenapa key dibuat `static const`?

Karena key **tidak boleh berubah**.
Kalau key beda 1 huruf saja → `get...()` bisa balikin `null`.

---

## 1.4 Method Simpan (save)

Tambahkan:

```dart id="ofl8o3"
import 'package:shared_preferences_app/models/setting.dart';

class SharedPreferencesService {
  final SharedPreferences _preferences;
  SharedPreferencesService(this._preferences);

  static const String _keyNotification = "MY_NOTIFICATION";
  static const String _keyPageNumber = "MY_PAGE_NUMBER";
  static const String _keySignature = "MY_SIGNATURE";

  Future<void> saveSettingValue(Setting setting) async {
    try {
      await _preferences.setBool(_keyNotification, setting.notificationEnable);
      await _preferences.setInt(_keyPageNumber, setting.pageNumber);
      await _preferences.setString(_keySignature, setting.signature);
    } catch (e) {
      throw Exception("Shared preferences cannot save the setting value.");
    }
  }
}
```

---

## 1.5 Method Ambil (get)

Tambahkan:

```dart id="6j9jtu"
import 'package:shared_preferences_app/models/setting.dart';
import 'package:shared_preferences_app/utils/page_size_number.dart';

class SharedPreferencesService {
  final SharedPreferences _preferences;
  SharedPreferencesService(this._preferences);

  static const String _keyNotification = "MY_NOTIFICATION";
  static const String _keyPageNumber = "MY_PAGE_NUMBER";
  static const String _keySignature = "MY_SIGNATURE";

  Future<void> saveSettingValue(Setting setting) async {
    try {
      await _preferences.setBool(_keyNotification, setting.notificationEnable);
      await _preferences.setInt(_keyPageNumber, setting.pageNumber);
      await _preferences.setString(_keySignature, setting.signature);
    } catch (e) {
      throw Exception("Shared preferences cannot save the setting value.");
    }
  }

  Setting getSettingValue() {
    return Setting(
      notificationEnable: _preferences.getBool(_keyNotification) ?? true,
      pageNumber: _preferences.getInt(_keyPageNumber) ?? defaultPageSizeNumbers,
      signature: _preferences.getString(_keySignature) ?? "",
    );
  }
}
```

### Kenapa pakai `??` (default value)?

Karena `getBool/getInt/getString` bisa `null` kalau datanya belum pernah disimpan.

* notifikasi default: `true`
* pageNumber default: `defaultPageSizeNumbers` (misal 50)
* signature default: string kosong

---

# 2) Mengelola Shared Preferences lewat Provider

## 2.1 Buat Provider: `SharedPreferencesProvider`

Buat file:

* `lib/providers/shared_preferences_provider.dart`

Isi:

```dart id="9f1u4k"
import 'package:flutter/widgets.dart';
import 'package:shared_preferences_app/models/setting.dart';
import 'package:shared_preferences_app/services/shared_preferences_service.dart';

class SharedPreferencesProvider extends ChangeNotifier {
  final SharedPreferencesService _service;

  SharedPreferencesProvider(this._service);

  String _message = "";
  String get message => _message;

  Setting? _setting;
  Setting? get setting => _setting;

  Future<void> saveSettingValue(Setting value) async {
    try {
      await _service.saveSettingValue(value);
      _message = "Your data is saved";
    } catch (e) {
      _message = "Failed to save your data";
    }
    notifyListeners();
  }

  void getSettingValue() async {
    try {
      _setting = _service.getSettingValue();
      _message = "Data successfully retrieved";
    } catch (e) {
      _message = "Failed to get your data";
    }
    notifyListeners();
  }
}
```

> Provider ini adalah “jembatan” antara:
> UI ↔ Service shared preferences

---

# 3) Daftarkan Provider & Service di `main.dart`

## 3.1 Pastikan `main()` bisa async + ambil instance

Tambahkan:

```dart id="bcq21p"
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  // ...
}
```

## 3.2 Bungkus aplikasi dengan MultiProvider

Contoh:

```dart id="cwo4l4"
runApp(
  MultiProvider(
    providers: [
      ChangeNotifierProvider(
        create: (context) => NotificationStateProvider(),
      ),
      Provider(
        create: (context) => SharedPreferencesService(prefs),
      ),
      ChangeNotifierProvider(
        create: (context) => SharedPreferencesProvider(
          context.read<SharedPreferencesService>(),
        ),
      ),
    ],
    child: const MyApp(),
  ),
);
```

### Kenapa ada `Provider` dan `ChangeNotifierProvider`?

* `Provider` → hanya menyediakan objek (tidak perlu notify UI)
* `ChangeNotifierProvider` → menyediakan objek yang bisa memanggil `notifyListeners()`

---

# 4) Aksi Simpan & Ambil Data di `setting_page.dart`

## 4.1 Saat tombol Save ditekan: kumpulkan data dulu

Di fungsi `saveAction()`:

```dart id="p8zv8k"
final notificationState =
    context.read<NotificationStateProvider>().notificationState;

final isNotificationEnable = notificationState.isEnable;

final maximumPageSize = int.tryParse(maximumPageSizeController.text) ??
    maximumPageSizeNumbers.first;

final signature = signatureController.text;

final Setting setting = Setting(
  notificationEnable: isNotificationEnable,
  pageNumber: maximumPageSize,
  signature: signature,
);
```

## 4.2 Simpan ke shared preferences + tampilkan SnackBar

Buat `saveAction` jadi async:

```dart id="w8qj6d"
void saveAction() async {
  // ... buat objek Setting seperti di atas

  final scaffoldMessenger = ScaffoldMessenger.of(context);
  final sharedPreferencesProvider = context.read<SharedPreferencesProvider>();

  await sharedPreferencesProvider.saveSettingValue(setting);

  scaffoldMessenger.showSnackBar(
    SnackBar(
      content: Text(sharedPreferencesProvider.message),
    ),
  );
}
```

---

## 4.3 Saat aplikasi dibuka: load data di `initState()`

Karena `initState()` tidak bisa `await` langsung, gunakan `Future.microtask`.

```dart id="ur4r8p"
@override
void initState() {
  super.initState();

  final notificationStateProvider = context.read<NotificationStateProvider>();
  final sharedPreferencesProvider = context.read<SharedPreferencesProvider>();

  Future.microtask(() async {
    sharedPreferencesProvider.getSettingValue();
    final setting = sharedPreferencesProvider.setting;

    if (setting != null) {
      maximumPageSizeController.text = setting.pageNumber.toString();
      signatureController.text = setting.signature;
      notificationStateProvider.notificationState = setting.notificationEnable
          ? NotificationState.enable
          : NotificationState.disable;
    }
  });
}
```

> Hasilnya: saat app dibuka lagi, UI otomatis terisi dari shared preferences.

---

# Bedah Kode (Penjelasan yang Perlu Nempel)

## A) Ada 2 Cara Mengelola State di latihan ini

1. **Provider** → untuk notifikasi (Radio enable/disable)
2. **TextEditingController** → untuk input maksimum page size & signature

### A.1 Provider untuk NotificationField

Widget menggunakan `Consumer` agar UI ikut berubah saat state berubah.

Provider:

```dart id="2h2y2q"
class NotificationStateProvider extends ChangeNotifier {
  NotificationState _notificationState = NotificationState.enable;

  NotificationState get notificationState => _notificationState;

  set notificationState(NotificationState value) {
    _notificationState = value;
    notifyListeners();
  }
}
```

---

## B) Kenapa key harus statik & konsisten?

Karena shared preferences mencari data berdasarkan **key**.

Jika key berubah:

* `get...()` tidak menemukan data → hasil `null`

Contoh key:

```dart id="s3zjv8"
static const String _keyNotification = "MY_NOTIFICATION";
static const String _keyPageNumber = "MY_PAGE_NUMBER";
static const String _keySignature = "MY_SIGNATURE";
```

---

## C) Default value itu wajib (biar UI gak kosong)

Karena `get...()` bisa null.

Dengan `??`, kita pastikan:

* pertama kali buka aplikasi → UI tetap punya nilai yang masuk akal.

---

## D) Dependency Injection (di Provider)

Provider tidak membuat service sendiri,
tapi **menerima service dari luar**.

Manfaat:

* kode lebih modular
* mudah dites
* pemisahan UI vs logika lebih rapi

---

# Tempat Penyimpanan Shared Preferences (Biar Kamu Paham “Fisiknya”)

## Android (Emulator)

Android Studio → **View** → **Tool Windows** → **Device Explorer**

* `data/data/[package name]/shared_prefs/`
* file: `FlutterSharedPreferences.xml`

Gambar:

* `dos-5c505700ac448b807c4298c5240a597320240923133105.png`

## iOS (Simulator)

Cari file `.plist`:

```bash
find ~/Library/Developer/CoreSimulator -type f -name com.dicoding.sharedPreferencesApp.plist
```

Gambar:

* `dos-b3f12f3edac8ce5da747984ecf4c1e6b20240923133146.png`

---

# Checklist Cepat (Biar Gampang Review)

✅ Tambah package `shared_preferences`
✅ Buat model `Setting`
✅ Buat `SharedPreferencesService` (save + get + static keys)
✅ Buat `SharedPreferencesProvider` (message + setting + notifyListeners)
✅ Daftarkan di `main.dart` (MultiProvider)
✅ Implementasi:

* `saveAction()` → simpan + SnackBar
* `initState()` → load data + update UI

---

# Inti yang Harus Diingat

* Shared preferences cocok untuk data kecil & sederhana
* Kunci (key) **harus konsisten**
* `get...()` bisa null → kasih default dengan `??`
* Untuk load saat awal → pakai `initState` + `Future.microtask`

---

```

Kalau kamu mau, aku bisa bantu bikin **versi “1 halaman rangkuman latihan”** (cheatsheet + diagram alur data UI → Provider → Service → SharedPreferences) supaya makin mudah dihafal.
```
