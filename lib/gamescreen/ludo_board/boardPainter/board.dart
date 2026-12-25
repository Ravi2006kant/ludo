import 'package:flutter/material.dart';
import 'package:ludo/gamescreen/dicesection/DiceWidget/dice_face.dart';

import '../../dicesection/RollButton/triggerDice.dart';

class Board extends StatelessWidget {
  const Board({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Board"),),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          DiceFace(),
          SizedBox(height: 14),
          TriggerDice(),
        ],
      ));
      // body: Column(
      //   children: [
      //     DiceFace(),
      //     Expanded(
      //       child: LayoutBuilder(
      //
      //       builder: (context, constraints) {
      //         final size = constraints.maxWidth;
      //
      //         return SizedBox(
      //           width: size,
      //           height: size,
      //           child: CustomPaint(
      //             painter: LudoBoardPainter(),
      //           ),
      //         );
      //       },
      //           ),
      //     ),
      //   ],
      // ),);
  }
}

class LudoBoardPainter extends CustomPainter {

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Draw board background
    // canvas.drawRRect(RRect.fromRectAndCorners(Rect.fromCenter(center: Offset.zero, width: 50, height: 100)), Paint());
    // canvas.drawRect(Rect.fromCenter(center: Offset(10, 20), width: 500, height: 1000), Paint());
    // canvas.drawCircle(Offset.fromDirection(20,23), 200, Paint());
    // 2. Draw four home areas
    // 3. Draw playing paths
    // 4. Draw safe cells
    // 5. Draw centre finishing area
    // 6. Draw borders
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

