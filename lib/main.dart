import 'package:flutter/material.dart';
import 'splash_screen.dart';  // <-- ADD THIS IMPORT
import 'home_screen.dart';
import 'login_screen.dart';

void main() {
  runApp(const CraftyBayApp());
}

class CraftyBayApp extends StatelessWidget {
  const CraftyBayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CraftyBay',
      theme: ThemeData(
        primaryColor: const Color(0xFF0DB2B2),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0DB2B2),
          primary: const Color(0xFF0DB2B2),
        ),
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.grey),
        ),
      ),
      
      // CHANGE THIS LINE TO START AT SPLASH SCREEN
      home: const SplashScreen(),
      
      routes: {
        '/home': (context) => const HomeScreen(),
        '/login': (context) => const LoginScreen(),
      },
    );
  }
}