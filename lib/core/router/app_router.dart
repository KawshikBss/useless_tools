import 'package:go_router/go_router.dart';
import 'package:useless_tools/core/tools/tool_registry.dart';
import 'package:useless_tools/features/main/main_screen.dart';

GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => MainScreen()),
    ...ToolRegistry.plugins.map(
      (tool) => GoRoute(
        path: '/${tool.id}',
        builder: (context, state) => tool.build(context),
      ),
    ),
  ],
);
