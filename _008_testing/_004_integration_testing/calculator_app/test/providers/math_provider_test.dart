import 'package:calculator_app/providers/math_provider.dart';
import 'package:calculator_app/services/math_expression.dart';
import 'package:calculator_app/static/evaluate_formula_state.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

// Membuat class tiruan (mock) dari MathExpression menggunakan Mocktail.
// MOCKING: Memungkinkan kita mengatur perilaku objek MathExpression tanpa mengeksekusi kode didalamnya.
class MockMathExpression extends Mock implements MathExpression {}

void main() {
  // Deklarasi variabel untuk class mock (tiruan)
  late MockMathExpression mathExpression;
  // Deklarasi variabel untuk class MathProvider yang akan kita uji
  late MathProvider mathProvider;

  // Menyiapkan beberapa data konstan untuk pengujian
  const String successFormula = "3*25";
  const String failureFormula = "math";
  const String resultOfSuccess = "75.0";
  const String resultOfError = "Cannot evaluate that formula.";

  // metode setUp() akan dijalankan secara otomatis sebelum setiap pengujian (fungsi test).
  // Berguna untuk mereset objek agar setiap pengujian berjalan independen tanpa gangguan pengujian lain.
  setUp(() {
    // Menginisialisasi objek mock
    mathExpression = MockMathExpression();
    // Memasukkan objek mock ke dalam MathProvider (Dependency Injection)
    mathProvider = MathProvider(mathExpression);
  });

  group("math provider", () {
    test('should return null when provider initialize.', () {
      // Memeriksa state (kondisi) awal dari provider. Seharusnya bernilai null saat pertama kali dibuat.
      final initState = mathProvider.state;

      // Memastikan dan memvalidasi bahwa state awal benar-benar null
      expect(initState, null);
    });

    test('should return SuccessEvaluate type when formula is right.', () async {
      // arrange: Tahap mengatur perilaku dari objek tiruan (mock)
      // ketika fungsi evaluate() pada mock dipanggil dengan variabel successFormula,
      // kembalikan hasil seolah-olah berhasil yaitu: resultOfSuccess
      when(() => mathExpression.evaluate(successFormula))
          .thenReturn(resultOfSuccess);

      // act: Tahap mengeksekusi fungsi yang ingin diuji
      // Memanggil fungsi evaluate pada provider secara nyata
      mathProvider.evaluate(successFormula);
      final state = mathProvider.state;

      // assert: Tahap verifikasi hasil dari fungsi yang dieksekusi
      // Memeriksa apakah state berubah menjadi tipe data SuccessEvaluate
      expect(state, isA<SuccessEvaluate>());
    });

    test('should return 75 when formula is right.', () async {
      // arrange: Tahap persiapan untuk mengatur mock agar mengembalikan nilai sukses
      when(() => mathExpression.evaluate(successFormula))
          .thenReturn(resultOfSuccess);

      // act: Tahap melakukan pemanggilan fungsi mengevaluasi rumus yang benar
      mathProvider.evaluate(successFormula);
      final state = mathProvider.state;

      // assert: Memastikan state memiliki nilai SuccessEvaluate dengan hasil string '75.0'
      expect(state, equals(SuccessEvaluate(resultOfSuccess)));
    });

    test('should return FailedEvaluate type when formula is wrong.', () {
      // arrange: Mengatur mock agar melempar error (throw exception) ketika diberikan input yang salah
      when(() => mathExpression.evaluate(failureFormula))
          .thenThrow(resultOfError);

      // act: Mencoba mengeksekusi evaluate dengan rumus yang salah dan diharapkan akan gagal
      mathProvider.evaluate(failureFormula);

      // assert: Memastikan state berubah secara tepat menjadi tipe FailedEvaluate
      final state = mathProvider.state;
      expect(state, isA<FailedEvaluate>());
    });

    test(
        'should return "Cannot evaluate that formula." Error when formula is wrong.',
        () {
      // arrange: Mengatur skenario mock di mana evaluasi rumus menghasilkan error
      when(() => mathExpression.evaluate(failureFormula))
          .thenThrow(resultOfError);

      // act: Menjalankan eksekusi rumus salah tersebut pada mathProvider
      mathProvider.evaluate(failureFormula);

      // assert: Memastikan pesan error spesifik yang ditangkap oleh provider persis dengan yang diharapkan
      final state = mathProvider.state;
      expect(state, FailedEvaluate(resultOfError));
    });
  });
}
