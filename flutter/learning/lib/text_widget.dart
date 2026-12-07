
import 'package:flutter/material.dart';


class StyledText extends StatelessWidget {
  String text;
  Color color;
  StyledText(this.text, this.color, {super.key});
  @override 
  Widget build(context) {
      return Text(
        text,
        style: TextStyle(
          fontSize: 28,
          color: color,
        )
      );
  }
}