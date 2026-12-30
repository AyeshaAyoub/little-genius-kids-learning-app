import 'package:flutter/material.dart';

import 'screens/welcome_screen.dart';

void main() {
  runApp(const LittleGeniusApp());
}

class LittleGeniusApp extends StatelessWidget {
  const LittleGeniusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Little Genius',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF8E7),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7657D5)),
      ),
      home: const WelcomeScreen(),
    );
  }
}
