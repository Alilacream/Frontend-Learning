// quizez formula thinking of using 5 out of 5
import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:quizez/components/summary.dart';

class ListofQuizez {
  List<String> questions;
  List<String> selections;
  List<String> answers;
  ListofQuizez(this.questions, this.selections, this.answers);
}

int index = 0;
List<String> user_Answers = [];

class QuizWidget extends StatefulWidget {
  ListofQuizez list;
  QuizWidget(this.list, {super.key});
  @override
  State<QuizWidget> createState() {
    return _QuizWidgetContainer();
  }
}

class _QuizWidgetContainer extends State<QuizWidget> {
  // begin at the first question
  void next(String target) {
    setState(() {
      user_Answers.add(target);
      log(target);
      index++;
    });
  }

  void summary() {}
  @override
  Widget build(context) {
    List<String> questions = super.widget.list.questions;
    List<String> answers = super.widget.list.answers;
    List<String> selections = super.widget.list.selections;
    String target = "";
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(questions[index], style: TextStyle(color: Colors.black)),
          // selecting the answer of the user.
          Wrap(
            spacing: 8,
            children: selections.map((select) {
              return ChoiceChip(
                label: Text(select),
                selected: target == select,
                onSelected: (_) => setState(() => target = select),
              );
            }).toList(),
          ),
          // Go to the next
          TextButton(
            onPressed: () => {
              index < 5
                  ? next(target)
                  : Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            Scaffold(body: Summary(answers, user_Answers)),
                      ),
                    ),
            },
            child: Text("suivant"),
          ),
          // i need to make some logic where we know we are in the last question and the button changes to see summary
        ],
      ),
    );
  }
}
