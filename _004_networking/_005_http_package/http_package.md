Siap. Inti materi **http package** itu: bikin request (GET/POST/PUT/DELETE), cek `statusCode`, parsing `response.body` (JSON), dan handle error jaringan/timeout/format.

Di bawah ini versi “ringkas tapi produksi-ready” yang biasanya dipakai di Flutter.

---

## 1) Setup package

`pubspec.yaml`

```yaml
dependencies:
  http: ^1.2.2
```

Import:

```dart
import 'package:http/http.dart' as http;
```

---

## 2) GET sederhana (pola dasar)

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;

Future<Map<String, dynamic>> fetchPostRaw() async {
  final url = Uri.https('jsonplaceholder.typicode.com', 'posts/1');
  final response = await http.get(url);

  if (response.statusCode == 200) {
    return jsonDecode(response.body) as Map<String, dynamic>;
  }
  throw Exception('Request failed: ${response.statusCode}');
}
```

> Catatan: di materi kamu ada typo operator, yang benar:
> `if (statusCode == 200 || statusCode == 201)`

---

## 3) Mapping JSON → Model (lebih enak dipakai di UI)

```dart
class Post {
  final int userId;
  final int id;
  final String title;
  final String body;

  Post({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  factory Post.fromJson(Map<String, dynamic> json) => Post(
        userId: (json['userId'] as num).toInt(),
        id: (json['id'] as num).toInt(),
        title: json['title'] as String,
        body: json['body'] as String,
      );
}
```

Lalu fetch:

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;

Future<Post> fetchPost() async {
  final url = Uri.https('jsonplaceholder.typicode.com', 'posts/1');
  final response = await http.get(url);

  if (response.statusCode == 200) {
    final jsonMap = jsonDecode(response.body) as Map<String, dynamic>;
    return Post.fromJson(jsonMap);
  }
  throw Exception('Failed to fetch post: ${response.statusCode}');
}
```

---

## 4) POST/PUT dengan JSON (recommended)

Di materi kamu pakai `body: {}` (form urlencoded). Itu boleh, tapi yang umum sekarang pakai JSON + header.

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;

Future<http.Response> createPost() {
  final url = Uri.https('jsonplaceholder.typicode.com', 'posts');

  return http.post(
    url,
    headers: {'Content-Type': 'application/json; charset=UTF-8'},
    body: jsonEncode({
      'title': 'foo',
      'body': 'bar',
      'userId': 1,
    }),
  );
}
```

PUT:

```dart
Future<http.Response> updatePost() {
  final url = Uri.https('jsonplaceholder.typicode.com', 'posts/1');

  return http.put(
    url,
    headers: {'Content-Type': 'application/json; charset=UTF-8'},
    body: jsonEncode({
      'id': 1,
      'title': 'foo',
      'body': 'bar',
      'userId': 1,
    }),
  );
}
```

DELETE:

```dart
Future<bool> deletePost() async {
  final url = Uri.https('jsonplaceholder.typicode.com', 'posts/1');
  final response = await http.delete(url);
  return response.statusCode == 200 || response.statusCode == 204;
}
```

---

## 5) Error handling yang beneran kepakai

Paling penting: **timeout** + bedakan error jaringan vs server.

```dart
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

Future<Post> fetchPostSafe() async {
  try {
    final url = Uri.https('jsonplaceholder.typicode.com', 'posts/1');

    final response = await http
        .get(url)
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      return Post.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    }

    throw HttpException('HTTP ${response.statusCode}');
  } on SocketException {
    throw Exception('No internet connection');
  } on TimeoutException {
    throw Exception('Request timed out');
  } on FormatException {
    throw Exception('Bad response format');
  }
}
```

---

## 6) Dipakai di UI dengan FutureBuilder

```dart
class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  late final Future<Post> _future;

  @override
  void initState() {
    super.initState();
    _future = fetchPostSafe();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Post')),
      body: Center(
        child: FutureBuilder<Post>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            }
            if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            }
            final post = snapshot.data!;
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Text(post.title),
            );
          },
        ),
      ),
    );
  }
}
```

---

## 7) (Bonus) Sealed Result seperti materi kamu

Kalau kamu suka pola `Result<Success/Failure>`, itu bagus buat misahin UI & logika.

Saran kecil: untuk network layer, sering lebih enak:

* `Result<T>` menyimpan `T` atau `AppError` (bukan string doang)
* Tambah `statusCode` kalau error dari server

Kalau kamu mau, aku bisa bikinin template `ApiClient` kecil:

* 1 file `api_client.dart`
* method `getJson/postJson`
* otomatis timeout + decode + error mapping
  yang nanti gampang disambung ke Provider.
