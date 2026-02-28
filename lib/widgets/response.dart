import 'package:flutter/material.dart';

class Response extends StatelessWidget {
  final String title;
  final void Function() onPressedAction;

  const Response(this.title, this.onPressedAction, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        ),
        onPressed: onPressedAction,
        child: Text(title, style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
