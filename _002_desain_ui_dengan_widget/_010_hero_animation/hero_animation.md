
# Hero Animation di Flutter (Versi Super Mudah + Pemula)

## 0) Inti Gampangnya
**Hero Animation** = animasi “terbang” saat pindah halaman.

Contoh paling umum:
- di halaman list ada gambar kecil
- saat diklik, pindah ke halaman detail
- gambarnya terlihat “terbang” dan membesar sampai posisi gambar di halaman detail

✅ Manfaat:
- transisi terasa **mulus**
- pengguna tetap **fokus** (tidak “kaget” saat pindah halaman)
- UI terlihat lebih **profesional**

---

## 1) Konsep Penting (Yang Sering Bikin Pemula Bingung)
Walau kelihatannya “1 gambar terbang”,
sebenarnya developer harus menyiapkan **2 Hero**:

1. Hero di **halaman asal** (misal list/card)
2. Hero di **halaman tujuan** (misal detail)

Keduanya harus:
- punya **tag yang sama**
- membungkus **widget yang sama jenisnya** (umumnya Image)

> Jadi: **Hero bekerja dengan “mencocokkan” widget yang tag-nya sama di dua halaman.**

---

## 2) Cara Kerja Hero (Versi Cerita Singkat)
Bayangkan ini alurnya:

1) **Sebelum klik**
- halaman asal tampil normal
- halaman tujuan belum muncul

2) **Saat klik navigasi**
- Flutter mulai transisi halaman
- Hero mencari: “di halaman tujuan, widget dengan tag yang sama ada di mana?”

3) **Saat animasi berjalan**
- widget dari halaman asal bergerak menuju posisi widget di halaman tujuan
- ukurannya bisa ikut berubah (misal dari kecil jadi besar)
- durasi contoh di materi: sekitar **1 detik**

4) **Setelah animasi selesai**
- halaman detail tampil penuh
- hero sudah “mendarat” di posisi tujuan
- halaman asal tetap ada di navigation stack (kalau user back, masih ada)

---

# 3) Cara Pakai Hero (Langkah Pemula)

## Langkah 1 — Bungkus widget di halaman asal
- bungkus gambar (atau widget lain) dengan `Hero`
- beri `tag` sebagai identitas (harus unik per item)

Contoh (halaman asal / card):
```dart
Hero(
  tag: tourism.image,
  child: Image.network(
    tourism.image,
    fit: BoxFit.cover,
  ),
)
````

Biasanya dipasang di dalam item list/card.

---

## Langkah 2 — Bungkus widget di halaman tujuan

Di halaman detail, bungkus widget tujuan dengan `Hero`
dan **tag harus sama persis**.

Contoh (halaman tujuan / detail):

```dart
Hero(
  tag: tourism.image,
  child: Image.network(
    tourism.image,
    fit: BoxFit.cover,
  ),
)
```

---

# 4) Syarat Agar Hero Berhasil (Wajib Dicek)

✅ **Tag harus sama**

* Hero asal dan tujuan wajib punya `tag` yang sama

✅ **Widget yang dianimasikan sejenis**

* biasanya sama-sama `Image.network(...)`
* kalau terlalu berbeda, animasi bisa terasa aneh atau gagal cocok

✅ **Tag harus unik untuk tiap item**

* kalau kamu punya list gambar, jangan sampai 2 item punya tag identik
* kalau tag sama tapi item berbeda, animasinya bisa salah target

---

# 5) Ringkasan Hafalan Cepat (Cheat Sheet)

## Rumus Hero

**Hero = 2 widget + 1 tag yang sama**

* Halaman asal: `Hero(tag: X, child: Widget)`
* Halaman tujuan: `Hero(tag: X, child: Widget)`
* Klik navigasi → Flutter animasikan widget dari asal ke tujuan

## Kapan paling cocok dipakai?

* list → detail
* grid gambar → detail gambar
* card → halaman detail produk/tempat

---

## 6) Kesimpulan

Hero Animation adalah cara paling mudah bikin transisi antar halaman terasa “hidup”.
Kuncinya cuma:

* bungkus widget yang mau “terbang”
* pasang Hero di dua halaman
* samakan `tag`

Dengan itu, perpindahan halaman jadi lebih halus dan enak dilihat.

```
```
