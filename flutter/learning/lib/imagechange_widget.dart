import 'package:flutter/material.dart';

import 'dart:math';

final randomizer = Random();

class SelectRoller extends StatefulWidget {
  @override
  State<SelectRoller> createState() {
    return _DiceRollerContainer();
  }
}

String activeImage = "images/pc_1.jpeg";

class _DiceRollerContainer extends State<SelectRoller> {
  void rollSelection() {
    int random = randomizer.nextInt(3) + 1; // +1 car le 3 c'est de 0 - 2
    setState(() {
      activeImage = 'images/pc_$random.jpeg';
    });
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(activeImage, width: 200),
        const SizedBox(height: 20),
        TextButton(
          onPressed: rollSelection,
          style: TextButton.styleFrom(),
          child: Text(
            "Click Me",
            style: TextStyle(color: Color.fromARGB(255, 42, 7, 150)),
          ),
        ),
      ],
    );
  }
}
