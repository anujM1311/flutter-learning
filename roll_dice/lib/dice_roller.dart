import 'dart:math';

import 'package:flutter/material.dart';
import 'package:roll_dice/style_text.dart';

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});
  @override
  State<DiceRoller> createState() => _DiceRollerState();
}

class _DiceRollerState extends State<DiceRoller> {
  var currentDiceRoll = 2;

  void rollDice() {
    setState(() {
      currentDiceRoll = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          "assets/images/dice-$currentDiceRoll.png",
          width: 200,
          height: 200,
        ),
        SizedBox(height: 20),
        TextButton(onPressed: rollDice, child: StyleText('Roll Dice')),
      ],
    );
  }
}
