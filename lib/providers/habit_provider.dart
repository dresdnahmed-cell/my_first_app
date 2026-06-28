import 'package:flutter/material.dart';
import '../models/habit.dart';

class HabitProvider with ChangeNotifier {
  final List<Habit> _habits = [];

  List<Habit> get habits => _habits;

  void addHabit(String name, String time, String icon, List<int> selectedDays) {
    _habits.add(Habit(
      id: DateTime.now().toString(),
      name: name,
      time: time,
      icon: icon,
      selectedDays: selectedDays,
    ));
    notifyListeners();
  }

  void toggleHabit(Habit habit) {
    habit.toggleCompletion();
    notifyListeners();
  }
}