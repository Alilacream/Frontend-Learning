import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: Scaffold(
      body: GradientContainer()
    )
  ));
}

class GradientContainer extends StatelessWidget{
  @override
  Widget build(ctx) {
  return Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [
            Color.fromARGB(255, 26, 2, 80),
            Color.fromARGB(255, 45, 7, 98),
          ],
          begin: Alignment.topLeft,
          end: Alignment.topRight
          )
        ),
        child: const Center(
        child: Text( 
          "Hello my first flutter app",
          style: TextStyle(fontSize: 28, color: Colors.white),
          )));
  }
}