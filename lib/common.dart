import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertask/task(06-05-2026)/fourth.dart';
import 'package:fluttertask/task(06-05-2026)/second.dart';
import 'package:fluttertask/task(06-05-2026)/third.dart';

class CommonScreen extends StatefulWidget {
  const CommonScreen({super.key});

  @override
  State<CommonScreen> createState() => _CommonScreenState();
}

class _CommonScreenState extends State<CommonScreen> {
  DateTime? _lastBackPressed;

  Future<void> _handleBackPress() async {
    final now = DateTime.now();

    if (_lastBackPressed == null ||
        now.difference(_lastBackPressed!) > const Duration(seconds: 2)) {
      _lastBackPressed = now;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Press back again to exit"),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } else {
      SystemNavigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (didPop) return;
        await _handleBackPress();
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Common Screen"),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: const [
              Third(),
              Second(),
              Fourth(),
            ],
          ),
        ),
      ),
    );
  }
}