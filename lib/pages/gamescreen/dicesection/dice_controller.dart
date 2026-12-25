import 'dart:math';
import 'package:flutter/material.dart';

class DiceController extends ChangeNotifier {
  final Random _random = Random();

  int _diceValue = 1;
  bool _isRolling = false;

  int get diceValue => _diceValue;
  bool get isRolling => _isRolling;

  Future<void> rollDice() async {
    // Prevent multiple rolls
    if (_isRolling) return;

    _isRolling = true;
    notifyListeners();

    // Simulate dice rolling
    for (int i = 0; i < 10; i++) {
      await Future.delayed(
        const Duration(milliseconds: 80),
      );

      _diceValue = _random.nextInt(6) + 1;
      notifyListeners();
    }

    _isRolling = false;
    notifyListeners();
  }
}
