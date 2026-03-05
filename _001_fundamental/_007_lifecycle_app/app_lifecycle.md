
# App Lifecycle di Flutter (Versi Mudah + Versi Pemula)

## 0) Inti Gampangnya
**Widget lifecycle** = umur **komponen/halaman kecil (widget)**.  
**App lifecycle** = umur **aplikasi secara keseluruhan** (lagi aktif, ketutupan, di background, dll).

> Jadi kalau widget lifecycle itu “nasib satu widget”,  
> app lifecycle itu “kondisi aplikasi di HP/Browser”.

---

## 1) Kenapa App Lifecycle Penting?
Karena aplikasi bisa:
- **ditinggal sebentar** (pencet Home, buka aplikasi lain)
- **ketutupan sementara** (notifikasi, dialog, recent apps)
- **masuk background** (tidak terlihat)
- **keluar total** (ditutup/back sampai lepas dari device)

Kalau kita tahu statusnya, kita bisa membuat aplikasi:
- lebih **efisien** (hemat baterai, hentikan animasi)
- lebih **responsif** (pause video, simpan data, refresh saat balik)

---

## 2) Status App Lifecycle (Yang Perlu Kamu Hafal)

Bayangkan aplikasi itu seperti kamu di kelas:

### ✅ 1. `resumed` (Aktif / di depan)
**Aplikasi terlihat penuh dan bisa dip..akai.**  
Pengguna sedang fokus berinteraksi.

Contoh:
- aplikasi sedang dibuka normal
- layar tidak terkunci

---

### ⚠️ 2. `inactive` (Masih jalan, tapi tidak bisa dipakai penuh)
**Aplikasi masih berjalan, tapi pengguna tidak bisa interaksi normal.**

Contoh:
- ada **dialog** menutupi layar
- buka **recent apps**
- buka **notifikasi**
- di web: tab aplikasi masih ada, tapi user pindah ke tab lain  
  (biasanya ini fase transisi sebelum `hidden`/`paused`)

---

### 👻 3. `hidden` (Tidak terlihat)
**Aplikasi sudah tidak terlihat di layar.**

Contoh:
- aplikasi di-minimize
- layar HP sleep/locked

---

### ⏸️ 4. `paused` (Background + tidak menerima input)
**Aplikasi tidak terlihat dan tidak menerima input apa pun.**  
Flutter juga **tidak menjalankan animasi** saat ini.

Catatan:
- umumnya terjadi di **Android & iOS**

---

### 🔌 5. `detached` (Lepas dari device)
**Aplikasi tidak lagi terikat dengan perangkat**, tapi prosesnya bisa masih “nyangkut” di background.

Catatan:
- ini terjadi di **Android & iOS**
- di platform lain, `detached` bisa jadi status default sebelum aplikasi benar-benar jalan

---

## 3) Alur Perubahan Status (Flow yang Mudah Diingat)

### A) Kalau kamu **minimize / pencet Home**
Biasanya alurnya:
`resumed → inactive → hidden → paused`

Kalau kamu balik lagi ke aplikasi:
`paused → … → resumed`

> Intinya: ditinggal = masuk background (ujungnya `paused`).

---

### B) Kalau kamu **keluar pakai tombol Back (tutup)**
Biasanya:
`resumed → … → detached`

> Intinya: keluar total = bisa sampai `detached`.

---

## 4) Cara Memantau App Lifecycle di Flutter

Flutter punya listener bernama:
**`AppLifecycleListener`**

Tugasnya:
- “mendengarkan” perubahan status aplikasi
- menjalankan callback seperti `onResume`, `onPause`, dll.

### Contoh (sesuai teks)
```dart
class _MyAppState extends State<MyApp> {
  late final AppLifecycleListener _listener;

  @override
  void initState() {
    super.initState();
    _listener = AppLifecycleListener(
      onDetach: () => debugPrint('app-detached'),
      onInactive: () => debugPrint('app-inactive'),
      onPause: () => debugPrint('app-paused'),
      onResume: () => debugPrint('app-resumed'),
      onRestart: () => debugPrint('app-restarted'),
      onShow: () => debugPrint("app-showed"),
      onHide: () => debugPrint("app-hide"),
    );
  }

  @override
  void dispose() {
    _listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ...
  }
}
````

### Di mana sebaiknya dipasang?

Pasang di **widget paling atas**, misalnya:

* di widget yang membungkus `MaterialApp`
* atau paling tidak di level yang “hidup selama aplikasi jalan”

Agar listener ikut “hidup” selama aplikasi berjalan.

---

## 5) “Kapan Dipakai Buat Apa?” (Contoh Realistis)

* Saat `paused`:

    * hentikan animasi / timer
    * pause video / audio
    * simpan draft / data sementara

* Saat `resumed`:

    * refresh data (opsional)
    * lanjutkan proses yang tadi dipause

* Saat `inactive`:

    * tahan input penting (misal jangan submit otomatis)
    * siap-siap transisi ke background

---

## 6) Ringkasan Hafalan Cepat (Cheat Sheet)

**RIPHD** (biar gampang):

* **R** = `resumed` (aktif)
* **I** = `inactive` (ketutupan/ga bisa interaksi penuh)
* **H** = `hidden` (tidak terlihat)
* **P** = `paused` (background, animasi berhenti)
* **D** = `detached` (lepas/keluar)

Alur saat ditinggal:
`R → I → H → P`

---

## 7) Penutup

* **Widget lifecycle**: fokus ke perubahan pada **StatefulWidget**.
* **App lifecycle**: fokus ke perubahan status pada **aplikasi secara keseluruhan**.

Dengan memahami app lifecycle, kamu bisa bikin aplikasi yang lebih hemat resource dan lebih “pintar” saat user pindah-pindah aplikasi.

```
```
