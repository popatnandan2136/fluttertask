import 'package:flutter/material.dart';

class Second extends StatefulWidget {
  const Second({super.key});

  @override
  State<Second> createState() => _SecondState();
}

class _SecondState extends State<Second> {
  bool isHappy=true;
  @override
  Widget build(BuildContext context) {
    return Container(
      child:Column(
        children: [
          Text(isHappy ? "😊 happy" : "😔 Sad"),
          ElevatedButton(onPressed: () {
            setState(() {
              isHappy = !isHappy;
            });
          }, child: Text("ChangeMode"))
        ],
      ),
    );
  }
}
