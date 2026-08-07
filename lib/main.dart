import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
          
        body: Container(
            decoration: BoxDecoration(
        gradient: LinearGradient(
      colors: [
        Color.fromARGB(201, 76, 175, 79),
        Color.fromARGB(206, 0, 150, 135),
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
  ),
  child: Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          '💬',
          style: TextStyle(
            fontSize: 80,
          ),
        ),

        const SizedBox(height: 20),

        const Text(
          'ChatFlow',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 10),

        const Text(
          'Votre messagerie moderne',
          style: TextStyle(
            fontSize: 16,
            color: Colors.white70,
          ),
        ),
      ],
    ),
  ),
),
      ),
    );
  }
}