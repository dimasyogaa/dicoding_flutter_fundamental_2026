# Flutter DevTools (Versi Super Mudah + Versi Pemula)

## 0) Inti Gampangnya
**Flutter DevTools** adalah “alat bantu bengkel” untuk developer Flutter, dipakai untuk:
- **debugging** (mencari & memperbaiki bug)
- **memantau performa** (biar tidak lag/jank)
- **memantau memori** (biar tidak boros / tidak crash)
- **melihat jaringan** (request API, websocket, dll)

> Kalau aplikasi terasa “aneh”, “lemot”, atau “crash”, DevTools adalah tempat pertama untuk mengecek.

---

## 1) Cara Membuka DevTools (Ringkas)
### VS Code
1. **View → Command Palette**
2. pilih: **Flutter: Open DevTools Flutter Inspector Page**
3. akan terbuka tab DevTools (Inspector)

### Android Studio / IntelliJ
1. Jalankan aplikasi dulu (Run)
2. di tab Run ada URL DevTools → buka
3. atau klik ikon Dart: **Open Flutter DevTools**

> Biasanya DevTools otomatis ikut terpasang saat plugin Flutter terinstal.

---

## 2) DevTools Bisa Dipakai untuk Apa Saja?
DevTools membantu kamu untuk:
- cek **layout UI** dan **state aplikasi**
- cari **masalah performa**
- lihat **profil CPU**
- cek **network request** (HTTP/HTTPS/WebSocket)
- **debug kode** pakai breakpoint
- diagnosa **memori** dan kemungkinan **memory leak**
- melihat **log** (print/debugPrint & event runtime)
- analisis **kode & ukuran aplikasi**

---

# Bagian-Bagian Penting di DevTools

## 3) Flutter / Widget Inspector
### Fungsi utama
Untuk **melihat widget tree** (susunan widget), jadi kamu paham:
- widget apa yang tampil
- struktur layout-nya seperti apa
- potensi error layout (misal overflow)

### Fitur penting (yang sering kepakai)
#### 1) Select Widget Mode
- Kamu bisa “klik” widget di layar aplikasi
- lalu DevTools menunjukkan widget itu di widget tree / kode
  ✅ Berguna banget untuk UI yang kompleks

#### 2) Refresh Tree
- Memuat ulang widget tree
  ✅ Dipakai setelah UI berubah

#### 3) Slow Animations
- Membuat animasi jadi lambat (slow motion)
  ✅ Enak untuk mengamati animasi

#### 4) Show Guidelines
- Menampilkan garis bantu/kerangka layout
  ✅ Membantu rapihin susunan UI

#### 5) Show Baselines
- Menampilkan garis baseline teks (biasanya hijau)
  ✅ Membantu menyamakan sejajar teks

#### 6) Highlight Repaints
- Menandai area yang “repaint” (UI menggambar ulang)
  ✅ Berguna untuk menemukan animasi/perubahan UI yang tidak perlu

#### 7) Highlight Oversized Images
- Menandai gambar yang ukurannya terlalu besar & boros memori
  ✅ Berguna untuk mencegah penggunaan memori berlebihan

### Layout Explorer (di Inspector)
- Memvisualisasikan widget **Flex** (Row/Column) dan child-nya
- Membantu memahami:
    - **main axis**
    - **cross axis**
      ✅ Sangat membantu untuk menghindari **overflow**

---

## 4) Performance View
### Fungsi utama
Untuk mengecek performa & mencari **UI jank (lag patah-patah)**.

### Konsep kunci yang wajib hafal
Flutter menargetkan **60 fps**.
- 60 fps ≈ **1 frame tiap ~16ms** (1/60 detik)
- Kalau render satu frame **lebih dari ~16–17ms** → bisa terasa **lag/jank**

### Catatan super penting
Untuk mengukur performa yang mendekati kondisi user:
✅ pakai **Profile** atau **Release mode**  
❌ jangan mengandalkan **Debug mode** untuk penilaian performa

Alasannya:
- Debug mode punya hot reload, tools debug, logging → bikin performa tidak realistis

---

## 5) CPU Profiler View
### Fungsi utama
Merekam aktivitas CPU saat aplikasi berjalan.

Cara pakai:
1. tekan **Record**
2. lakukan aktivitas di aplikasi
3. tekan **Stop**
4. evaluasi bagian mana yang berat

✅ Cocok untuk:
- mencari fungsi yang “mahal” (lama dieksekusi)
- memahami alur kerja CPU di aplikasi

---

## 6) Memory View
### Fungsi utama
Melihat alokasi memori dan membantu mencari masalah memori (termasuk indikasi leak).

Dipakai saat aplikasi:
- **crash** karena kehabisan memori
- terasa **sangat lambat**
- **tidak responsif**
- **force close** karena melebihi batas memori
- dicurigai ada **memory leak**

---

## 7) Debugger
### Fungsi utama
Debugging
