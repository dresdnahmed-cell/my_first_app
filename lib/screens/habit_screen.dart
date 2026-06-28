import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/habit_provider.dart';

class HabitScreen extends StatelessWidget {
  const HabitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final habitData = Provider.of<HabitProvider>(context);
    final TextEditingController controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("تحدي الجري")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "دقائق الجري"),
                enabled: !habitData.isTracking,
              ),
            ),
            const SizedBox(height: 30),
            Text(
              "${(habitData.secondsLeft ~/ 60).toString().padLeft(2, '0')}:${(habitData.secondsLeft % 60).toString().padLeft(2, '0')}",
              style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: habitData.isTracking
                  ? () => habitData.stopTimer()
                  : () {
                      int mins = int.tryParse(controller.text) ?? 0;
                      if (mins > 0) habitData.startTimer(mins);
                    },
              child: Text(habitData.isTracking ? "إيقاف" : "ابدأ التحدي"),
            ),
          ],
        ),
      ),
    );
  }
}