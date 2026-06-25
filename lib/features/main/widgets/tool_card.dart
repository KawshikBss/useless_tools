import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:useless_tools/core/tools/tool_plugin.dart';

class ToolCard extends StatelessWidget {
  final ToolPlugin plugin;
  const ToolCard({super.key, required this.plugin});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push('/${plugin.id}');
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: plugin.color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(25),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(plugin.icon, color: Colors.white, size: 60),
            const SizedBox(height: 10),
            Text(
              plugin.name,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
