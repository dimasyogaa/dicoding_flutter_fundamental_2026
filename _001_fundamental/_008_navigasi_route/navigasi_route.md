
# Navigation & Routing di Flutter (Versi Super Mudah + Versi Pemula)

## 0) Gambaran Paling Gampang
Aplikasi biasanya punya **banyak halaman (screen)**.
Supaya user bisa pindah halaman, kita butuh **navigasi**.

Di Flutter, navigasi itu seperti **tumpukan piring (stack)**:

- **push** = taruh piring baru di atas (pindah ke halaman baru)
- **pop** = ambil piring paling atas (balik ke halaman sebelumnya)

---

## 1) Kenapa Perlu “Routing” yang Lebih Rapi?
Kalau aplikasi makin besar:
- `Navigator.push(...)` bisa **panjang**
- sering pindah ke halaman yang sama dari banyak tempat → rawan **duplikasi kode**
- makin sulit dirawat

Solusinya: **Named Routes**
- mirip website: `/login`, `/detail`, dll
- cukup panggil **nama rute**, tidak perlu bikin halaman di `push` setiap kali

---

## 2) Named Routes (Konsep Inti)
### Apa itu?
Kita **daftarkan nama rute** di `MaterialApp`, lalu navigasi pakai nama tersebut.

> Wajib: nama rute **harus unik**. Kalau sama bisa bikin error/crash.

### Cara mendaftarkan
Di `MaterialApp`, pakai:
- `initialRoute` → rute awal saat app dibuka
- `routes` → daftar semua rute

Contoh:
```dart
MaterialApp(
  initialRoute: '/',
  routes: {
    '/': (context) => const FirstScreen(),
    '/second': (context) => const SecondScreen(),
    '/second-with-data': (context) => const SecondScreenWithData(),
    '/return-data': (context) => const ReturnDataScreen(),
    '/replacement': (context) => const ReplacementScreen(),
    '/another': (context) => const AnotherScreen(),
  },
);
````

> Kalau sudah pakai `initialRoute` + `routes`, biasanya `home:` tidak dipakai lagi.

---

## 3) Navigasi Umum (Pindah Halaman & Balik)

### A) Pindah halaman dengan named route

Pakai:

* `Navigator.pushNamed(context, '/second');`

Contoh di `FirstScreen`:

```dart
ElevatedButton(
  child: const Text('Go to Second Screen'),
  onPressed: () {
    Navigator.pushNamed(context, '/second');
  },
)
```

### B) Balik ke halaman sebelumnya

Masih sama seperti biasa:

* `Navigator.pop(context);`

Contoh di `SecondScreen`:

```dart
ElevatedButton(
  child: const Text('Back'),
  onPressed: () {
    Navigator.pop(context);
  },
)
```

---

## 4) Navigasi dengan Mengirim Data (Kirim “Pesan” ke Halaman Tujuan)

### Intinya

Saat pindah halaman, kita bisa kirim data lewat:

* `arguments`

Contoh: kirim `String` dari `FirstScreen` ke `SecondScreenWithData`:

```dart
Navigator.pushNamed(
  context,
  '/second-with-data',
  arguments: 'Hello from First Screen!',
);
```

### Cara menerima data di halaman tujuan

Karena `SecondScreenWithData` butuh data, kita ambil `arguments` dari route:

Di `main.dart` (di bagian routes):

```dart
'/second-with-data': (context) => SecondScreenWithData(
  data: ModalRoute.of(context)?.settings.arguments as String,
),
```

Lalu di `SecondScreenWithData`, tampilkan datanya:

```dart
class SecondScreenWithData extends StatelessWidget {
  const SecondScreenWithData({
    super.key,
    required this.data,
  });

  final String data;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(data),
            ElevatedButton(
              child: const Text('Back'),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## 5) Mengembalikan Data dari Halaman Lain (Balik sambil “bawa hasil”)

### Kapan dipakai?

Misalnya:

* halaman kedua berisi form/input
* setelah user menekan “Send”, kita ingin hasilnya dipakai di halaman pertama

### Konsepnya

* Halaman kedua mengirim hasil saat `pop`:

    * `Navigator.pop(context, hasil);`
* Halaman pertama menunggu hasil dari `pushNamed` karena `pushNamed` mengembalikan **Future**.

### A) Mengirim hasil dari halaman kedua

Contoh di `ReturnDataScreen`:

```dart
Navigator.pop(context, _textController.text);
```

### B) Menerima hasil di halaman pertama (async-await)

Contoh di `FirstScreen`:

```dart
onPressed: () async {
  final result = await Navigator.pushNamed(context, '/return-data');

  if (!context.mounted || result is! String) return;

  final snackBar = SnackBar(content: Text(result));
  ScaffoldMessenger.of(context).showSnackBar(snackBar);
},
```

#### Kenapa pakai `async` dan `await`?

Karena:

* kita **menunggu** user selesai di halaman lain
* hasilnya baru ada **setelah** user menekan Back/Send

#### Kenapa ada `context.mounted`?

Karena proses `await` itu asinkron.
Bisa saja setelah menunggu, widget-nya sudah tidak aktif.
`context.mounted` memastikan widget masih “hidup” sebelum lanjut.

---

## 6) Mengganti Halaman (Replacement) — Bukan Numpuk

Biasanya `push` itu numpuk.
Tapi kadang kita ingin **mengganti** halaman saat ini supaya user **tidak bisa balik** ke halaman sebelumnya.

Cocok untuk:

* Splash screen
* Login screen (setelah login, tidak perlu balik ke login)

### Konsepnya

* `pushReplacementNamed` = halaman lama **diganti**, bukan ditumpuk

Contoh di `ReplacementScreen`:

```dart
Navigator.pushReplacementNamed(context, '/another');
```

### Efeknya pada tombol Back

Kalau `ReplacementScreen` diganti oleh `AnotherScreen`:

* saat user tekan Back dari `AnotherScreen`
* dia **tidak kembali** ke `ReplacementScreen`
* tapi langsung kembali ke `FirstScreen`

Karena `ReplacementScreen` sudah “dihapus dari stack”.

---

## 7) Ringkasan Hafalan Cepat (Cheat Sheet)

### Stack Analogy

* `push`  = tambah halaman di atas
* `pop`   = balik (hapus halaman atas)
* `replacement` = ganti halaman atas

### Perintah yang paling sering dipakai

* Pindah: `Navigator.pushNamed(context, '/route')`
* Balik: `Navigator.pop(context)`
* Kirim data: `pushNamed(..., arguments: data)`
* Ambil data: `ModalRoute.of(context)?.settings.arguments`
* Balik bawa hasil: `Navigator.pop(context, hasil)`
* Tunggu hasil: `final result = await Navigator.pushNamed(...)`
* Ganti halaman: `Navigator.pushReplacementNamed(context, '/route')`

---

## 8) Penutup Singkat

* Navigasi Flutter = **stack**
* Untuk aplikasi besar, **Named Routes** bikin kode lebih rapi dan hemat duplikasi
* Bisa:

    * pindah halaman
    * kirim data ke halaman tujuan
    * balik sambil mengirim hasil
    * mengganti halaman supaya tidak bisa balik

```
```
