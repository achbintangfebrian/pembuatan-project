import 'package:flutter/material.dart';
import 'main_screen.dart';

void main() {
  runApp(const SmartChickenFeederApp());
}

class SmartChickenFeederApp extends StatelessWidget {
  const SmartChickenFeederApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Chicken Feeder',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const MainScreen(),
    );
  }
}


