import 'package:flutter/material.dart';
import 'package:ludo/auth/login_screen.dart';

import '../pages/home.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    splash();
  }

  void splash() async {
    Future.delayed(const Duration(milliseconds: 2000), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Image.asset('assets/app_logo/logo.png', height: 300, width: 300),
            Text("Ludo", style: TextStyle(fontWeight: .bold, fontSize: 30)),
          ],
        ),
      ),
    );
  }
}
