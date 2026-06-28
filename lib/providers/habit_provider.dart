import 'dart:async';
import 'package:flutter/material.dart';

class HabitProvider extends ChangeNotifier {
  Timer? _timer;
  int _secondsLeft = 0;
  bool _isTracking = false;

  int get secondsLeft => _secondsLeft;
  bool get isTracking => _isTracking;

  void startTimer(int minutes) {
    _secondsLeft = minutes * 60;
    _isTracking = true;
    notifyListeners();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft > 0) {
        _secondsLeft--;
        notifyListeners();
      } else {
        _timer?.cancel();
        _isTracking = false;
        notifyListeners();
      }
    });
  }

  void stopTimer() {
    _timer?.cancel();
    _isTracking = false;
    notifyListeners();
  }
}