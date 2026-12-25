import 'package:flutter/material.dart';
import 'package:ludo/pages/gamescreen/boardpainter/board_painter.dart';

import '../../dicesection/DiceWidget/dice_face.dart';
import '../../dicesection/RollButton/triggerDice.dart';

class Board extends StatelessWidget {
  const Board({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        actions: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.blue,
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                      SizedBox(width: 5),
                      Icon(Icons.circle, color: Colors.red, size: 15),
                      SizedBox(width: 5),
                      Text("You", style: TextStyle(fontWeight: .bold)),
                    ],
                  ),
                  Row(
                    children: [
                      Text("Friend"),
                      SizedBox(width: 5),
                      Icon(Icons.circle_rounded, size: 15, color: Colors.green),
                      SizedBox(width: 5),
                      CircleAvatar(
                        backgroundColor: Colors.red,
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      // body: Column(
      //   mainAxisAlignment: .end,
      //   children: [
      //
      //     Center(child: DiceFace()),
      //     SizedBox(height: 14),
      //     Padding(
      //       padding: const EdgeInsets.only(bottom: 30),
      //       child: TriggerDice(),
      //     ),
      //   ],
      // ),
      // );

      body: Column(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final size = constraints.maxWidth;

                return Container(
                  margin: EdgeInsetsGeometry.all(10),
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    // color: Colors.pink.withAlpha(100),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: CustomPaint(painter: LudoBoardPainter()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
