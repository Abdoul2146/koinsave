import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Koinsave Login',
      theme: ThemeData(
        // Define the theme primary color as the Koinsave green
        primarySwatch: Colors.green,
        primaryColor: const Color(0xFF4CAF50), // A standard green
        // Use a dark gray for most text as per the theme
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Color(0xFF333333)),
          bodyMedium: TextStyle(color: Color(0xFF333333)),
          titleLarge: TextStyle(
            color: Color(0xFF1E1E1E),
            fontWeight: FontWeight.bold,
          ),
        ),
        useMaterial3: true,
      ),
      home: const KoinsaveLoginScreen(),
    );
  }
}
