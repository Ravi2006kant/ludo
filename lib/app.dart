import 'package:flutter/material.dart';
import 'import.dart';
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
