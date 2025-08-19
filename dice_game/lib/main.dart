import 'package:flutter/material.dart';
import 'package:dice_game/gradient_container.dart';

var colors = [
                Color.fromARGB(255, 210, 30, 87),
                Color.fromARGB(255, 220, 40, 90)
              ];
void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: GradientContainer(colors: [
                Color.fromARGB(255, 210, 30, 87),
                Color.fromARGB(255, 220, 40, 90)
              ]),
      ),
    ),
  );
}

