import 'package:flutter/material.dart';
import 'package:ludo/auth/register_screen.dart';
import 'package:ludo/pages/home.dart';
import 'package:ludo/splash/splash_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Ludo",
      home: SplashScreen(),
    );
  }
}
