import 'package:flutter/material.dart';
import 'bitola.dart'; // nome correto do arquivo

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Bitola(), // nome da classe continua Bitola
    );
  }
}