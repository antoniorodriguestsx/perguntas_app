import 'package:flutter/material.dart';
import 'package:perguntas_app/widgets/quizz.dart';
import 'package:perguntas_app/widgets/results.dart';

void main() => runApp(PerguntasApp());

class _PerguntasAppState extends State<PerguntasApp> {
  int _actualQuestion = 0;
  int _successes = 0;

  final List<Map<String, Object>> _questions = [
    {
      "question": "Qual é a capital do Brasil?",
      "response": ["Rio de Janeiro", "São Paulo", "Brasília", "Salvador"],
      "correct": "Brasília",
    },
    {
      "question": "Qual é o maior planeta do Sistema Solar?",
      "response": ["Terra", "Marte", "Júpiter", "Vênus"],
      "correct": "Júpiter",
    },
    {
      "question": "Qual animal é conhecido como o melhor amigo do homem?",
      "response": ["Gato", "Cachorro", "Cavalo", "Papagaio"],
      "correct": "Cachorro",
    },
    {
      "question": "Qual é o continente onde fica o Brasil?",
      "response": ["Europa", "Ásia", "América do Sul", "África"],
      "correct": "América do Sul",
    },
  ];

  void _buttonAction(String response) {
    setState(() {
      if (response == _questions[_actualQuestion]["correct"].toString()) {
        _successes++;
      }
      _actualQuestion++;
    });
  }

  void _resetApp() {
    setState(() {
      _successes = 0;
      _actualQuestion = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text("Perguntas APP", style: TextStyle(color: Colors.white)),
          centerTitle: true,
        ),
        body: (_actualQuestion < _questions.length)
            ? Quizz(_successes, _actualQuestion, _questions, _buttonAction)
            : Results(_successes, _questions.length, _resetApp),
      ),
    );
  }
}

class PerguntasApp extends StatefulWidget {
  const PerguntasApp({super.key});

  @override
  _PerguntasAppState createState() {
    return _PerguntasAppState();
  }
}
