sealed class Token {}

class NumberToken extends Token {
  final double value;
  NumberToken({required this.value});
  @override
  String toString() {
    return value.toString();
  }
}

class OperatorToken extends Token {
  final String symbol;
  OperatorToken({required this.symbol});
  @override
  String toString() {
    return symbol;
  }
}

class TokenParser {
  List<String> operators = ['+', '-', '/', '×'];
  List<String> brackets = ['(', ')'];
  List<Token> tokenize(String expression) {
    if (operators.contains(expression[0]) ||
        (expression.startsWith('(') && operators.contains(expression[1]))) {
      expression += '0';
    }
    List<Token> tokens = [];
    String lastNumber = '';
    for (int i = 0; i < expression.length; i++) {
      String item = expression[i];
      if (brackets.contains(item)) continue;
      if (operators.contains(item)) {
        double number = double.parse(lastNumber);
        tokens.add(NumberToken(value: number));
        tokens.add(OperatorToken(symbol: item));
        lastNumber = '';
      } else {
        lastNumber += item;
      }
    }
    double number = double.parse(lastNumber);
    tokens.add(NumberToken(value: number));
    return tokens;
  }
}
