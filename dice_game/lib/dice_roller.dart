import 'package:flutter/material.dart';
import 'dart:math';


class DiceRoller extends StatefulWidget {

  const DiceRoller({super.key});
  @override
  State<DiceRoller> createState() {
    return _DiceRoller();
  }
}

class _DiceRoller extends State<DiceRoller>{

  
  var rollDiceVar = 2;


  void rollDice(){
    setState(() {
      rollDiceVar = Random().nextInt(6) + 1;
    });
    
  }
  @override
  Widget build(BuildContext context) {
    return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
          Image.asset('assets/dice-$rollDiceVar.png', width: 200),
          TextButton(onPressed: rollDice,
          style: TextButton.styleFrom(
            padding: EdgeInsets.only(top: 20),
            foregroundColor: Colors.white,
          textStyle: TextStyle(fontSize: 20)
          ),
           child: Text('Roll Dice'))
        ]);
  }
}