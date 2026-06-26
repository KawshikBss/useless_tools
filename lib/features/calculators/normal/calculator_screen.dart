import 'package:flutter/material.dart';
import 'package:useless_tools/features/calculators/calculator_engine/calculator_engine.dart';
import 'package:useless_tools/features/calculators/widgets/calculator_layout.dart';
import 'package:useless_tools/features/calculators/widgets/calculator_button.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final CalculatorEngine engine = CalculatorEngine();
  List<String> _history = ['0'];

  @override
  void initState() {
    super.initState();
  }

  _onClear() {
    String lastItem = _history.last;
    lastItem = lastItem.substring(0, lastItem.length - 1);
    if (lastItem.isEmpty) {
      lastItem = '0';
    }
    setState(() {
      _history.last = lastItem;
    });
  }

  _onClearAll() {
    setState(() {
      _history = ['0'];
    });
  }

  _onOperandTap(String value) {
    if (_history[0] == '0') return;
    setState(() {
      _history.last += value;
    });
  }

  _onNumberTap(int value) {
    if (_history[0] == '0') {
      setState(() {
        _history[0] = value.toString();
      });
    } else if (_history.last == '0') {
      setState(() {
        _history.last = value.toString();
      });
    } else {
      setState(() {
        _history.last += value.toString();
      });
    }
  }

  _onPercentageTap() {
    String expression = _history.last;
    double sol = engine.solvePercentage(expression);
    setState(() {
      _history.add(sol.toStringAsFixed(2));
      _history.add('0');
    });
  }

  _onModTap() {
    if (_history.last == '0') return;
    String lastItem = _history.last;
    if (lastItem.startsWith('(-') && lastItem.endsWith(')')) {
      lastItem = lastItem.substring(2, lastItem.length - 1);
    } else {
      lastItem = '(-$lastItem)';
    }
    setState(() {
      _history.last = lastItem;
    });
  }

  _onAnswerTap() {
    String expression = _history.last;
    try {
      double sol = engine.solveEquation(expression);
      setState(() {
        _history.add(sol.toStringAsFixed(2));
        _history.add('0');
      });
    } catch (error) {
      setState(() {
        _history.add('Error with last equation');
        _history.add('0');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return CalculatorLayout(
      history: _history,
      body: GridView.count(
        crossAxisCount: 4,
        childAspectRatio: 1.4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        children: [
          CalculatorButton(
            label: 'C',
            type: ButtonType.action,
            onTap: _onClear,
          ),
          CalculatorButton(
            label: 'AC',
            type: ButtonType.action,
            onTap: _onClearAll,
          ),
          CalculatorButton(
            label: '%',
            type: ButtonType.action,
            onTap: _onPercentageTap,
          ),
          CalculatorButton(
            label: '/',
            type: ButtonType.operand,
            onTap: () => _onOperandTap('/'),
          ),
          CalculatorButton(label: '7', onTap: () => _onNumberTap(7)),
          CalculatorButton(label: '8', onTap: () => _onNumberTap(8)),
          CalculatorButton(label: '9', onTap: () => _onNumberTap(9)),
          CalculatorButton(
            label: '×',
            type: ButtonType.operand,
            onTap: () => _onOperandTap('×'),
          ),
          CalculatorButton(label: '4', onTap: () => _onNumberTap(4)),
          CalculatorButton(label: '5', onTap: () => _onNumberTap(5)),
          CalculatorButton(label: '6', onTap: () => _onNumberTap(6)),
          CalculatorButton(
            label: '-',
            type: ButtonType.operand,
            onTap: () => _onOperandTap('-'),
          ),
          CalculatorButton(label: '1', onTap: () => _onNumberTap(1)),
          CalculatorButton(label: '2', onTap: () => _onNumberTap(2)),
          CalculatorButton(label: '3', onTap: () => _onNumberTap(3)),
          CalculatorButton(
            label: '+',
            type: ButtonType.operand,
            onTap: () => _onOperandTap('+'),
          ),
          CalculatorButton(label: '±', onTap: _onModTap),
          CalculatorButton(label: '0', onTap: () => _onNumberTap(0)),
          CalculatorButton(label: '.', onTap: () => _onOperandTap('.')),
          CalculatorButton(
            label: '=',
            type: ButtonType.operand,
            onTap: _onAnswerTap,
          ),
        ],
      ),
    );
  }
}
