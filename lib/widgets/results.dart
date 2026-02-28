import 'package:flutter/material.dart';

class Results extends StatelessWidget {
  final int successes;
  final int questions;
  final void Function() resetApp;

  const Results(this.successes, this.questions, this.resetApp, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Acertou $successes/$questions!",
            style: TextStyle(fontSize: 28),
          ),
          ElevatedButton(onPressed: resetApp, child: Text("Resetar APP")),
        ],
      ),
    );
  }
}
