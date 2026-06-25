import 'package:flutter/material.dart';
import 'package:useless_tools/features/dice/widgets/dice.dart';

class DiceScreen extends StatelessWidget {
  const DiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Dice());
  }
}
