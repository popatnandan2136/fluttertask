import 'package:flutter/material.dart';
import 'package:fluttertask/task(05-05-2026)/first.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: First()
    );
  }
}