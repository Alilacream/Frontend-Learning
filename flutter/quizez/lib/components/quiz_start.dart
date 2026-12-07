import 'package:flutter/material.dart';
import 'package:quizez/components/quiz_select.dart';

class QuizStart extends StatelessWidget {
  ListofQuizez list;
  QuizStart(this.list, {super.key});
  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Opacity(
          opacity: 0.1,
          child: Image.asset("images/Flutter.png", width: 200),
        ),
        SizedBox(height: 80),
        Text(
          "Welcome to my FLutter App",
          style: TextStyle(color: Colors.white, fontSize: 38),
        ),

        SizedBox(height: 30),
        OutlinedButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Scaffold(body: QuizWidget(list)),
              ),
            );
          },
          icon: Icon(Icons.lock_clock),
          label: const Text("Start Quiz"),
        ),
      ],
    );
  }
}
