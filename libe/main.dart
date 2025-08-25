import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(const YemenTreasuresApp());
}

class YemenTreasuresApp extends StatelessWidget {
  const YemenTreasuresApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "دليل معتز لكنوز اليمن",
      theme: ThemeData(
        primaryColor: Color(0xFF8B4513),
      ),
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}