class Habit {
  final String id;
  final String name;
  final String time;
  final String icon;
  final List<int> selectedDays; 
  List<DateTime> completionDates = [];

  Habit({
    required this.id,
    required this.name,
    required this.time,
    required this.icon,
    required this.selectedDays,
  });

  bool isCompletedToday() {
    return completionDates.any((d) =>
        d.year == DateTime.now().year &&
        d.month == DateTime.now().month &&
        d.day == DateTime.now().day);
  }

  void toggleCompletion() {
    if (isCompletedToday()) {
      completionDates.removeWhere((d) =>
          d.year == DateTime.now().year &&
          d.month == DateTime.now().month &&
          d.day == DateTime.now().day);
    } else {
      completionDates.add(DateTime.now());
    }
  }
}