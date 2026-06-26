import 'package:flutter/material.dart';
import 'package:useless_tools/core/tools/tool_category.dart';
import 'package:useless_tools/core/tools/tool_plugin.dart';
import 'package:useless_tools/features/calculators/normal/calculator_screen.dart';

class CalculatorPlugin extends ToolPlugin {
  @override
  String get id => 'calculator';
  @override
  String get name => 'Calculator';
  @override
  IconData get icon => Icons.calculate_rounded;
  @override
  ToolCategory get category => ToolCategory.calculators;
  @override
  Gradient get color => LinearGradient(
    colors: [Color(0xFF03AED2), Color(0xFF285A48)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  Widget build(BuildContext context) {
    return CalculatorScreen();
  }
}
