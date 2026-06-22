import 'package:flutter/material.dart';
import 'package:useless_tools/core/tools/tool_category.dart';
import 'package:useless_tools/core/tools/tool_plugin.dart';
import 'package:useless_tools/features/notes/notes_screen.dart';

class NotesPlugin extends ToolPlugin {
  @override
  String get id => 'notes';
  @override
  String get name => 'Notes';
  @override
  IconData get icon => Icons.note_rounded;
  @override
  ToolCategory get category => ToolCategory.productivity;
  @override
  Gradient get color => LinearGradient(
    colors: [Color(0xFF8C5C32), Color(0xFFD9A577)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  Widget build(BuildContext context) {
    return NotesScreen();
  }
}
