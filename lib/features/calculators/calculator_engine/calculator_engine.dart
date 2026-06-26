import 'package:useless_tools/features/calculators/calculator_engine/token_parser.dart';

class CalculatorEngine {
  double calculate(double op1, OperatorToken operator, double op2) {
    switch (operator.symbol) {
      case '+':
        return op1 + op2;
      case '-':
        return op1 - op2;
      case '/':
        return op1 / op2;
      case '×':
        return op1 * op2;
    }
    return 0;
  }

  double solveEquation(String expression) {
    TokenParser tokenParser = TokenParser();
    List<Token> tokens = tokenParser.tokenize(expression);
    List<NumberToken> numbers = [];
    List<OperatorToken> operators = [];
    double res = 0;
    for (Token token in tokens) {
      if (token is NumberToken) numbers.add(token);
      if (token is OperatorToken) operators.add(token);
    }

    while (numbers.isNotEmpty) {
      NumberToken num1 = numbers.first;
      numbers.removeAt(0);
      if (res == 0) {
        res = num1.value;
        continue;
      }
      OperatorToken operator = operators.first;
      operators.removeAt(0);
      res = calculate(res, operator, num1.value);
    }

    return res;
  }

  double solvePercentage(String expression) {
    double num = double.parse(expression);
    return num / 10;
  }
}
