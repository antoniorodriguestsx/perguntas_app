import 'package:flutter/material.dart';
import 'package:perguntas_app/widgets/question.dart';
import 'package:perguntas_app/widgets/response.dart';

class Quizz extends StatelessWidget {
  final int successes;
  final int actualQuestion;
  final List<Map<String, Object>> questions;
  final void Function(String input) buttonAction;

  const Quizz(
    this.successes,
    this.actualQuestion,
    this.questions,
    this.buttonAction, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    List<String> responses = (actualQuestion < questions.length)
        ? questions[actualQuestion].cast()["response"]
        : [];

    List<Widget> resWidgets = responses
        .map(
          (responseText) =>
              Response(responseText, () => buttonAction(responseText)),
        )
        .toList();

    return Column(
      children: [
        Question(questions[actualQuestion]["question"].toString()),
        ...resWidgets,
      ],
    );
  }
}
