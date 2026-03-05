import 'package:flutter/material.dart';
import 'package:lab_provider_counter_app/provider/counter_provider.dart';
import 'package:provider/provider.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter (Provider Best Practice)')),
      body: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _HeavyHeader(), // tidak rebuild
            SizedBox(height: 16),
            _CounterText(), // rebuild hanya saat count berubah
            SizedBox(height: 16),
            _CounterButtons(), // tidak rebuild saat count berubah
          ],
        ),
      ),
    );
  }
}

class _CounterText extends StatelessWidget {
  const _CounterText();

  @override
  Widget build(BuildContext context) {
    final count = context.select<CounterProvider, int>((p) => p.count);

    return Text(
      '$count',
      style: const TextStyle(fontSize: 56, fontWeight: FontWeight.bold),
    );
  }
}

class _CounterButtons extends StatelessWidget {
  const _CounterButtons();

  @override
  Widget build(BuildContext context) {
    final counter = context.read<CounterProvider>();

    return Wrap(
      spacing: 12,
      children: [
        ElevatedButton(onPressed: counter.decrement, child: const Text('-')),
        ElevatedButton(onPressed: counter.increment, child: const Text('+')),
        OutlinedButton(onPressed: counter.reset, child: const Text('Reset')),
      ],
    );
  }
}

/// Contoh widget “berat” yang tidak perlu rebuild saat count berubah
class _HeavyHeader extends StatelessWidget {
  const _HeavyHeader();

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Hanya angka yang rebuild',
      style: TextStyle(fontSize: 18),
    );
  }
}

/**
 * Kenapa ini “best practice” performa?

select bikin listener lebih sempit (hanya int count), bukan seluruh object provider.

read untuk tombol memastikan tombol nggak ikut rebuild.

Struktur widget dipotong kecil-kecil + const supaya Flutter bisa mengoptimalkan rendering.
 */
