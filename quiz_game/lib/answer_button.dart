import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton(this.answerText,this.onTap,{super.key});
  final String answerText;
  final void Function() onTap;

   


  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        foregroundColor: Colors.white, // Text color
        backgroundColor: Colors.purple,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(42),
        ), // Customize the button color
      ),
      onPressed: onTap,
      child: Text(answerText, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16)),
    );
  }
}
