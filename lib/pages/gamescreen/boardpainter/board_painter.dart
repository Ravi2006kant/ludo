// import 'package:flutter/material.dart';
//
// class BoardPainter extends StatelessWidget {
//   const BoardPainter({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final cellSize = size.width / 15;
//     return Scaffold(
//
//     );
//   }
// }

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LudoBoardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cellSize = size.width / 15;
    final redPaint = Paint()
      ..color = const Color(0xFFE53935)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          cellSize,
          cellSize,
          cellSize * 4,
          cellSize * 4,
        ),
        Radius.circular(cellSize * 0.3),
      ),
      Paint()..color = Colors.white,

    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, cellSize * 6, cellSize * 6),
        Radius.circular(cellSize * 1),
      ),
      redPaint,
    );

    // Green - top right
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cellSize * 9, 1, cellSize * 6, cellSize * 6),
        Radius.circular(cellSize * 1),
      ),

      Paint()..color = const Color(0xFF43A047),
    );

    // Blue - bottom left
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, cellSize * 9, cellSize * 6, cellSize * 6),
        Radius.circular(cellSize * 1),
      ),

      Paint()..color = const Color(0xFF1E88E5),
    );

    // Yellow - bottom right
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cellSize * 9, cellSize * 9, cellSize * 6, cellSize * 6),
        Radius.circular(cellSize * 1),
      ),

      Paint()..color = const Color(0xFFFDD835),
    );
    // 1. Draw board background
    // canvas.drawRRect(RRect.fromRectAndCorners(Rect.fromCenter(center: Offset.zero, width: 50, height: 100)), Paint());
    // canvas.drawRect(Rect.fromCenter(center: Offset(10, 20), width: 500, height: 1000), Paint());
    // canvas.drawCircle(Offset.fromDirection(20,23), 200, Paint());
    // 2. Draw four home areas
    // 3. Draw playing paths
    // 4. Draw safe cells
    // 5. Draw centre finishing area
    // 6. Draw borders
    drawHomeInner(canvas, cellSize, 1, 1);   // Red
    drawHomeInner(canvas, cellSize, 1, 10);  // Green
    drawHomeInner(canvas, cellSize, 10, 1); // Blue
    drawHomeInner(canvas, cellSize, 10, 10);// Yellow
  }
  void drawHomeInner(Canvas canvas, double cellSize, int row, int col) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          col * cellSize,
          row * cellSize,
          cellSize * 4,
          cellSize * 4,
        ),
        Radius.circular(cellSize * 0.7),
      ),
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
