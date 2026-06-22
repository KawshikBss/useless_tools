import 'package:flutter/material.dart';
import 'package:useless_tools/core/tools/tool_registry.dart';
import 'package:useless_tools/features/main/widgets/tool_card.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
              ),

              itemCount: ToolRegistry.plugins.length,
              padding: EdgeInsets.all(16),

              itemBuilder: (context, index) {
                final tool = ToolRegistry.plugins[index];

                return ToolCard(plugin: tool);
              },
            ),
          ),
        ],
      ),
    );
  }
}
