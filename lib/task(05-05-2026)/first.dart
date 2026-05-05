import 'package:flutter/material.dart';

class First extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("First Flutter Project"),),
        body: Center(
          child: Column(
            children: [
              Image.network("https://shop.amul.com/s/62fa94df8c13af2e242eba16/69c813dd0d3e9898c99f7cd7/01-hero-image_amul-high-protein-wheat-flour-195kg-360x360.png",height: 100),
              Text("Amul High Protein Atta",style: TextStyle(backgroundColor: Colors.red,color: Colors.blue),),

              Image.network("https://m.media-amazon.com/images/I/41027r804gL.jpg",height: 100 ),
              Text("Amul Fruit & Nut Dark Chocolate ₹200",style: TextStyle(backgroundColor: Colors.red,color: Colors.blue),),

              Image.network("https://m.media-amazon.com/images/I/71h+v6GokaL.jpg",height: 100 ),
              Text("Amul Cow Ghee Jar. 5% OFF. Amul Cow Ghee Jar ₹320",style: TextStyle(backgroundColor: Colors.red,color: Colors.blue),),

              Image.network("https://m.media-amazon.com/images/I/71B+EBUmXhL.jpg",height: 100 ),
              Text("Amul Creami Cheese Spread ₹109",style: TextStyle(backgroundColor: Colors.red,color: Colors.blue),),

              Image.network("https://m.media-amazon.com/images/I/617HsXU0vDL.jpg",height: 100 ),
              Text("Amul Happy Treats Cheese Poppons ₹170",style: TextStyle(backgroundColor: Colors.red,color: Colors.blue),),
            ],
          ),
        ),
      ),
    );
  }

}