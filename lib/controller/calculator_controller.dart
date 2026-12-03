import 'package:math_expressions/math_expressions.dart';

class CaculatorController {

  String question = "0";
  String answer = "0";

  List<String> buttons = [
    "C", "DEL", "%", "/",
    "9", "8", "7", "*",
    "6", "5", "4", "-",
    "3", "2", "1", "+",
    "0", ".", "ANS", "=",
  ];

  void calculate() {
    ExpressionParser p = GrammarParser();
    Expression expression = p.parse(question);
    var context = ContextModel();
    var eavluator = RealEvaluator(context);
    num result = eavluator.evaluate(expression);
    answer = result.toString();
  }

}
