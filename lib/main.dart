import 'package:flutter/material.dart';
import 'package:fluttertask/common.dart';
import 'package:fluttertask/task(04-05-2026)/first.dart';
import 'package:fluttertask/task(06-05-2026)/fourth.dart';
import 'package:fluttertask/task(06-05-2026)/second.dart';
import 'package:fluttertask/task(06-05-2026)/third.dart';
import 'package:fluttertask/task(08-05-2026)/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp
      (
      // home: First()
      // home: Second()
      // home: CommonScreen()
      // home: Fourth()
      home: LoginScreen(),
    );
  }
}