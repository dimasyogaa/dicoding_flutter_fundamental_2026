import 'package:calculator_app/calculator_app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'robot/evaluate_robot.dart';

void main() {
  // Menandakan bahwa ini adalah sebuah Integration Test.
  // Ini memastikan testing berjalan di environment perangkat asli atau emulator.
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // testWidgets digunakan untuk menjalankan pengujian layaknya manusia berinteraksi dengan layar.
  testWidgets("integrate all feature", (tester) async {
    // Menginisialisasi Robot (helper class) yang akan menjalankan langkah-langkah testing.
    final evaluateRobot = EvaluateRobot(tester);

    // load ui
    // Memuat aplikasi utama ke dalam environment testing sehingga tampil di layar (virtual).
    await evaluateRobot.loadUI(const CalculatorApp());

    // typing a right formula and execute it
    // Skenario 1: Menulis perhitungan yang benar
    // Robot mengetik "3*25" pada text field
    await evaluateRobot.typeFormula("3*25");
    // Robot menekan tombol eksekusi ("=")
    await evaluateRobot.tapButton();
    // Robot memeriksa apakah hasil yang muncul di layar adalah "75.0"
    await evaluateRobot.checkResultText("75.0");

    // typing a wrong formula and execute it
    // Skenario 2: Menulis input yang salah/tidak valid
    // Robot mengetik teks sembarangan "Math"
    await evaluateRobot.typeFormula("Math");
    // Robot menekan tombol eksekusi ("=")
    await evaluateRobot.tapButton();
    // Robot memeriksa apakah error message yang benar ditampilkan di layar
    await evaluateRobot.checkResultText("Cannot evaluate that formula.");
  });
}
