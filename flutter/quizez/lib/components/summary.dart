import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';

class Summary extends StatelessWidget {
  List<String> answers;
  List<String> selected;

  Summary(this.answers, this.selected, {super.key});
  @override
  Widget build(context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (var i = 0; i < answers.length; i++)
          EachResult(answers[i], selected[i]),
      ],
    );
  }
}

class EachResult extends StatelessWidget {
  String answer;
  String select;
  EachResult(this.answer, this.select, {super.key});
  @override
  Widget build(context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          select,
          style: TextStyle(color: select == answer ? Colors.green : Colors.red),
        ),
        SizedBox(width: 20),
        Text(answer, style: TextStyle(color: Colors.green)),
      ],
    );
  }
}
