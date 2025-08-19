import 'package:flutter/material.dart';
import 'package:dice_game/dice_roller.dart';
// import 'package:dice_game/texting_style.dart';
//custom widget

class GradientContainer extends StatelessWidget {
  //add const here to improve performance
  const GradientContainer({super.key, required this.colors});
  final List<Color> colors;

  
  //override build method inside Stateless Widget.
  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(gradient: LinearGradient(colors: colors)),
      child: Center(
        child: DiceRoller()
      ),
    );
  }
}
