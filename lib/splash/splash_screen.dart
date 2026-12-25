import 'package:flutter/material.dart';
import 'package:ludo/auth/login_screen.dart';
import 'package:ludo/sharedPreference/preference.dart';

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
    Future.delayed(const Duration(milliseconds: 2000), () async {
      if (!mounted) return;

      final islogined = await SharedPreference().loginget();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return islogined ? Home() : LoginScreen();
          },
        ),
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
