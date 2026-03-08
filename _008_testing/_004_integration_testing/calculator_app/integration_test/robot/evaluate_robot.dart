import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class EvaluateRobot {
  // WidgetTester adalah alat pengujian yang bisa berinteraksi dengan widget (tap, scroll, enterText, dll).
  final WidgetTester tester;

  // Constructor menerima WidgetTester dari test file utama.
  const EvaluateRobot(
    this.tester,
  );

  // Menyimpan Key yang sama seperti yang ada di kode UI agar robot bisa mencari widget-nya di layar.
  final formulaFieldKey = const ValueKey("formulaField");
  final actionButtonKey = const ValueKey("actionButton");
  final resultKey = const ValueKey("result");

  // Fungsi untuk me-load tampilan UI
  Future<void> loadUI(Widget widget) async {
    // pumpWidget merender widget ke virtual environment testing.
    await tester.pumpWidget(widget);
  }

  // Fungsi untuk mengetik sebuah formula
  Future<void> typeFormula(String formula) async {
    // find.byKey digunakan untuk menemukan letak text field input berdasarkan Key.
    final formulaFieldFinder = find.byKey(formulaFieldKey);
    // tester.tap menyimulasikan sentuhan jari pada text field agar aktif.
    await tester.tap(formulaFieldFinder);
    // tester.enterText menyimulasikan mengetikkan teks (variabel formula) ke kolom tersebut.
    await tester.enterText(formulaFieldFinder, formula);
    // testTextInput.receiveAction menyimulasikan tindakan saat user menekan 'Done' pada keyboard.
    await tester.testTextInput.receiveAction(TextInputAction.done);
  }

  // Fungsi untuk menyimulasikan klik tombol eksekusi ("=")
  Future<void> tapButton() async {
    // menemukan tombol kalkulasi menggunakan Key-nya.
    final actionButtonFinder = find.byKey(actionButtonKey);
    // tester.tap menyimulasikan sentuhan jari pada tombol tersebut.
    await tester.tap(actionButtonFinder);
    // tester.pump() menunggu proses rendering UI selesai (seperti efek ripple/animasi yang terjadi setelah tap).
    await tester.pump();
  }

  // Fungsi untuk memeriksa apakah hasil akhir di layar sama dengan ekspektasi kita.
  Future<void> checkResultText(String result) async {
    // Temukan widget teks hasil dengan Key "result".
    final resultFidner = find.byKey(resultKey);
    // Mengambil wujud Widget tersebut dan di-casting sebagai 'Text' agar bisa dibaca properti datanya.
    final resultWidget = tester.widget<Text>(resultFidner);
    // expect mengatur kondisi: nilai data dalam teks tersebut HARUS sama dengan nilai variabel 'result'.
    expect(resultWidget.data, result);
  }
}
