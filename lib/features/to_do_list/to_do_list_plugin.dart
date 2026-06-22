import 'package:flutter/material.dart';
import 'package:useless_tools/core/tools/tool_category.dart';
import 'package:useless_tools/core/tools/tool_plugin.dart';
import 'package:useless_tools/features/to_do_list/to_do_list_screen.dart';

class ToDoListPlugin extends ToolPlugin {
  @override
  String get id => 'to-do-list';
  @override
  String get name => 'What To Do';
  @override
  IconData get icon => Icons.checklist_rtl_outlined;
  @override
  ToolCategory get category => ToolCategory.productivity;
  @override
  Gradient get color => LinearGradient(
    colors: [Color(0xFF0FA69D), Color(0xFF028183)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  Widget build(BuildContext context) {
    return ToDoListScreen();
  }
}
