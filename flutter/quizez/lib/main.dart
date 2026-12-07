import 'package:flutter/material.dart';
import 'package:quizez/components/quiz_start.dart';
import 'package:quizez/components/quiz_select.dart';

void main() {
  List<String> questions = [
    "Who Created the Repo of aradi Filahia ?",
    "Who Contributed most in the Server side of the project?",
    "Who Made the initiative of building the flutter App ?",
    "Who made the design and will have the marketing skills to host this app if possible",
  ];
  List<String> selections = ["Ali", "Adil", "Mayssoune", "Nassim"];
  List<String> answers = ["Nassim", "Ali", "Adil", "Mayssoune"];

  ListofQuizez list = ListofQuizez(questions, selections, answers);
  var colors = [Color.fromARGB(255, 26, 2, 80), Color.fromARGB(255, 45, 7, 98)];
  runApp(MaterialApp(home: Scaffold(body: GradientContainer(list, colors))));
}

class MyApp extends StatelessWidget {
  ListofQuizez list;
  List<Color> colors;
  MyApp(this.list, this.colors, {super.key});

  @override
  Widget build(context) {
    return MaterialApp(home: Scaffold(body: GradientContainer(list, colors)));
  }
}

class GradientContainer extends StatelessWidget {
  ListofQuizez list;
  List<Color> colors;
  GradientContainer(this.list, this.colors, {super.key});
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
      child: Center(child: QuizStart(list)),
    );
  }
}
