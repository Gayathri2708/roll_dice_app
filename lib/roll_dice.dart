import 'dart:math';
import 'package:flutter/material.dart';

var randomizer = Random();

class RollDice extends StatefulWidget {
  const RollDice({super.key});
  @override
  State<RollDice> createState() {
    return _RollDiceState();
  }

}

class _RollDiceState extends State<RollDice>{
  var currentNumber = 2;

void rollDice (){
  setState(() {
    currentNumber = randomizer.nextInt(6) + 1;
  });
}

  @override
  Widget build(BuildContext context) {
    return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/dice-$currentNumber.png', width: 200),
            SizedBox(height: 20),
            TextButton(
              onPressed: rollDice,
              style: TextButton.styleFrom(foregroundColor: Colors.white),
              child: Text('Roll Dice',textAlign: TextAlign.center,style: TextStyle(fontSize: 30)),
            ),
          ],
        );
  }
}

