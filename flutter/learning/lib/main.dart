import 'package:flutter/material.dart';
import 'package:learning/imagechange_widget.dart';
import 'package:learning/text_widget.dart';

void main() {
  var colors = [Color.fromARGB(255, 26, 2, 80), Color.fromARGB(255, 45, 7, 98)];
  runApp(MaterialApp(home: Scaffold(body: GradientContainer(colors))));
}

class GradientContainer extends StatelessWidget {
  List<Color> colors;
  GradientContainer(this.colors, {super.key});

  @override
  Widget build(ctx) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.topRight,
        ),
      ),
      child: Center(child: SelectRoller()),
    );
  }
}
