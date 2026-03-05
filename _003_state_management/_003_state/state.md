
# State di Flutter (Versi Super Mudah + Pemula)

## 0) Inti Gampangnya
**State** = data yang **bisa berubah** dan membuat tampilan aplikasi ikut berubah.

Kalimat hafalan:
> **State berubah → UI berubah.**

---

## 1) Apa itu State?
State adalah **data dinamis** yang menggambarkan “kondisi aplikasi saat ini”.

Di Flutter, state dipakai untuk membangun UI.
Contoh state:
- teks yang diketik user di input
- tombol sedang aktif / tidak
- switch ON/OFF
- jumlah item di keranjang
- total harga
- data login

> UI Flutter itu seperti “cermin” dari state.

---

## 2) Contoh State di Aplikasi Pesan Makanan
Bayangkan aplikasi punya halaman:
- daftar menu
- keranjang
- checkout

Data yang berubah (state) misalnya:
- daftar makanan/minuman yang tersedia
- item yang masuk keranjang
- total pesanan
- detail pembayaran

Karena data ini berubah seiring interaksi user, UI pun ikut berubah:
- keranjang bertambah
- total harga berubah
- halaman checkout menampilkan data terbaru

---

# 3) Jenis State di Flutter (Paling Penting!)
Secara umum, ada 2 jenis:

1. **Ephemeral State** (state lokal / sementara)
2. **App State** (state skala aplikasi)

---

# 4) Ephemeral State (Local / UI State)

## A) Apa itu?
Ephemeral state = state yang **dipakai hanya di 1 widget**.

Ciri khas:
- scope kecil (lokal)
- biasanya hanya untuk kebutuhan UI sederhana
- kalau widgetnya hilang, state ini biasanya tidak dibutuhkan lagi

## B) Contoh
- index tab pada `BottomNavigationBar`
- nilai boolean pada `Switch` (ON/OFF)
- progress pada indikator loading
- toggle sederhana

## C) Cara mengelola
Biasanya cukup pakai:
✅ `StatefulWidget` + `setState()`

Contoh sederhana (Switch):
```dart
class MySwitch extends StatefulWidget {
  const MySwitch({super.key});

  @override
  State<MySwitch> createState() => _MySwitchState();
}

class _MySwitchState extends State<MySwitch> {
  bool _isOn = false;

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: _isOn,
      onChanged: (_) {
        setState(() {
          _isOn = !_isOn;
        });
      },
    );
  }
}
````

### Kenapa ini disebut ephemeral?

* `_isOn` hanya ada di widget `MySwitch`
* widget lain tidak bisa akses langsung
* kalau aplikasi restart, nilai kembali ke default (`false`)

---

# 5) App State (Application State)

## A) Apa itu?

App state = state yang **dipakai di banyak tempat** dalam aplikasi.

Ciri khas:

* scope luas (bisa dipakai lintas halaman)
* biasanya jadi “data inti” aplikasi

## B) Contoh

* informasi login user (token, status login)
* fitur cart di e-commerce (item keranjang dipakai di banyak halaman)
* preferensi tema (light/dark) yang berlaku di seluruh aplikasi
* data profil pengguna

## C) Cara mengelola

Untuk app state, biasanya kita butuh strategi/pola state management yang lebih rapi,
karena:

* banyak widget butuh akses state yang sama
* state harus konsisten di berbagai layar

---

# 6) Apakah Harus Pakai State Management “yang rumit”?

Tidak selalu.

Poin penting dari materi:

> **Tidak ada aturan mutlak.**

* `setState()` bisa saja dipakai untuk banyak hal (bahkan seluruh aplikasi), tapi bisa jadi ribet kalau aplikasinya besar.
* state management yang kompleks juga bisa dipakai untuk hal kecil, tapi kadang overkill.

✅ Kuncinya: pilih sesuai kebutuhan dan kompleksitas aplikasi.

---

# 7) Cara Cepat Menentukan: Ephemeral atau App State?

## Pertanyaan paling simpel:

### “State ini dipakai di mana?”

✅ Kalau hanya dipakai di **1 widget** → **Ephemeral State**
✅ Kalau dipakai di **banyak widget/halaman** → **App State**

Kalimat hafalan:

> **Satu widget = Ephemeral. Banyak tempat = App State.**

---

## 8) Kesimpulan

* State adalah data dinamis yang memengaruhi UI.
* Di Flutter ada 2 jenis besar:

    * **Ephemeral state** → lokal, cukup `setState()`
    * **App state** → lintas aplikasi, biasanya butuh pola state management
* Pilihan cara kelola state tergantung:

    * skala aplikasi
    * seberapa banyak tempat yang memakai state
    * tingkat kompleksitas fitur

```
```
