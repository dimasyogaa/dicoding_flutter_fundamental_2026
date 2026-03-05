# Pengenalan Testing (Pengujian) di Flutter

## Kenapa Testing Itu Penting?
Testing (pengujian) adalah salah satu tahap penting dalam pengembangan aplikasi untuk memastikan kode siap masuk **production**.

Dua tujuan utama testing:
1. **Mendapatkan informasi kualitas aplikasi** (seberapa bagus, seberapa stabil).
2. **Memastikan aplikasi berjalan sesuai harapan** (sesuai requirement).

> Ilustrasi: `dos-fc9a584e4a31481e544d2b4ed4698e8a20240912165509.jpeg`

Dengan testing yang komprehensif:
- kita bisa menilai aplikasi lebih objektif,
- fitur diuji satu per satu,
- bug berkurang,
- kepuasan pengguna meningkat.

---

## Manual Testing vs Automated Testing

### 1) Manual Testing (uji coba manual)
Cara: jalankan aplikasi dan coba fitur satu per satu.

**Kelebihan**
- fleksibel: bisa eksplorasi banyak skenario
- manusia paham konteks → bisa menilai seberapa parah bug

**Kekurangan**
- tidak seragam → rawan inkonsistensi
- rawan human error, apalagi kalau aplikasi makin kompleks
- tidak efisien karena butuh waktu lama tiap iterasi

> Ilustrasi: `dos-c6e91b2e36fb0d53f21a027b769f3a9620240912165506.jpeg`

---

### 2) Analogi Quality Control (QC) & “Zero Defects”
Testing itu mirip QC di pabrik:
- memastikan produk minim cacat dan sesuai spesifikasi
- target idealnya **zero defects** (tidak ada cacat)

Di manufaktur, target ini lebih mudah dicapai dengan “robot” (alat otomatis) yang konsisten.

> Ilustrasi: `dos-1f4cb171902fce369831308121a7ab0220240912165508.jpeg`

---

### 3) Automated Testing (pengujian otomatis)
Dalam software, “robot” itu adalah **automated testing**:
- kita membuat skrip tes
- tes bisa dijalankan berulang-ulang
- hasilnya konsisten setiap ada perubahan kode

Keuntungan:
- menghemat waktu
- mengurangi inkonsistensi
- memastikan fitur diuji berkali-kali dengan cara yang sama

> Ilustrasi: `dos-05183a96a30baaa78549ec2cc3df0a9320240912165508.jpeg`

---

## Dampak Buruk Kalau Testing Gagal
Testing yang buruk bisa berdampak besar:
- aplikasi sering error
- rating jelek
- reputasi menurun
- dampak bisnis (bisa fatal)

Makanya, banyak perusahaan menjadikan testing sebagai hal **wajib**.

---

# Jenis Automated Testing di Flutter
Flutter punya 3 kategori utama:

## 1) Unit Testing
**Apa yang diuji?** unit kecil seperti:
- fungsi
- method
- class

**Tujuan:**
- memastikan logika benar dalam berbagai kondisi

Contoh cocok untuk:
- validasi input
- perhitungan diskon
- parsing data
- logika state (tanpa UI)

---

## 2) Widget Testing
**Apa yang diuji?**
- satu widget (atau beberapa widget terkait)

**Tujuan:**
- memastikan UI widget tampil dan berperilaku sesuai ekspektasi

Ciri:
- sering butuh environment widget (misal: `MaterialApp`, `Scaffold`, context)

---

## 3) Integration Testing
**Apa yang diuji?**
- sebagian besar atau seluruh aplikasi

**Tujuan:**
- memastikan semua widget & fitur berjalan benar sebagai “satu sistem”

Ciri:
- butuh emulator/simulator/perangkat fisik
- lebih lambat karena menjalankan aplikasi sungguhan

---

# Piramida Testing (Konsep Fokus & Proporsi)
Piramida testing menggambarkan:
- paling banyak: unit test
- sedang: widget test
- paling sedikit: integration test

> Ilustrasi piramida: `dos-66bb7306022851d78ad87fbf5fc4a23e20241031102654.jpeg`

Kenapa begitu?
- **Unit test**: cepat, murah, mudah dibuat banyak
- **Widget test**: lebih spesifik → butuh effort lebih
- **Integration test**: paling mahal & lambat → dipakai seperlunya untuk memastikan end-to-end

---

## Tabel Perbandingan (Trade-off)
| Trade-off | Unit | Widget | Integration |
|---|---|---|---|
| Tingkat Kepercayaan Hasil Tes | Rendah | Lebih tinggi | Tertinggi |
| Biaya Pemeliharaan | Rendah | Lebih tinggi | Tertinggi |
| Dependensi | Sedikit | Lebih banyak | Paling banyak |
| Kecepatan Eksekusi | Cepat | Cepat | Lambat |

---

# Inti yang Harus Diingat (Recap)
- Testing memastikan aplikasi siap production & sesuai harapan.
- Manual testing fleksibel, tapi rawan tidak konsisten dan tidak efisien.
- Automated testing lebih konsisten dan hemat waktu.
- Flutter punya 3 jenis test:
    - **Unit** (logika kecil)
    - **Widget** (komponen UI)
    - **Integration** (alur aplikasi menyeluruh)
- Gunakan piramida testing:
    - perbanyak **unit test**
    - cukupkan **widget test**
    - gunakan **integration test** seperlunya

---