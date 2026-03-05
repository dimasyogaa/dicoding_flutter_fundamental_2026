Berikut template **form Flutter** dalam format **Markdown (.md)** yang **sesimpel mungkin** dan gampang dihafal.


# Template Form Flutter (Sesimpel Mungkin)

## 1) Paling minimal (TextField + tombol)
> Cocok untuk input cepat tanpa validasi bawaan.

```dart
import 'package:flutter/material.dart';

class SimpleFormPage extends StatefulWidget {
  const SimpleFormPage({super.key});

  @override
  State<SimpleFormPage> createState() => _SimpleFormPageState();
}

class _SimpleFormPageState extends State<SimpleFormPage> {
  final nameC = TextEditingController();

  @override
  void dispose() {
    nameC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple Form')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameC,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final name = nameC.text.trim();
                // TODO: pakai datanya
                debugPrint('Nama: $name');
              },
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
````

---

## 2) Template yang umum dipakai (Form + validator)

> Ini yang paling sering dipakai di proyek: ada validasi, gampang dikembangkan.

### Pola hafalan:

* `final _formKey = GlobalKey<FormState>();`
* `Form(key: _formKey, child: ...)`
* tiap input: `TextFormField(validator: ...)`
* submit: `if (_formKey.currentState!.validate()) { ... }`

```dart
import 'package:flutter/material.dart';

class FormTemplatePage extends StatefulWidget {
  const FormTemplatePage({super.key});

  @override
  State<FormTemplatePage> createState() => _FormTemplatePageState();
}

class _FormTemplatePageState extends State<FormTemplatePage> {
  final _formKey = GlobalKey<FormState>();
  final emailC = TextEditingController();
  final passC = TextEditingController();

  @override
  void dispose() {
    emailC.dispose();
    passC.dispose();
    super.dispose();
  }

  void submit() {
    if (_formKey.currentState!.validate()) {
      final email = emailC.text.trim();
      final pass = passC.text;
      debugPrint('Email: $email, Pass: $pass');
      // TODO: kirim ke API / simpan / dll
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Template')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: emailC,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  final value = (v ?? '').trim();
                  if (value.isEmpty) return 'Email wajib diisi';
                  if (!value.contains('@')) return 'Email tidak valid';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: passC,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
                validator: (v) {
                  final value = v ?? '';
                  if (value.isEmpty) return 'Password wajib diisi';
                  if (value.length < 6) return 'Minimal 6 karakter';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: submit,
                  child: const Text('Submit'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

---

## 3) Cheat sheet (biar cepat hafal)

* **Tanpa validasi** → `TextField`
* **Dengan validasi** → `Form + TextFormField + validator`
* **Submit aman** → `if (_formKey.currentState!.validate())`

---

## 4) Versi super ringkas (inti doang)

```dart
final _formKey = GlobalKey<FormState>();
final c = TextEditingController();

Form(
  key: _formKey,
  child: Column(
    children: [
      TextFormField(
        controller: c,
        validator: (v) => (v ?? '').isEmpty ? 'Wajib' : null,
      ),
      ElevatedButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            debugPrint(c.text);
          }
        },
        child: const Text('OK'),
      )
    ],
  ),
);
