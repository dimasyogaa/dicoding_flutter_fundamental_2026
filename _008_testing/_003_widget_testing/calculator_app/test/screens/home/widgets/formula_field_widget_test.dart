import 'package:calculator_app/screens/home/widgets/formula_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Key digunakan sebagai identitas unik untuk widget agar mudah dicari (Find) saat pengujian
  const key = Key("FormulaField");
  // Controller untuk mengontrol teks yang dimasukkan ke dalam TextFormField
  late TextEditingController textEditingController;
  // Widget representasi dari sebuah layar yang akan kita reka ulang di environment pengujian
  late Widget widget;

  // setUp dipanggil setiap kali sebelum satu blok testWidgets berjalan.
  // Berguna untuk mengembalikan state menjadi bersih/baru.
  setUp(() {
    textEditingController = TextEditingController();

    // Kita harus selalu membungkus widget dengan minimal MaterialApp dan Material
    // agar widget Flutter mengenali tema dan gaya teks dasar saat dirender di test environment
    widget = MaterialApp(
      home: Material(
        child: FormulaField(
          key: key,
          tecFormula: textEditingController,
        ),
      ),
    );
  });

  group('formula field widget', () {
    testWidgets("have a DecoratedBox and TextFormField", (tester) async {
      // tester.pumpWidget berfungsi me-render UI dari variabel `widget` ke dalam virtual screen
      await tester.pumpWidget(widget);

      // find.byType digunakan untuk mencari tipe widget di dalam layar
      final decoratedBox = find.byType(DecoratedBox);
      final textFormField = find.byType(TextFormField);

      // expect digunakan untuk memvalidasi (assert) bahwa widget tersebut benar-benar ada.
      // findsOneWidget memastikan hanya ada tepat 1 widget tersebut yang tergambar di layar
      expect(decoratedBox, findsOneWidget);
      expect(textFormField, findsOneWidget);
    });

    testWidgets("have a DecoratedBox with styles", (tester) async {
      await tester.pumpWidget(widget);

      // Mencari widget spesifik yaitu DecoratedBox
      final decoratedBoxFinder = find.byType(DecoratedBox);

      // Mengambil instance asli dari widget tersebut agar bisa kita periksa propertinya (attributes-nya)
      final decoratedBox = tester.widget<DecoratedBox>(decoratedBoxFinder);

      // Mendefinisikan gaya yang diharapkan (expected value)
      final border = Border.all(width: 2);
      final borderRadius = BorderRadius.circular(10);

      // Mengekstrak properti decoration dari objek DecoratedBox
      final boxDecoration = (decoratedBox.decoration as BoxDecoration);

      // Melakukan validasi apakah border dan border-radius dari desain UI sudah sama seperti yang diharapkan
      expect(boxDecoration.border, border);
      expect(boxDecoration.borderRadius, borderRadius);
    });

    testWidgets(
        "have a TextFormField with styles, like placeholder text and size",
        (tester) async {
      const String hintPlaceholder = "Write a formula.";
      const int fontSize = 32;

      await tester.pumpWidget(widget);

      // TextField adalah widget dasar dari TextFormField, sehingga kita bisa mencarinya menggunakan byType(TextField).
      final textFormFieldFinder = find.byType(TextField);
      final textFormFieldWidget = tester.widget<TextField>(textFormFieldFinder);

      // Memeriksa dan memvalidasi tipe desian/gaya dari TextFormField (seperti placeholder hintText dan ukurannya)
      expect(textFormFieldWidget.decoration?.hintText, hintPlaceholder);
      expect(textFormFieldWidget.style?.fontSize, fontSize);
      // Memeriksa minimal dan maksimal baris pada text field (multiline check)
      expect(textFormFieldWidget.maxLines, 3);
      expect(textFormFieldWidget.minLines, 3);
    });

    // Perlu dicatat: Blok testWidgets yang persis sama dengan di atas ini (sebelumnya) telah diapus
    // karena hanya merupakan pengulangan kode uji coba.

    testWidgets("have to write some text", (tester) async {
      const text = "2*2"; // Teks simulasi yang akan diketik
      await tester.pumpWidget(widget);

      final textFormField = find.byType(TextFormField);

      // tester.enterText memungkinkan test mengetik sebuah teks otomatis secara simulasi pada Widget TextFormField
      await tester.enterText(textFormField, text);

      // Karena TextFormField dikendalikan oleh "textEditingController" di bagian awal,
      // kita memvalidasi apakah controller tersebut berhasil menangkap teks simulasi yang diketikkan pengguna tadi.
      expect(textEditingController.text, text);
    });
  });
}
