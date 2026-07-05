import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const BloomBeautyApp());
}

class BloomBeautyApp extends StatelessWidget {
  const BloomBeautyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bloom Beauty',
      theme: ThemeData(
        colorSchemeSeed: Colors.pink,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}