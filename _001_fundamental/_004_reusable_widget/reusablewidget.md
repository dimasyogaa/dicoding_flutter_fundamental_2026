
# Reusable Widget (Anatomi Widget yang Bisa Dipakai Ulang) — Versi Pemula

Di Flutter, hampir semua hal adalah **widget**: teks, tombol, layout (Row/Column), jarak (Padding), sampai halaman (Scaffold).  
Masalahnya: kalau kita menulis semua widget “langsung” di satu file/halaman, kodenya bisa **panjang banget** dan jadi sulit dirawat.

Contoh kasus kamu: `screen.dart` bisa sampai **±800 baris** hanya untuk 1 halaman UI. UI-nya benar, tapi kodenya mulai:
- susah dibaca,
- susah dicari bagian tertentu,
- rawan duplikasi,
- bikin pusing saat update.

Solusinya: **Reusable Widget**.

---

## 1) Apa itu Reusable Widget?

**Reusable Widget** adalah widget buatan kita sendiri yang:
- bentuk/polanya sering dipakai berulang,
- tapi nilainya bisa beda-beda,
- dan bisa dipanggil berkali-kali di mana saja.

Intinya: **pecah UI besar → jadi widget kecil-kecil**.

---

## 2) Kenapa Perlu Reusable Widget?

### ✅ Readability (lebih enak dibaca)
`build()` jadi lebih pendek, tidak perlu scroll jauh.

### ✅ Understandability (lebih mudah dipahami)
Nama widget/file biasanya sudah menjelaskan fungsinya, misalnya:
- `Header`
- `RequestItemWidget`
- `TransactionItemWidget`

### ✅ Maintainability (lebih mudah dirawat)
Kalau tampilan `Header` mau diubah, cukup ubah **di satu file**, semua yang pakai ikut berubah.

### ✅ Flexibility (lebih fleksibel)
Satu widget bisa dipakai di banyak tempat dengan isi berbeda.

### ✅ Consistency (UI lebih konsisten)
Karena pakai komponen yang sama, style-nya seragam.

### ✅ Performance (rebuild lebih ringan)
Saat ada perubahan state, Flutter menjalankan ulang `build()`.  
Kalau `build()` super panjang, rebuild-nya lebih berat.  
Dengan widget kecil-kecil, Flutter bisa fokus rebuild bagian yang perlu saja.

---

## 3) Cara Membuat Reusable Widget (Langkah Demi Langkah)

### Langkah A — Cari Pola yang Berulang
Cek bagian yang “mirip” tapi nilainya beda.

Dari gambar subjudul kamu, ada 3 subjudul:
- **Available Balance**
- **Recent Requests**
- **Transactions**

Ketiganya mirip, yang beda biasanya cuma:
- teksnya
- padding-nya

Maka ini kandidat kuat jadi reusable widget: **Header**.

---

### Langkah B — Buat Widget Baru (File Baru)
Buat file yang namanya jelas, misal `header.dart`.

Awalnya bisa hardcode dulu, lalu setelah itu baru dibuat dinamis.

---

### Langkah C — Jadikan Bagian yang Berbeda sebagai Parameter
Karena yang beda adalah `text` dan `padding`, maka jadikan properti:

#### `header.dart`
```dart
import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  const Header({
    super.key,
    required this.text,
    required this.padding,
  });

  final String text;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: const Color(0xFF606A85),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
      ),
    );
  }
}
````

Pemakaian:

```dart
const Header(
  text: 'Recent Requests',
  padding: EdgeInsetsDirectional.fromSTEB(16, 12, 16, 0),
);
```

> Catatan kecil: `EdgeInsetsDirectional.fromSTEB` artinya **Start, Top, End, Bottom** (bagus untuk bahasa RTL/LTR).

---

## 4) Kalau Perbedaannya Banyak, Buat “Model Data”

Kadang perbedaan bukan cuma 2 nilai.

Contoh **Recent Requests** item:

* gambar
* uang
* judul

Kalau begini, rapikan data pakai model class.

### `request_item.dart`

```dart
class RequestItem {
  final String title;
  final String image;
  final String money;

  const RequestItem({
    required this.title,
    required this.image,
    required this.money,
  });
}

const List<RequestItem> requestItemList = [
  RequestItem(
    title: 'Receive Funds',
    image: 'https://loremflickr.com/1280/720',
    money: '\$50.00',
  ),
  RequestItem(
    title: 'Pay Now',
    image: 'https://loremflickr.com/1280/720',
    money: '\$210.00',
  ),
  RequestItem(
    title: 'Receive Funds',
    image: 'https://loremflickr.com/1280/720',
    money: '\$4.50',
  ),
];
```

### `request_item_widget.dart`

```dart
import 'package:flutter/material.dart';
import 'request_item.dart';

class RequestItemWidget extends StatelessWidget {
  const RequestItemWidget({
    super.key,
    required this.requestItem,
  });

  final RequestItem requestItem;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 0, 8),
      child: Container(
        width: 140,
        height: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFE5E7EB),
            width: 2,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // gambar
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0x4C39D2C0),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF39D2C0)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      requestItem.image,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),

              // uang
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 0, 0),
                child: Text(
                  requestItem.money,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF15161E),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),

              // judul
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(0, 4, 0, 0),
                child: Text(
                  requestItem.title,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: const Color(0xFF39D2C0),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

---

## 5) Pisahkan Logika (Aksi) lewat Parameter

Kalau reusable widget punya tombol/aksi, jangan “hardcode” logikanya di dalam widget.
Kasih lewat parameter supaya widget tetap fleksibel.

Contoh tombol:

```dart
class Button extends StatelessWidget {
  const Button({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final VoidCallback onPressed; // lebih tepat dari Function()

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      child: Text(text),
    );
  }
}
```

---

## 6) Terapkan di `screen.dart` (Hasilnya Lebih Rapi)

Setelah dipecah, `screen.dart` fokus jadi “merangkai” komponen:

* `Header(...)`
* loop `requestItemList` → `RequestItemWidget(...)`
* loop `transactionItemList` → `TransactionItemWidget(...)`

Kodenya jadi pendek, jelas, dan mudah dipelihara.

---

## 7) Checklist Cepat Saat Mau Membuat Reusable Widget

* [ ] Ada widget yang bentuknya sama dan muncul berulang?
* [ ] Yang beda bisa dijadikan parameter? (text, padding, warna, dll)
* [ ] Kalau bedanya banyak → buat **model data**
* [ ] Kalau ada aksi (onTap/onPressed) → kirim lewat parameter callback
* [ ] Nama file & class harus jelas (biar kebaca tanpa buka file panjang)

---

## Penutup

Reusable widget itu kebiasaan penting biar kode Flutter:

* rapi,
* mudah dibaca,
* mudah di-update,
* dan performanya lebih aman saat aplikasi membesar.

Targetnya sederhana:

> “Saat 3 bulan lagi kamu buka ulang project ini, kamu masih paham tanpa stres.”

```

Kalau kamu mau, aku bisa bantu versi “lebih rapih lagi” dengan:
- `ListView.separated` untuk Transactions (lebih scalable),
- komponen “Card” biar style tidak berulang,
- dan struktur folder sederhana (`widgets/`, `models/`, `screens/`).
```
