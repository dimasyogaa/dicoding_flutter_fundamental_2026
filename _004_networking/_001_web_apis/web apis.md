
# Web APIs (Versi Mudah Dipahami + Pemula)

## 0) Inti Gampangnya
Kalau aplikasi butuh data terbaru dari internet (misalnya daftar user, produk, berita),
maka aplikasi harus **minta data ke server**.

Kalimat hafalan:
> **Client minta (request) → Server jawab (response).**

---

# 1) Apa itu Client dan Server?
## Client
- Aplikasi kamu (Flutter)
- Tugasnya: **minta data** atau **kirim data** ke server

## Server
- Komputer/layanan di internet yang menyimpan data (biasanya di database)
- Tugasnya: **memproses permintaan** lalu mengirim balasan

Contoh:
- Kamu buka Dicoding → browser (client) minta ke server `www.dicoding.com`
- Server mengirim balasan → halaman tampil

---

# 2) HTTP Request dan HTTP Response
Komunikasi internet biasanya pakai HTTP.

## A) HTTP Request = permintaan dari client
Misalnya:
- “tolong kirim daftar user”
- “tolong simpan user baru”
- “tolong hapus data ini”

## B) HTTP Response = jawaban dari server
Server membalas:
- data yang diminta (misal JSON)
- plus status berhasil/gagal

---

# 3) Web API Itu Apa?
**Web API** (Application Programming Interface) itu seperti:
> “pintu resmi” atau “jembatan” agar aplikasi bisa ngobrol dengan server.

Web API menyediakan kumpulan **endpoint** (alamat-alamat khusus) yang bisa dipanggil.

Contoh endpoint:
- `/api/users`
- `/api/products`
- `/api/login`

**Fungsinya:**
- aplikasi tidak langsung akses database
- aplikasi lewat Web API dulu (lebih aman + terstruktur)

---

# 4) Public API vs Private API
## Public API
- bisa dipakai siapa saja
- contoh: API cuaca, API dummy seperti `reqres.in`

## Private API
- hanya untuk user/aplikasi tertentu
- butuh izin (token/login)
- biasa dipakai perusahaan untuk internal

---

# 5) REST (Gaya API yang Paling Umum)
Banyak Web API memakai gaya **REST** karena:
- lebih simpel
- mudah dipahami
- biasanya datanya dikirim dalam **JSON**

REST umumnya memakai HTTP untuk komunikasi.

---

# 6) HTTP Method (CRUD Versi Gampang)
Method = “jenis aksi” yang dilakukan ke server.

## CRUD:
- **Create** (buat)
- **Read** (baca)
- **Update** (ubah)
- **Delete** (hapus)

## Method yang sering dipakai:
- **POST** → buat data (Create)
- **GET** → ambil/baca data (Read)
- **PUT** → update data (Update)
- **DELETE** → hapus data (Delete)

Kalimat hafalan:
> **GET ambil, POST buat, PUT ubah, DELETE hapus.**

---

# 7) HTTP Status Code (Tanda Berhasil/Gagal)
Saat server membalas, dia kasih kode status.

Yang paling umum:
- **200 OK** → sukses
- **201 Created** → sukses + data baru dibuat
- **400 Bad Request** → request kamu salah format/parameter
- **401 Unauthorized** → butuh login/token
- **403 Forbidden** → kamu tidak punya izin (ditolak)
- **404 Not Found** → data/endpoint tidak ditemukan
- **500 Internal Server Error** → server error (bukan salah kamu)

Hafalan cepat:
> **2xx sukses, 4xx salah dari sisi client, 5xx salah dari sisi server.**

---

# 8) Coba Web API Pakai Postman (Biar Kebayang)
## Kenapa perlu Postman?
Browser enak untuk GET,
tapi untuk POST/PUT/DELETE biasanya lebih mudah pakai Postman.

## Contoh pakai `reqres.in`
### A) GET daftar user
Endpoint:
- `https://reqres.in/api/users?page=1`

Hasilnya JSON berisi daftar user:
- `id`
- `email`
- `first_name`
- `last_name`
- `avatar`

### B) GET detail user tertentu
Endpoint:
- `https://reqres.in/api/users/2`

Hasilnya data user id 2.

### C) POST tambah data
- ubah method ke **POST**
- isi Body (misal form-data / x-www-form-urlencoded)
- server akan membalas data “hasil dibuat” (biasanya ada id dan createdAt)

---

# 9) Cara Akses Web API di Flutter
Di Flutter, kita biasanya pakai package:
- `http` (dari tim Dart)

Intinya:
- Flutter akan mengirim request (GET/POST/dll)
- menerima response (biasanya JSON)
- lalu JSON itu diolah dan ditampilkan ke UI

> Detail penggunaan `http` akan dibahas di materi berikutnya.

---

# 10) Kesimpulan
- Aplikasi butuh data online → harus komunikasi dengan server.
- Komunikasi itu: **Request → Response** lewat HTTP.
- Web API = “jembatan resmi” untuk ambil/kirim data.
- REST adalah gaya API yang paling sering dipakai.
- Method penting: GET/POST/PUT/DELETE.
- Response punya status code untuk menunjukkan sukses/gagal.
- Postman membantu mencoba API tanpa menulis kode.
- Flutter biasanya memakai package `http` untuk akses API.

---

## Next Step
Karena kebanyakan API mengembalikan **JSON**,
materi berikutnya akan membahas:
> **Apa itu JSON dan cara memahaminya.**
```
