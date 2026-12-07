// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:quizez/main.dart';
import 'package:quizez/components/quiz_select.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    //
    List<String> questions = [
      "Who Created the Repo of aradi Filahia ?",
      "Who Contributed most in the Server side of the project?",
      "Who Made the initiative of building the flutter App ?",
      "Who made the design and will have the marketing skills to host this app if possible",
    ];
    List<String> selections = ["Ali", "Adil", "Mayssoune", "Nassim"];
    List<String> answers = ["Nassim", "Ali", "Adil", "Mayssoune"];

    ListofQuizez list = ListofQuizez(questions, selections, answers);
    var colors = [
      Color.fromARGB(255, 26, 2, 80),
      Color.fromARGB(255, 45, 7, 98),
    ];

    await tester.pumpWidget(MyApp(list, colors));

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
