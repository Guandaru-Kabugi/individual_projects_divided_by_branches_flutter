import 'package:flutter/material.dart';
import 'package:quiz_game/models/questions.dart';
import 'package:quiz_game/questions_summary.dart';

class ResultScreen extends StatelessWidget {
  final List<String> answers;

  const ResultScreen(this.onRestart,this.answers, {super.key});
  // Placeholder for questions, replace with actual questions list
  final void Function() onRestart;
  List<Map<String, Object>>getSummaryData(){
    final List<Map<String, Object>> summary = [];
    for (var i = 0; i < answers.length; i++) {
      summary.add({
        'question_number': i, // Replace with actual question text
        'question': questions[i].question,
        'correct_answer': questions[i].options[0], // Assuming the first option is the correct one
        'user_answer': answers[i],
      });
    }
    return summary;
    
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final totalQuestions = questions.length;
    final correctAnswers = summaryData.where((data) {
      return data['user_answer'] == data['correct_answer'];
    }).length;
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('You answered $correctAnswers out of $totalQuestions questions correctly!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30,),
            QuestionsSummary(summaryData),
            SizedBox(height: 30,),
            TextButton.icon(
              onPressed: onRestart,
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.blue,
              ),
              icon: Icon(Icons.refresh),
              label: Text('Restart Quiz', style: TextStyle(fontSize: 16))),
          ],
        ),
      ),
    );
  }
}