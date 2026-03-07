import 'package:calculator_app/services/math_expression.dart';
import 'package:test/test.dart';

void main() {
  // Mendeklarasikan class service utama yang akan diuji (Unit Test murni)
  // File ini tidak menggunakan Mocking karena merupakan logic layer mandiri.
  late MathExpression mathExpression;

  // setUp akan berjalan satu kali setiap kali sebelum blok test() dimulai.
  // Ini menghindari penggunaan variabel state berulang yang berisiko menumpuk dari test sebelumnya.
  setUp(() {
    mathExpression = MathExpression();
  });

  group("math expression", () {
    test('should return 75.0 when the formula is "3*25".', () {
      // arrange: Menyiapkan variabel konstanta "3*25"
      const String formula = "3*25";

      // act: Menjalankan eksekusi evaluasi fungsi terhadap rumus tersebut secara nyata
      // (tanpa di-mock atau ditiru, karena ini adalah test fungsi inti)
      final eval = mathExpression.evaluate(formula);

      // assert: Memvalidasi apakah library service ini berhasil menghitung matematika secara presisi
      expect(eval, "75.0");
    });

    test(
        'should return throw "Cannot evaluate that formula." when the formula is "math".',
        () {
      // arrange: Menyiapkan string huruf alih-alih angka, yang secara nalar tidak bisa dievaluasi matematiknya
      const String formula = "math";

      // act: Membungkus eksekusinya ke dalam sebuah anonymous function "evalFunc"
      // Kita perlu menyelesaikannya dengan membungkusnya dalam function, karena jika tidak,
      // program test akan crash/error mematikan thread, sebelum sempat divalidasi ke tahap assert()
      evalFunc() => mathExpression.evaluate(formula);

      // assert: Memvalidasi apakah evalFunc melempar eksepsi (throw exception) berupa error
      // yang teksnya adalah "Cannot evaluate that formula."
      expect(evalFunc, throwsA("Cannot evaluate that formula."));
    });
  });
}
