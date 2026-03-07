import 'package:calculator_app/providers/math_provider.dart';
import 'package:calculator_app/screens/home/home_screen.dart';
import 'package:calculator_app/screens/home/widgets/action_button_widget.dart';
import 'package:calculator_app/screens/home/widgets/formula_field_widget.dart';
import 'package:calculator_app/screens/home/widgets/result_text_widget.dart';
import 'package:calculator_app/static/evaluate_formula_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';

// Membuat class mock (tiruan) untuk MathProvider menggunakan fitur dari package mocktail.
// MOCKING: Hal ini berfungsi agar kita tidak perlu menggunakan provider asli beserta logikanya,
// melainkan menggunakan versi tiruan yang perilakunya bisa kita atur spesifik untuk tes antarmuka (UI).
class MockMathProvider extends Mock implements MathProvider {}

void main() {
  // Mendeklarasikan variabel untuk class mock provider yang sudah kita buat
  late MockMathProvider mathProvider;
  // Mendeklarasikan widget utama yang akan di-test
  late Widget widget;

  // setUp() berjalan sebelum tiap blok testWidgets() dimulai.
  // Berguna untuk menginisialisasi ulang state yang bersih untuk setiap tes secara otomatis.
  setUp(() {
    mathProvider = MockMathProvider();

    // Membungkus HomeScreen dalam MaterialApp dan ChangeNotifierProvider
    // agar widget tersebut mendapatkan provider tiruan (mock) bukan mendapatkan provider aslinya.
    widget = MaterialApp(
      home: ChangeNotifierProvider<MathProvider>(
        create: (context) => mathProvider,
        child: const HomeScreen(),
      ),
    );
  });

  group('home screen', () {
    testWidgets(
        "have every component, like AppBar, FormulaField, ActionButton, and ResultText when first launch",
        (tester) async {
      // tester.pumpWidget() berfungsi untuk merender (membangun) widget yang ingin diuji ke dalam virtual environment.
      await tester.pumpWidget(widget);

      // Mencari berbagai widget di dalam layar berdasarkan tipe class-nya
      final appBarFinder = find.byType(AppBar);
      final formulaFieldFinder = find.byType(FormulaField);
      final actionButtonFinder = find.byType(ActionButton);
      final resultTextFinder = find.byType(ResultText);

      // Memastikan bahwa semua widget penting tersebut benar-benar ada dan ditemukan sebanyak tepat satu kali (findsOneWidget)
      expect(appBarFinder, findsOneWidget);
      expect(formulaFieldFinder, findsOneWidget);
      expect(actionButtonFinder, findsOneWidget);
      expect(resultTextFinder, findsOneWidget);

      // Mencari widget Text spesifik yang posisinya berada di dalam AppBar
      final textInAppBarFinder = find.descendant(
        of: appBarFinder,
        matching: find.byType(Text),
      );
      final textInAppBar = tester.widget<Text>(textInAppBarFinder);
      // Memastikan tulisan pada judul AppBar adalah "Calculator App"
      expect(textInAppBar.data, "Calculator App");

      // Mencari widget TextFormField yang posisinya berada di dalam FormulaField
      final textFormFieldFinder = find.descendant(
        of: formulaFieldFinder,
        matching: find.byType(TextFormField),
      );
      final textFormFieldWidget =
          tester.widget<TextFormField>(textFormFieldFinder);
      // Memastikan bahwa pada saat awal aplikasi dibuka, text input untuk rumus masih kosong (isEmpty)
      expect(textFormFieldWidget.controller!.text, isEmpty);

      // Mencari widget Text yang terdapat di dalam ActionButton
      final textInActionButtonFinder = find.descendant(
        of: actionButtonFinder,
        matching: find.byType(Text),
      );
      final textInActionButton = tester.widget<Text>(textInActionButtonFinder);
      // Memastikan tombol eksekusi memiliki tulisan "Execute"
      expect(textInActionButton.data, "Execute");

      // Mencari widget SizedBox di dalam ResultText yang menandakan hasil evaluasi rumus masih kosong (belum ada angka)
      final sizedBoxWithinResultTextFinder = find.descendant(
        of: resultTextFinder,
        matching: find.byType(SizedBox),
      );
      // Memastikan komponen kosong (SizedBox) tersebut ter-render dengan benar
      expect(sizedBoxWithinResultTextFinder, findsOneWidget);
    });

    testWidgets("write a right formula and execute the button", (tester) async {
      const rightFormula = "3*25";
      const rightEvaluate = "75.0";

      // MOCKING ARRANGE: Kita mengatur agar ketika 'mathProvider.state' dipanggil,
      // ia (objek tiruan ini) akan mensimulasikan status sukses melalui objek SuccessEvaluate dengan hasil "75.0".
      // Hal ini memutus ketergantungan UI test pada proses matematika di belakang layar (backend/services asli).
      when(() => mathProvider.state).thenReturn(SuccessEvaluate(rightEvaluate));

      // Build (render) UI aplikasi di virtual environment terlebih dahulu
      await tester.pumpWidget(widget);

      // Mencari area input khusus pengguna untuk mengetik rumus (FormulaField)
      final formulaFieldFinder = find.byType(FormulaField);
      final editableTextFinder = find.descendant(
        of: formulaFieldFinder,
        matching: find.byType(EditableText),
      );
      // Mensimulasikan pengguna manusia mengetik "3*25" ke dalam text field tersebut
      await tester.enterText(editableTextFinder, rightFormula);
      // Setiap terjadi perubahan (mengetik/animasi/state), gunakan tester.pump() agar UI merender ulang
      await tester.pump();

      // Mencari tombol eksekusi lalu mensimulasikan pengguna mengekliknya
      final actionButtonFinder = find.byType(ActionButton);
      await tester.tap(actionButtonFinder);
      // Render ulang layar lagi setelah mengeklik tombol
      await tester.pump();

      // Mengecek apakah hasil angka yang ditampilkan pada (ResultText) di UI sesuai harapan
      final resultTextFinder = find.byType(ResultText);
      final textWithinResultTextFinder = find.descendant(
        of: resultTextFinder,
        matching: find.byType(Text),
      );
      final text = tester.widget<Text>(textWithinResultTextFinder);
      // Memastikan teks yang tampil ke pengguna ("75.0") sama tepat dengan angka mocking kita di atas
      expect(text.data, rightEvaluate);
    });

    testWidgets("write a wrong formula and execute the button", (tester) async {
      const wrongFormula = "Math";
      const wrongEvaluate = "Cannot evaluate that formula.";

      // MOCKING ARRANGE: Mengatur provider agar seolah-olah mengembalikan status kegagalan (FailedEvaluate)
      // dengan berisikan pesan error "Cannot evaluate that formula."
      when(() => mathProvider.state).thenReturn(FailedEvaluate(wrongEvaluate));

      // Build (render) UI aplikasi
      await tester.pumpWidget(widget);

      // Mencari widget tempat input text rumus
      final formulaFieldFinder = find.byType(FormulaField);
      final editableTextFinder = find.descendant(
        of: formulaFieldFinder,
        matching: find.byType(EditableText),
      );
      // Mensimulasikan pengguna mengetik tulisan invalid ("Math")
      await tester.enterText(editableTextFinder, wrongFormula);
      await tester.pump(); // Render ulang screen setelah mengetik

      // Mengklik tombol eksekusi (Execute)
      final actionButtonFinder = find.byType(ActionButton);
      await tester.tap(actionButtonFinder);
      await tester.pump(); // Render ulang screen setelah diklik

      // Mengecek elemen text yang menampilkan hasil pesan error di UI layar pengguna
      final resultTextFinder = find.byType(ResultText);
      final textWithinResultTextFinder = find.descendant(
        of: resultTextFinder,
        matching: find.byType(Text),
      );
      final text = tester.widget<Text>(textWithinResultTextFinder);
      // Memastikan pesan error yang tertera di UI sama persis dengan yang diatur di dalam mock di awal pengujian ini
      expect(text.data, wrongEvaluate);
    });
  });
}
