import 'package:flutter/material.dart';
import 'package:fluttertask/task(06-05-2026)/fourth.dart';
import 'package:fluttertask/task(06-05-2026)/second.dart';

class Third extends StatefulWidget {
  const Third({super.key});

  @override
  State<Third> createState() => _ThirdState();
}

class _ThirdState extends State<Third> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child:  Padding(
        padding: const EdgeInsets.all(18.0),
        child: Container(
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Row(
              children: [
                CircleAvatar(backgroundImage: AssetImage("assets/user.png",),radius: 40,),
                Row(
                  children: [
                    Center(
                      child: Column(
                        children: [
                          SizedBox(height:20, width: 10,),
                          Text("Nandan",style: TextStyle(fontWeight: FontWeight.bold),),
                          Text("Flutter Developer",style: TextStyle(color: Colors.grey),),
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          color: Colors.lightBlueAccent,
          width: MediaQuery.of(context).size.width,
          height: 100,
        ),
      ),
    );
  }
}
