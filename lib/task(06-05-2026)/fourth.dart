import 'package:flutter/material.dart';

class Fourth extends StatefulWidget {
  const Fourth({super.key});

  @override
  State<Fourth> createState() => _FourthState();
}

class _FourthState extends State<Fourth> {
  int likes=0;
  @override
  Widget build(BuildContext context) {
    return Container(
      child:  Center(
        child: Column(
          children: [
            Text("Likes: $likes"),
            ElevatedButton(onPressed: () {
              setState(() {
                likes++;
              });
            }, child: Text("Like")),
          ],
        ),
      ),
    );
  }
}
