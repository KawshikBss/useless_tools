import 'package:useless_tools/core/tools/tool_plugin.dart';
import 'package:useless_tools/features/calculators/normal/calculator_plugin.dart';
import 'package:useless_tools/features/dice/dice_plugin.dart';
import 'package:useless_tools/features/notes/notes_plugin.dart';
import 'package:useless_tools/features/to_do_list/to_do_list_plugin.dart';

class ToolRegistry {
  static final List<ToolPlugin> plugins = [
    DicePlugin(),
    ToDoListPlugin(),
    NotesPlugin(),
    CalculatorPlugin(),
  ];
}
