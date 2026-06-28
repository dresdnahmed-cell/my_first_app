import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/habit_provider.dart';

class HabitScreen extends StatefulWidget {
  const HabitScreen({super.key});

  @override
  State<HabitScreen> createState() => _HabitScreenState();
}

class _HabitScreenState extends State<HabitScreen> {
  final List<String> _icons = ['📖', '♟️', '💧', '🏋️', '🧘', '🍎', '💤', '✨'];
  final List<String> _dayNames = ['اثنين', 'ثلاثاء', 'أربعاء', 'خميس', 'جمعة', 'سبت', 'أحد'];

  void _showAddHabitModal(BuildContext context) {
    final nameController = TextEditingController();
    String selectedIcon = '✨';
    String freqMode = 'يومياً'; 
    List<int> selectedDays = [1, 2, 3, 4, 5, 6, 7]; 

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom + 20, top: 20, left: 20, right: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("إضافة عادة جديدة", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              
              Wrap(spacing: 5, children: _icons.map((icon) => ChoiceChip(
                label: Text(icon), selected: selectedIcon == icon, 
                onSelected: (val) => setModalState(() => selectedIcon = icon),
              )).toList()),

              Row(mainAxisAlignment: MainAxisAlignment.center, children: ['يومياً', 'عطلة', 'مخصص'].map((m) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ChoiceChip(label: Text(m), selected: freqMode == m, onSelected: (val) {
                  setModalState(() {
                    freqMode = m;
                    if (m == 'يومياً') selectedDays = [1, 2, 3, 4, 5, 6, 7];
                    else if (m == 'عطلة') selectedDays = [6, 7];
                    else selectedDays = [];
                  });
                }),
              )).toList()),

              if (freqMode == 'مخصص') Wrap(spacing: 5, children: List.generate(7, (index) {
                int day = index + 1;
                return FilterChip(
                  label: Text(_dayNames[index]),
                  selected: selectedDays.contains(day),
                  onSelected: (val) => setModalState(() => val ? selectedDays.add(day) : selectedDays.remove(day)),
                );
              })),

              TextField(controller: nameController, decoration: const InputDecoration(labelText: "اسم العادة")),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (nameController.text.isNotEmpty) {
                    Provider.of<HabitProvider>(context, listen: false)
                        .addHabit(nameController.text, 'صباحاً', selectedIcon, selectedDays);
                    Navigator.pop(context);
                  }
                },
                child: const Text("حفظ العادة"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final habitData = Provider.of<HabitProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("عاداتي"), backgroundColor: Colors.indigo, foregroundColor: Colors.white),
      body: ListView.builder(
        itemCount: habitData.habits.length,
        itemBuilder: (ctx, i) {
          final habit = habitData.habits[i];
          return Card(
            child: ListTile(
              leading: Text(habit.icon, style: const TextStyle(fontSize: 30)),
              title: Text(habit.name),
              trailing: IconButton(
                icon: Icon(habit.isCompletedToday() ? Icons.check_circle : Icons.circle_outlined, color: habit.isCompletedToday() ? Colors.green : Colors.grey),
                onPressed: () => habitData.toggleHabit(habit),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddHabitModal(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}