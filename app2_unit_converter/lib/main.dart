import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const StudentToolsApp());
}

class StudentToolsApp extends StatelessWidget {
  const StudentToolsApp({super.key});

  static const _purple = Color(0xFF4B2FB8);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Unit & CGPA Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5B3FD6)),
        appBarTheme: const AppBarTheme(
          backgroundColor: _purple,
          foregroundColor: Colors.white,
        ),
        tabBarTheme: const TabBarThemeData(
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}