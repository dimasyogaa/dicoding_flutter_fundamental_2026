
# JSON (JavaScript Object Notation) — Versi Mudah Dipahami untuk Pemula

## 1) JSON itu apa?
**JSON** adalah **format teks** untuk **mengirim dan menyimpan data**.

Biasanya dipakai saat:
- Aplikasi (client) ↔ Server (Web API)
- Server mengirim data → aplikasi membaca
- Aplikasi mengirim data → server menyimpan

**Kenapa JSON populer?**
- Ringan (tidak “berat”)
- Mudah dibaca manusia
- Hampir semua bahasa pemrograman bisa memakainya

---

## 2) Bentuk dasar JSON: Object dan Key-Value
JSON paling sering berbentuk **Object**:

- Diawali dan diakhiri dengan `{ }`
- Isi utamanya adalah **pasangan `key : value`**

Contoh:
```json
{
  "id": 167,
  "name": "Rifa Fauzi",
  "address": "Jakarta"
}
````

### Aturan penting:

* **Key** harus string dan **pakai tanda kutip**: `"id"`, `"name"`
* `key` dan `value` dipisahkan oleh `:`
* Pasangan key-value dipisahkan dengan `,`

---

## 3) Tipe data value di JSON (6 jenis)

Value di JSON boleh berupa:

1. **String** → `"teks"`
2. **Number** → `1`, `3.14`
3. **Boolean** → `true` / `false`
4. **Array** → `[ ... ]`
5. **Object** → `{ ... }`
6. **Null** → `null`

Contoh campuran:

```json
{
  "name": "Rifa",
  "age": 20,
  "isActive": true,
  "hobbies": ["Traveling", "Hiking"],
  "social_media": { "instagram": "@rifa" },
  "nickname": null
}
```

---

## 4) Parsing JSON (Membaca JSON di Dart/Flutter)

**Parsing** = mengubah JSON (teks) → bentuk yang bisa dipakai di program (biasanya `Map` / `List`).

Di Dart kita pakai:

* `jsonDecode()` → JSON String → `Map` / `List`

### A) JSON String → Map

```dart
import 'dart:convert';

void main() {
  final jsonData = '''
  {
    "id": 167,
    "name": "Rifa Fauzi",
    "address": "Jakarta"
  }
  ''';

  final Map<String, dynamic> parsedJson = jsonDecode(jsonData);
  print(parsedJson); // {id: 167, name: Rifa Fauzi, address: Jakarta}
}
```

### B) Ambil value dari Map

Cara ambil data: `parsedJson["key"]`

```dart
final id = parsedJson["id"];
final name = parsedJson["name"];
final address = parsedJson["address"];
```

Catatan hafalan:

> Kalau key salah tulis (beda huruf), data bisa `null` atau error.

---

## 5) Kenapa pakai Model Class? (Biar rapi)

Kalau kamu terus-terusan pakai `Map`, kode bisa:

* sulit dibaca
* rawan salah key
* susah dipelihara

Solusinya: buat **Model Class** (contoh: `User`)

### A) Buat class User

```dart
class User {
  final num id;
  final String name;
  final String address;

  User({required this.id, required this.name, required this.address});
}
```

### B) `fromJson()` (Map → Object)

```dart
class User {
  final num id;
  final String name;
  final String address;

  User({required this.id, required this.name, required this.address});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as num,
      name: json['name'] as String,
      address: json['address'] as String,
    );
  }
}
```

### C) Pakai class-nya

```dart
final parsedJson = jsonDecode(jsonData) as Map<String, dynamic>;
final user = User.fromJson(parsedJson);

print(user.name);
```

Hafalan:

> **`fromJson` = masukin data JSON ke kelas**

---

## 6) Stringify JSON (Object → JSON)

Kadang kita butuh kebalikannya:

* kirim data ke server
* testing
* simpan ke file

Langkahnya:

1. Buat `toJson()` → object jadi `Map`
2. Pakai `jsonEncode()` → `Map` jadi JSON String

### A) Tambah `toJson()`

```dart
class User {
  final num id;
  final String name;
  final String address;

  User({required this.id, required this.name, required this.address});

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'] as num,
    name: json['name'] as String,
    address: json['address'] as String,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "address": address,
  };
}
```

### B) Object → JSON String

```dart
final userMap = user.toJson();
final jsonString = jsonEncode(userMap);
print(jsonString);
```

Hafalan:

> **`toJson` = keluarin data kelas jadi JSON**

---

## 7) JSON Kompleks: Array Bersarang (Nested Array)

Contoh JSON:

```json
{
  "id": 167,
  "name": "Rifa Fauzi",
  "hobbies": ["Traveling", "Hiking"]
}
```

Model-nya:

```dart
class User {
  final num id;
  final String name;
  final List<String> hobbies;

  User({required this.id, required this.name, required this.hobbies});

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"] as num,
    name: json["name"] as String,
    hobbies: List<String>.from(json["hobbies"].map((x) => x)),
  );
}
```

Tips cepat:

* Kalau isinya string semua → `List<String>`
* Kalau isinya object → biasanya butuh class model lagi

---

## 8) JSON Kompleks: Object Bersarang (Nested Object)

Contoh JSON:

```json
{
  "id": 167,
  "name": "Rifa Fauzi",
  "social_media": {
    "instagram": "@rifafauzi",
    "twitter": "@rifa_fauzi"
  }
}
```

Berarti kita butuh 2 class:

* `User`
* `SocialMedia`

```dart
class User {
  final num id;
  final String name;
  final SocialMedia socialMedia;

  User({required this.id, required this.name, required this.socialMedia});

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"] as num,
    name: json["name"] as String,
    socialMedia: SocialMedia.fromJson(json["social_media"] as Map<String, dynamic>),
  );
}

class SocialMedia {
  final String instagram;
  final String twitter;

  SocialMedia({required this.instagram, required this.twitter});

  factory SocialMedia.fromJson(Map<String, dynamic> json) => SocialMedia(
    instagram: json["instagram"] as String,
    twitter: json["twitter"] as String,
  );
}
```

Hafalan:

> **Kalau ada `{}` di dalam value → buat class baru.**

---

## 9) Ringkasan Hafalan Cepat

* JSON = format teks untuk tukar data
* `{}` = Object, isinya `key:value`
* `[]` = Array
* Parsing:

    * `jsonDecode()` → JSON String → Map/List
    * `fromJson()` → Map → Object
* Stringify:

    * `toJson()` → Object → Map
    * `jsonEncode()` → Map → JSON String
* Nested:

    * `[]` → List
    * `{}` → Class baru

---

## 10) Bonus: Cara Cepat Bikin Model (Quicktype)

Kalau tidak mau buat class manual:

* Copy JSON → paste ke Quicktype
* Pilih bahasa **Dart**
* Auto-generate model

Tetap penting paham dasar manualnya, supaya kamu:

* ngerti kalau terjadi error
* bisa edit model sesuai kebutuhan
* bisa baca kode hasil generate

```
```
