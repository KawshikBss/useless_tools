import 'package:flutter/material.dart';
import 'package:useless_tools/core/tools/tool_category.dart';
import 'package:useless_tools/core/tools/tool_plugin.dart';
import 'package:useless_tools/features/dice/dice_screen.dart';

class DicePlugin extends ToolPlugin {
  @override
  String get id => 'dice';
  @override
  String get name => 'Roll';
  @override
  IconData get icon => Icons.casino;
  @override
  ToolCategory get category => ToolCategory.fun;
  @override
  Gradient get color => LinearGradient(
    colors: [Color(0xFFFA8952), Color(0xFFFAD352)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  Widget build(BuildContext context) {
    return DiceScreen();
  }
}
