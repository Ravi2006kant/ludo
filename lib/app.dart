import 'package:flutter/material.dart';
import 'package:ludo/gamescreen/dicesection/DiceWidget/dice_face.dart';
import 'package:ludo/gamescreen/ludo_board/boardPainter/board.dart';
import 'package:ludo/provider/provider.dart';
import 'package:ludo/splash/splash_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Ludo",
      home: Board(),
    );
  }
}
