
# Test Coverage (Flutter)

## Kenapa butuh Test Coverage?
Kita sudah menulis unit test, widget test, dan integration test.  
Tapi pertanyaan pentingnya:

- Apakah **semua bagian kode** sudah diuji?
- Atau hanya bagian tertentu saja yang diuji?

Untuk mengeceknya, kita butuh **test coverage**.

---

## 1) Apa itu Test Coverage?
**Test coverage** adalah metrik yang mengukur **seberapa banyak kode** aplikasi yang “tercover” oleh automated testing.

Manfaatnya:
- tahu bagian kode yang sudah diuji vs belum diuji
- semakin tinggi coverage → semakin besar keyakinan aplikasi sudah diuji menyeluruh
- membantu menjaga kualitas saat refactor / tambah fitur

---

## 2) Membuat laporan coverage di Flutter
Jalankan perintah ini di root project:

```bash
flutter test --coverage
````

Hasilnya:

* Flutter membuat folder baru: `coverage/`
* di dalamnya ada file: `lcov.info`

`lcov.info` berisi data coverage mentah (belum enak dibaca), jadi perlu dikonversi jadi HTML.

---

## 3) Konversi `lcov.info` ke HTML (butuh `lcov`)

Untuk mengubah `lcov.info` → laporan HTML, kamu butuh tool **lcov** (khususnya `genhtml`).

Setelah lcov tersedia, kita jalankan perintah konversi:

### Windows (PowerShell)

```powershell
perl $env:GENHTML coverage\lcov.info -o coverage\html
```

### Windows (Command Prompt / Git Bash)

```bash
perl %GENHTML% coverage\lcov.info -o coverage\html
```

### Linux / macOS

```bash
genhtml coverage/lcov.info -o coverage/html
```

Outputnya:

* folder: `coverage/html/`
* file utama: `coverage/html/index.html`

---

## 4) Membuka laporan HTML

Buka file berikut di browser:

```bash
open coverage/html/index.html
# atau
start coverage/html/index.html
```

Tampilan laporan biasanya seperti ini:

* `dos-329202b72a933013d762baf0ecd1ed1b20240913165401.png`

---

## 5) Membaca hasil coverage (warna & makna)

Biasanya ada indikator warna:

* **Hijau** → aman (hampir semua kode sudah diuji)
* **Kuning** → warning (sebagian kode belum diuji)
* **Merah** → tidak aman (banyak kode belum diuji)

Contoh:

* coverage 93.3% terlihat “bagus” (hijau dominan)

> Idealnya mendekati **100%** agar setiap sudut kode teruji.
> Contoh coverage 100%:

* `dos-13f5ec6a887597f2a2e4b367baeeee0120240913165425.png`

---

# 6) Setup khusus Windows: Install `lcov` via Chocolatey

## 6.1 Install Chocolatey (PowerShell Admin)

Jalankan PowerShell sebagai Administrator, lalu:

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
```

> Ilustrasi:
> `dos-94f8affe7a221ef0bb31f7e0b9bd5aa420240913164657.jpeg`
> `dos-ca0ce5c0ad3bc258906a64030c4f9c9a20240913164657.jpeg`

## 6.2 Install lcov

```bash
choco install lcov
```

> Ilustrasi: `dos-9238ceba21b555848859b008ab636a3820240913164657.jpeg`

## 6.3 Pastikan Environment Variable `GENHTML`

Cek System Environment Variables, harus ada:

| Variable  | Value                                                  |
| --------- | ------------------------------------------------------ |
| `GENHTML` | `C:\ProgramData\chocolatey\lib\lcov\tools\bin\genhtml` |

Kalau belum ada, tambahkan manual sesuai nilai di atas.

---

# 7) Checklist Cepat (Biar gampang diulang)

1. Jalankan test + coverage:

    * `flutter test --coverage`
2. Pastikan file ada:

    * `coverage/lcov.info`
3. Konversi ke HTML (`genhtml`/`lcov`):

    * `genhtml coverage/lcov.info -o coverage/html`
4. Buka laporan:

    * `coverage/html/index.html`
5. Lihat warna & persentase:

    * hijau (oke), kuning (perlu tambah test), merah (bahaya)

---

## Ringkasan Inti

* Test coverage membantu memastikan “berapa persen” kode kamu diuji.
* Flutter bisa generate coverage lewat `flutter test --coverage`.
* `lcov.info` perlu dikonversi jadi HTML agar mudah dibaca.
* Coverage tinggi bagus, tapi tetap fokus pada:

    * area logika penting
    * alur kritis aplikasi
    * bagian rawan bug

---

```

Kalau kamu ingin, aku bisa bikin tambahan 1 halaman “strategi meningkatkan coverage” yang realistis (misal prioritas test untuk logic kritis, error handling, branch coverage, dan tips bikin test tetap maintainable).
```
