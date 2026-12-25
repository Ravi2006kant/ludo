
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../dice_controller.dart';

class DiceFace extends StatelessWidget {
  const DiceFace({super.key});

  static const List<List<int>> dotPositions = [
    [4],
    [0, 8],
    [0, 4, 8],
    [0, 2, 6, 8],
    [0, 2, 4, 6, 8],
    [0, 2, 3, 5, 6, 8],
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<DiceController>(
      builder: (context, controller, child) {
        final value = controller.diceValue;

        return Container(
          width: 65,
          height: 65,
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey.shade300,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 9,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
            ),
            itemBuilder: (context, index) {
              final showDot =
              dotPositions[value - 1].contains(index);

              return Center(
                child: showDot
                    ? Container(
                  width: 9,
                  height: 9,
                  decoration: const BoxDecoration(
                    color: Color(0xFF263238),
                    shape: BoxShape.circle,
                  ),
                )
                    : const SizedBox(),
              );
            },
          ),
        );
      },
    );
  }
}
