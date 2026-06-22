import 'package:flutter/widgets.dart';
import 'package:useless_tools/core/tools/tool_category.dart';

abstract class ToolPlugin {
  String get id;
  String get name;
  IconData get icon;
  ToolCategory get category;
  Gradient get color;

  Widget build(BuildContext context);
}
