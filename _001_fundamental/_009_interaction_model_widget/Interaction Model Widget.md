
# Interaction Model Widget (Pointer & Gesture) — Versi Mudah + Versi Pemula

## 0) Inti Gampangnya
Di Flutter, widget bukan cuma buat **menampilkan** UI, tapi juga buat **menangkap interaksi pengguna**.

Contoh interaksi:
- tap (ketuk)
- double tap (ketuk 2x)
- long press (tekan lama)
- swipe / drag (geser / seret)
- zoom (perbesar)

Flutter memproses interaksi lewat **2 lapisan (layer)**:
1. **Pointer** = data mentah sentuhan/klik (posisi & gerak)
2. **Gesture** = aksi “bermakna” yang dikenali dari pointer (tap, drag, scale)

---

## 1) Layer 1 — Pointer (Data Mentah)
### Apa itu pointer?
Pointer itu “penunjuk” yang bergerak saat user:
- menyentuh layar (finger)
- klik mouse / touchpad
- pakai stylus

Flutter menganggap pointer sebagai **tracking interaksi mentah**:
- kapan mulai menyentuh
- bergerak ke mana
- kapan lepas

### 3 event pointer yang paling umum
- **PointerDownEvent**  
  Terjadi saat pointer **menyentuh** widget (kontak pertama).
- **PointerMoveEvent**  
  Terjadi saat pointer **bergerak** di layar.
- **PointerUpEvent**  
  Terjadi saat pointer **melepas** sentuhan (kontak berhenti).

### Widget untuk menangkap pointer
Gunakan: **`Listener`**

> Cocok kalau kamu butuh detail mentah: koordinat, tracking gerak, dll.

---

## 2) Layer 2 — Gesture (Aksi yang “Dipahami”)
### Apa itu gesture?
Gesture itu **aksi semantik** yang dikenali Flutter dari gabungan pointer event.

Contoh:
- Tap = kombinasi down → up (urutan tertentu)
- Drag = down lalu move terus
- Scale = 2 jari bergerak melebar/menyilang

### Widget untuk menangkap gesture
Gunakan: **`GestureDetector`**

> Cocok untuk kebutuhan umum: tap, drag, swipe, zoom, dll.

---

## 3) Jenis Gesture yang Sering Dipakai (dan Callback-nya)

### A) Tap (ketuk)
- `onTapDown` : saat jari **baru menyentuh** layar
- `onTapUp` : saat jari **baru melepas**
- `onTap` : saat **tap berhasil** (down lalu up urut)
- `onTapCancel` : tap dibatalkan  
  (misal sudah down, tapi jari digeser keluar widget sebelum up)

### B) Double Tap
- `onDoubleTap` : ketuk 2 kali di lokasi yang sama berurutan

### C) Long Press
- `onLongPress` : tekan lama di titik yang sama

### D) Vertical Drag (geser atas-bawah)
- `onVerticalDragStart`
- `onVerticalDragUpdate`
- `onVerticalDragEnd`

### E) Horizontal Drag (geser kiri-kanan)
- `onHorizontalDragStart`
- `onHorizontalDragUpdate`
- `onHorizontalDragEnd`

### F) Pan (seret bebas: bisa horizontal & vertical)
- `onPanStart`
- `onPanUpdate`
- `onPanEnd`

### G) Scale (zoom / pinch)
- `onScaleStart`
- `onScaleUpdate`
- `onScaleEnd`

---

## 4) Contoh Paling Mudah: GestureDetector untuk Tap
Contoh konsepnya:
- Ada state `_lockOpen`
- Saat user tap tombol, state dibalik (true ↔ false)
- UI ikut berubah

Intinya:
- `GestureDetector(onTap: ...)` → menangkap tap
- `setState(...)` → memperbarui tampilan

---

## 5) Bedanya Pointer vs Gesture (Biar Nggak Ketukar)

### Pointer = mentah & detail
- fokus: **koordinat, gerak, tracking**
- contoh callback: `onPointerDown`
- widget: `Listener`
- dipakai kalau butuh kontrol “rendah level”

### Gesture = sudah “dipahami”
- fokus: **aksi pengguna** (tap, drag, scale)
- contoh callback: `onTapDown`, `onTap`
- widget: `GestureDetector`
- dipakai untuk kebutuhan UI sehari-hari

### Contoh perbandingan yang mirip tapi beda level
- Pointer: `onPointerDown` → “jari menyentuh di koordinat X,Y”
- Gesture: `onTapDown` → “user mulai melakukan tap”

---

## 6) Bonus: InkWell (Tap + Efek Ripple)
Selain `GestureDetector`, ada **`InkWell`**:
- bisa menangkap tap juga
- plus efek **“ink splash / ripple”** (efek riak seperti Material Design)

> Pakai `InkWell` kalau kamu ingin UI terasa lebih “hidup” dan familiar seperti aplikasi Android/Material.

---

## 7) Ringkasan Hafalan Cepat

### Rumus 2 Layer
**Pointer = RAW (mentah)**  
**Gesture = MEANING (makna aksi)**

### Widget yang diingat
- **Listener** → pointer events (detail)
- **GestureDetector** → gesture (tap/drag/zoom)
- **InkWell** → tap + ripple effect

---

## 8) Kesimpulan
Flutter punya sistem interaksi yang rapi:
- kalau butuh data sentuhan paling detail → **Pointer + Listener**
- kalau butuh aksi umum (tap/drag/zoom) → **Gesture + GestureDetector**
- kalau ingin tap dengan efek riak → **InkWell**
```
