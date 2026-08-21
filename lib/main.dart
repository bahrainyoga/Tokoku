import 'package:flutter/material.dart';
import 'login_screen.dart';

void main() {
  runApp(const TokokuApp());
}

class TokokuApp extends StatelessWidget {
  const TokokuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tokoku',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}