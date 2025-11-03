// lib/main.dart

import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart'; // Import the Welcome Screen

void main() {
  runApp(const MyProfileApp());
}

class MyProfileApp extends StatelessWidget {
  const MyProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp sets up the base for your entire application
    return MaterialApp(
      title: 'My Profile App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // 🎨 Set the primary color for the whole app
        primarySwatch: Colors.teal,
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.teal),
      ),
      // Set the first screen to be displayed
      home: const WelcomeScreen(),
    );
  }
}