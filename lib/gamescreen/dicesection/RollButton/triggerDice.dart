

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../dice_controller.dart';

class TriggerDice extends StatelessWidget {
  const TriggerDice({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<DiceController>(
      builder: (context, controller, child) {
        return ElevatedButton(
          onPressed: controller.isRolling
              ? null
              : () {
            controller.rollDice();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF43A047),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 28,
              vertical: 14,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            controller.isRolling ? 'Rolling...' : 'ROLL DICE',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        );
      },
    );
  }
}
