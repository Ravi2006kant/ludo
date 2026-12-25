

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'DiceWidget/dice_face.dart';
import 'dice_controller.dart';


class DiceAnimation extends StatelessWidget {
  const DiceAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<DiceController>(
      builder: (context, controller, child) {
        return AnimatedRotation(
          turns: controller.isRolling ? 0.25 : 0,
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeInOut,
          child: const DiceFace(),
        );
      },
    );
  }
}
