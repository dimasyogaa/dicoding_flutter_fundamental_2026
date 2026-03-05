
# Template SnackBar Flutter (Sesimpel Mungkin)

## 1) Paling simpel (langsung tampil)
```dart
ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(content: Text('Halo SnackBar')),
);
````

---

## 2) Dengan tombol aksi (Undo / Retry)

```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: const Text('Data terhapus'),
    action: SnackBarAction(
      label: 'Undo',
      onPressed: () {
        // TODO: balikin data
      },
    ),
  ),
);
```

---

## 3) Biar gak numpuk (hapus snack sebelumnya dulu)

```dart
final messenger = ScaffoldMessenger.of(context);

messenger.hideCurrentSnackBar();
messenger.showSnackBar(
  const SnackBar(content: Text('SnackBar baru')),
);
```

---

## 4) Helper biar gampang dihafal (fungsi sekali pakai)

```dart
void showMsg(BuildContext context, String msg) {
  final m = ScaffoldMessenger.of(context);
  m.hideCurrentSnackBar();
  m.showSnackBar(SnackBar(content: Text(msg)));
}
```

Pakai:

```dart
showMsg(context, 'Berhasil simpan!');
```

---

## Cheat sheet (hafalan)

* tampilkan: `ScaffoldMessenger.of(context).showSnackBar(...)`
* jangan numpuk: `hideCurrentSnackBar()` dulu
* aksi tombol: `SnackBarAction(...)`

```
```
