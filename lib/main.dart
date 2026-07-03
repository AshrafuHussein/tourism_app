import 'package:flutter/material.dart';
import 'package:tourism_app/features/homepage/presentation/screens/homepage_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tourism App',
      home: const HomePage(),
    );
  }
}
