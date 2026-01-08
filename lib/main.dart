import 'package:flutter/material.dart';
// Note: If you named your project differently in pubspec.yaml, 
// replace 'modern_todo_app' with your actual project name.
import 'package:modern_todo_app/screens/todo_list_screen.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Modern Todo',
      
      // Defining the Global Theme
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A237E), // Navy Blue
          primary: const Color(0xFF1A237E),
        ),
        // Making the AppBar look consistent across the app
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A237E),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      
      // Pointing to our separate screen file
      home: const TodoListScreen(),
    );
  }
}