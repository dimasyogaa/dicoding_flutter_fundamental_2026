import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:latihan_unit_test/provider/math_provider.dart';
import 'package:latihan_unit_test/static/evaluate_formula_state.dart';

class ResultText extends StatelessWidget {
  const ResultText({super.key});

  final textStyle = const TextStyle(
    fontSize: 42,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  @override
  Widget build(BuildContext context) {
    return Consumer<MathProvider>(
      builder: (context, value, child) {
        final text = switch (value.state) {
          SuccessEvaluate(value: var result) => result,
          FailedEvaluate(message: var errorText) => errorText,
          _ => "",
        };
        return switch (text.isNotEmpty) {
          true => Text(text, textAlign: TextAlign.center, style: textStyle),
          _ => const SizedBox.shrink(),
        };
      },
    );
  }
}
