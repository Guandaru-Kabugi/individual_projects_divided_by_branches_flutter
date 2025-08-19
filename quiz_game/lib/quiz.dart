import 'package:flutter/material.dart';
import 'package:quiz_game/start_screen.dart';
import 'package:quiz_game/questions_screen.dart';
import 'package:quiz_game/models/questions.dart';
import 'package:quiz_game/result_screen.dart';


class Quiz extends StatefulWidget{

  const Quiz({super.key});
  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz>{


  var activeScreen = 'start-screen'; // Initialize with StartScreen
  //Widget? activeScreen; // Initialize with null
  List<String> answers = []; // Placeholder for answers

  // @override // Lifecycle method to set the initial screen
  // void initState() {
  //   activeScreen = StartScreen(switchScreen);
  //   super.initState();
  // }
  void switchScreen() { // Method to switch screens
    setState(() {
      activeScreen = 'questions-screen';
    });
  }

  void onRestart() { // Method to handle quiz restart
    setState(() {
      activeScreen = 'questions-screen'; // Reset to start screen
      answers = []; // Clear answers for a new quiz
    });
  }

  void chosenAnswer(String answer) { // Method to handle answer selection
    answers.add(answer);

    if(answers.length == questions.length){
      // If all questions have been answered, show results
      setState(() {
       // answers = []; // Reset answers for next quiz
        activeScreen = 'results-screen'; // Reset to start screen
      });
    }
  }
  
  @override // Build method to render the active screen
  Widget build(BuildContext context) {

    Widget screenWidget = StartScreen(switchScreen);

    if(activeScreen == 'questions-screen') {
      screenWidget = QuestionsScreen(chosenAnswer);
    }

    if(activeScreen == 'results-screen') {
      screenWidget = ResultScreen(onRestart,answers);
    }
    return MaterialApp(
    home: Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: LinearGradient(colors: [
          const Color.fromARGB(255, 78, 13, 151),
          const Color.fromARGB(255, 107, 15, 168),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight
        ),
        ),
        child: screenWidget,
      ),
      ),
    );
  }
}