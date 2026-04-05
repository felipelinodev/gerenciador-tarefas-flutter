import 'package:flutter/material.dart';
import 'lib/theme/app_theme.dart';
import 'lib/screens/task_home_screen.dart';

void main() {
  runApp(const TaskManagerApp());
}

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      debugShowCheckedModeBanner: false,
      // Aplicar tema dark por padrão (conforme design)
      theme:      AppTheme.light,
      darkTheme:  AppTheme.dark,
      themeMode:  ThemeMode.dark, // mudar para .system para seguir o SO
      home: const TaskHomeScreen(),
    );
  }
}
