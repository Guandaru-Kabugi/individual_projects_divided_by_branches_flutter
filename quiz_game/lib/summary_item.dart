import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_game/question_identifier.dart';

class SummaryItem extends StatelessWidget {

  const SummaryItem(this.summaryItemData, {super.key});
  final Map<String, Object> summaryItemData;

  @override
  Widget build(BuildContext context) {
    final isCorrectanswer = summaryItemData['user_answer'] == summaryItemData['correct_answer'];
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        QuestionIdentifier(
          currentQuestionIndex: summaryItemData['question_number'] as int,
          isCorrect: isCorrectanswer,
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                summaryItemData['question'] as String,
                style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                'Your answer: ${summaryItemData['user_answer']}',
                style: TextStyle(color: isCorrectanswer ? Colors.green : Colors.red),
              ),
              Text(
                'Correct answer: ${summaryItemData['correct_answer']}',
                style: const TextStyle(color: Colors.blue, fontSize: 17, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ],
    );
  }
}