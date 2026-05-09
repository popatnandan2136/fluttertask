import 'package:flutter/material.dart';
import 'package:fluttertask/task(04-05-2026)/first.dart';
import 'package:fluttertask/task(06-05-2026)/fourth.dart';
import 'package:fluttertask/task(06-05-2026)/second.dart';
import 'package:fluttertask/task(06-05-2026)/third.dart';

class CommonScreen extends StatelessWidget {
  const CommonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold
      (
        appBar: AppBar(),
        body: SingleChildScrollView
          (
          child:Column
            (
            children:
            [
                Third(),
                Second(),
                Fourth(),
            ],
          ),),

      );
  }
}
