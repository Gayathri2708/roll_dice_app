import 'package:flutter/material.dart';
import 'package:roll_dice_app/roll_dice.dart';
import 'package:roll_dice_app/styled_text.dart';

const startAlignment = Alignment.topLeft;
const endAlignment = Alignment.bottomRight;

class GradientContainer extends StatelessWidget {
  const GradientContainer({this.colors, super.key});

  GradientContainer.purple({super.key})
    : colors = [
        Color.fromARGB(255, 12, 55, 117),
        Color.fromARGB(255, 123, 163, 219),
      ];
  final List<Color>? colors;

  

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors!,
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(
        child: RollDice(),
      ),
    );
  }
}
