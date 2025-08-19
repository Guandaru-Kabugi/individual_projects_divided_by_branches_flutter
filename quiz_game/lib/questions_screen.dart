import 'package:flutter/material.dart';
import 'package:quiz_game/answer_button.dart';
import 'package:quiz_game/models/questions.dart';
import 'package:google_fonts/google_fonts.dart';


class QuestionsScreen extends StatefulWidget{

  const QuestionsScreen(this.chosenAnswer,{super.key});
  final void Function(String answer) chosenAnswer;
  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }
}

class _QuestionsScreenState extends State<QuestionsScreen>{

  var currentQuestionIndex = 0;

  answerQuestion(String answer) {
    widget.chosenAnswer(answer);
    // Assuming the first answer is always the correct one for simplicity 
    setState(() {
      currentQuestionIndex++;
    });
  }
  
  @override
  Widget build(BuildContext context) {

    final currentQuestion = questions[currentQuestionIndex]; 
    // Example to get the first question
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              currentQuestion.question,
              style: GoogleFonts.lato(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            //using mapping to create answer buttons
            ...currentQuestion.getShuffledOptions().map((option) {
              return AnswerButton(
                option,
                (){
                  answerQuestion(option);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}