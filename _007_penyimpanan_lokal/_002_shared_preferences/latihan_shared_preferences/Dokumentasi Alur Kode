# Dokumentasi Alur Kode Proyek Latihan Shared Preferences

Proyek ini adalah contoh aplikasi Flutter yang mengimplementasikan **penyimpanan lokal** secara persisten menggunakan package `shared_preferences`. Arsitektur proyek menggunakan pola **State Management** dengan `provider` untuk memisahkan logika bisnis dari UI.

Berikut adalah penjelasan alur kerja program dan analisis detail setiap baris/blok kode penting dari proyek ini.

---

## 1. Titik Masuk Utama: `lib/main.dart`

File ini adalah entry point aplikasi. Bertugas untuk inisialisasi awal dan menyusun susunan provider di root aplikasi.

```dart
void main() async {
  // Memastikan binding framework Flutter telah terinisialisasi sebelum menjalankan kode async di main.
  WidgetsFlutterBinding.ensureInitialized();
  
  // Menginisialisasi/mendapatkan instance dari SharedPreferences secara asynchronous.
  // Ini dilakukan di awal agar instance ini siap disuntikkan (dependency injection) ke service.
  final prefs = await SharedPreferences.getInstance();

  // Menjalankan aplikasi yang dibungkus dengan MultiProvider
  runApp(MultiProvider(providers: [
    // Menyediakan NotificationStateProvider untuk mengelola state toggle notifikasi
    ChangeNotifierProvider(create: (context) => NotificationStateProvider()),
    
    // Menyediakan SharedPreferencesService murni (bukan ChangeNotifier) yang menerima instance `prefs`.
    // Service ini bertugas langsung berinteraksi dengan package shared_preferences.
    Provider(
      create: (context) => SharedPreferencesService(prefs),
    ),
    
    // Menyediakan SharedPreferencesProvider yang bergantung pada SharedPreferencesService.
    // Provider inilah yang akan digunakan oleh UI untuk memicu simpan/ambil data dan mendengarkan status.
    ChangeNotifierProvider(
      create: (context) => SharedPreferencesProvider(
        context.read<SharedPreferencesService>(),
      ),
    ),
  ],
  child: const MyApp(),)); // root widget aplikasi
}
```

**Alur:** `main` dijalankan -> ambil instance `SharedPreferences` OS -> inisiasi pohon `Provider` -> jalankan `MyApp` -> `MaterialApp` menampilkan `SettingPage`.

---

## 2. Model Data: `lib/model/Setting.dart`

Menyimpan representasi struktur data pengaturan yang akan disimpan/dibaca.

```dart
class Setting {
  final bool notificationEnable; // Status notifikasi aktif/tidak
  final int pageNumber;          // Konstanta angka ukuran halaman maksimal
  final String signature;        // String bebas untuk text signature

  Setting({
    required this.notificationEnable,
    required this.pageNumber,
    required this.signature,
  });
}
```

---

## 3. Data layer: `lib/services/shared_preferences_service.dart`

Service ini berhubungan langsung dengan perangkat (_local storage_).

```dart
class SharedPreferencesService {
  final SharedPreferences _preferences; // Instance shared_preferences dari main.dart

  SharedPreferencesService(this._preferences);

  // Kunci (keys) yang disepakati untuk menyimpan tiap value di memori lokal.
  static const String _keyNotification = "MY_NOTIFICATION";
  static const String _keyPageNumber = "MY_PAGE_NUMBER";
  static const String _keySignature = "MY_SIGNATURE";

  // Fungsi untuk menyimpan Setting ke SharedPreferences
  Future<void> saveSettingValue(Setting setting) async {
    try {
      // Menyimpan nilai satu-per-satu sesuai tipe datanya (Bool, Int, String) dan kuncinya.
      await _preferences.setBool(_keyNotification, setting.notificationEnable);
      await _preferences.setInt(_keyPageNumber, setting.pageNumber);
      await _preferences.setString(_keySignature, setting.signature);
    } catch (e) {
      throw Exception("Shared preferences cannot save the setting value.");
    }
  }

  // Fungsi untuk mengambil data Setting dari SharedPreferences
  Setting getSettingValue() {
    return Setting(
      // Mengambil nilai berdasarkan key, jika null (belum pernah disimpan), pakai nilai default (true, defaultPageSizeNumbers, "")
      notificationEnable: _preferences.getBool(_keyNotification) ?? true,
      pageNumber: _preferences.getInt(_keyPageNumber) ?? defaultPageSizeNumbers,
      signature: _preferences.getString(_keySignature) ?? "",
    );
  }
}
```

---

## 4. State Management Layer: `lib/provider/shared_preferences_provider.dart`

Kelas ini menghubungkan UI (Widget) dengan Service. Juga memelihara status (_state_) dari operasi (success, gagal, loading data).

```dart
class SharedPreferencesProvider extends ChangeNotifier {
  final SharedPreferencesService _service; // Menerima service dari konstruktor

  SharedPreferencesProvider(this._service);

  // Menyimpan pesan hasil operasi (success/failed)
  String _message = "";
  String get message => _message;

  // Menyimpan data Setting yang berhasil diambil
  Setting? _setting;
  Setting? get setting => _setting;

  // Dipanggil UI ketika tombol save ditekan
  Future<void> saveSettingValue(Setting value) async {
    try {
      await _service.saveSettingValue(value); // memanggil service
      _message = "Your data is saved"; // Menyimpan pesan berhasil
    } catch (e) {
      _message = "Failed to save your data"; // Pesan error
    }
    notifyListeners(); // Meminta UI yang bind (Consumer/watch) terhadap provider ini untuk re-build
  }

  // Dipanggil UI ketika aplikasi pertama kali di-load
  void getSettingValue() async {
    try {
      _setting = _service.getSettingValue(); // Mengambil data
      _message = "Data successfully retrieved"; 
    } catch (e) {
      _message = "Failed to get your data";
    }
    notifyListeners(); // Meminta UI untuk update dengan data setting yang baru ditarik
  }
}
```

---

## 5. User Interface (UI): `lib/screens/setting_page.dart`

Ini adalah layar utama di mana pengguna berinteraksi.

### A. Inisialisasi Tampilan (`initState`)
```dart
  @override
  void initState() {
    super.initState();

    // Mengambil provider tanpa mendengarkan perubahan (hanya read)
    final notificationStateProvider = context.read<NotificationStateProvider>();
    final sharedPreferencesProvider = context.read<SharedPreferencesProvider>();

    // Future.microtask memastikan method dieksekusi SETELAH frame pertama UI selesai di render.
    // Ini mencegah error "setState() or markNeedsBuild() called during build".
    Future.microtask(() async {
      // Mengambil setting value dari lokal memori
      sharedPreferencesProvider.getSettingValue();
      final setting = sharedPreferencesProvider.setting; // membaca data yang baru ditarik

      if (setting != null) {
        // Mengisi controller form UI dengan data yang ada di shared_preferences.
        maximumPageSizeController.text = setting.pageNumber.toString();
        signatureController.text = setting.signature;
        
        // Memperbarui state radio button notifikasi
        notificationStateProvider.notificationState = setting.notificationEnable
            ? NotificationState.enable
            : NotificationState.disable;
      }
    });
  }
```

### B. Proses Menyimpan Data (`saveAction`)
```dart
  void saveAction() async {
    // 1. Ambil nilai notifikasi (enable/disable) dari NotificationStateProvider
    final notificationState = context.read<NotificationStateProvider>().notificationState;
    final isNotificationEnable = notificationState.isEnable;

    // 2. Ambil nilai maximum page dari controller dan parsing ke Integer
    final maximumPageSize = int.tryParse(maximumPageSizeController.text) ?? maximumPageSizeNumbers.first;

    // 3. Ambil nilai input dari form signature
    final signature = signatureController.text;

    // 4. Buat Object Setting baru dari nilai-nilai di atas
    final Setting setting = Setting(
      notificationEnable: isNotificationEnable,
      pageNumber: maximumPageSize,
      signature: signature,
    );

    final scaffoldMessenger = ScaffoldMessenger.of(context);

    // 5. Panggil fungsi simpan yang ada di SharedPreferencesProvider
    final sharedPreferencesProvider = context.read<SharedPreferencesProvider>();
    await sharedPreferencesProvider.saveSettingValue(setting);

    // 6. Tampilkan notifikasi (Toast/Snackbar) hasil penyimpanan (berhasil/gagal) berdasarkan property message dari provider.
    scaffoldMessenger.showSnackBar(SnackBar(
      content: Text(sharedPreferencesProvider.message),
    ));
  }
```

---

## 6. Penjelasan Pendukung (Utils & Widgets)
Ada beberapa file kecil pendukung yang membuat kode lebih modular:
- **`utils/notification_state.dart`**: Menyimpan enum `NotificationState` (`enable`, `disable`) khusus memodelkan status toggle notifikasi agar lebih aman _(type-safe)_ dibandingkan sekedar boolean literal.
- **`utils/page_size_number.dart`**: Menyimpan konstanta `maximumPageSizeNumbers` (pilihan dropdown) dan defaultnya.
- **`widgets/...`**: Mengandung sub-komponen UI (`NotificationField`, `MaximumPageSizeField`, `SignatureField`, `SaveButton`, dan `TitleForm`) yang memecah tampilan utama `setting_page` menjadi potongan yang lebih ringkas dan dapat digunakan ulang agar UI di `setting_page.dart` tetap bersih dan deklaratif diletakkan dalam susunan `Column`.

## Rangkuman Siklus Data
1. Apabila aplikasi **dibuka**: `main.dart` load service -> `setting_page` di-render -> memanggil `getSettingValue()` di provider -> mengambil data dari service -> nilai diset ke controller/state UI layaknya form terisi otomatis.
2. Apabila user **menekan Save**: Data diformat menjadi objek `Setting` -> memanggil `saveSettingValue(setting)` pada provider -> diteruskan ke service -> disimpan dalam OS. Pesan berhasil di-update dan ditampilkan via SnackBar.
