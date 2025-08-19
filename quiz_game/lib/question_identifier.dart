import 'package:flutter/material.dart';

class QuestionIdentifier extends StatelessWidget {

  const QuestionIdentifier({
    super.key,
    required this.currentQuestionIndex,
    required this.isCorrect,
  });
  final int currentQuestionIndex;
  final bool isCorrect;

  @override
  Widget build(BuildContext context) {
    final questionNumber = currentQuestionIndex + 1;
    return Container(
      width: 30,
      height: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isCorrect ? Colors.green : Colors.red,
        shape: BoxShape.circle,
      ),
      child: Text(
        questionNumber.toString(),
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}