import 'package:flutter/widgets.dart';
import 'package:latihan_unit_test/services/math_expression.dart';
import 'package:latihan_unit_test/static/evaluate_formula_state.dart';

class MathProvider extends ChangeNotifier {
  final MathExpression _mathExpression;

  MathProvider(this._mathExpression);

  EvaluateFormulaState? _state;
  EvaluateFormulaState? get state => _state;

  void evaluate(String formula) {
    try {
      final value = _mathExpression.evaluate(formula);
      _state = SuccessEvaluate(value);
      notifyListeners();
    } catch (e) {
      _state = FailedEvaluate(e.toString());
      notifyListeners();
    }
  }
}
