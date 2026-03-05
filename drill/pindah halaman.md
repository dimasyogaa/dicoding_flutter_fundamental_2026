
# Navigasi Flutter: Pindah Halaman Bawa Data & Balik Bawa Data (Sesimpel Mungkin)

## Konsep hafalan
- **Kirim data saat pindah**: `Navigator.push(..., MaterialPageRoute(builder: (_) => Page(data)))`
- **Balik bawa data**: `final result = await Navigator.push(...);`
- **Kirim balik data**: `Navigator.pop(context, result)`

---

## 1) Pindah halaman bawa data (Constructor)
### Halaman A (pengirim)
```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => DetailPage(name: 'Yoga', age: 20),
  ),
);
````

### Halaman B (penerima)

```dart
class DetailPage extends StatelessWidget {
  final String name;
  final int age;

  const DetailPage({super.key, required this.name, required this.age});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail')),
      body: Center(child: Text('$name - $age')),
    );
  }
}
```

---

## 2) Balik ke halaman sebelumnya sambil bawa data (return result)

### Halaman A (menunggu hasil)

```dart
final result = await Navigator.push<String>(
  context,
  MaterialPageRoute(builder: (_) => const PickPage()),
);

if (result != null) {
  debugPrint('Hasil dari halaman B: $result');
}
```

### Halaman B (mengirim hasil balik)

```dart
Navigator.pop(context, 'OK');
```

Contoh di tombol:

```dart
ElevatedButton(
  onPressed: () => Navigator.pop(context, 'OK'),
  child: const Text('Kirim & Kembali'),
)
```

---

## 3) Contoh paling lengkap (A -> B bawa data, B -> A balik bawa data)

### PageA

```dart
import 'package:flutter/material.dart';

class PageA extends StatefulWidget {
  const PageA({super.key});

  @override
  State<PageA> createState() => _PageAState();
}

class _PageAState extends State<PageA> {
  String lastResult = '-';

  Future<void> go() async {
    final res = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => const PageB(username: 'Yoga'),
      ),
    );

    if (res != null) {
      setState(() => lastResult = res);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page A')),
      body: Center(child: Text('Result: $lastResult')),
      floatingActionButton: FloatingActionButton(
        onPressed: go,
        child: const Icon(Icons.arrow_forward),
      ),
    );
  }
}
```

### PageB

```dart
import 'package:flutter/material.dart';

class PageB extends StatelessWidget {
  final String username;
  const PageB({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page B')),
      body: Center(child: Text('Hello, $username')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pop(context, 'Berhasil dari B'),
        child: const Icon(Icons.check),
      ),
    );
  }
}
```

---

## Cheat sheet super ringkas

* **A -> B bawa data**: `push(builder: (_) => B(data))`
* **A nunggu data balik**: `final r = await push(...)`
* **B kirim balik**: `pop(context, r)`

```
```
