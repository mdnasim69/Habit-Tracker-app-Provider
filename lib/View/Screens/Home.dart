import 'package:flutter/material.dart';
import 'package:habit/Provider/HabitProvider.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    HabitProvider habitProvider = Provider.of<HabitProvider>(context);
    final titleC = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text("Daily Habit"),
        actions: [
          IconButton(
            onPressed: () {
              habitProvider.resetHabit();
            },
            icon: Icon(Icons.restart_alt),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total: ${habitProvider.TotalHabit}"),
                Text("Completed: ${habitProvider.CompletedHabit}"),
              ],
            ),
            LinearProgressIndicator(
              value: habitProvider.CompletedHabit == 0
                  ? 0
                  : (habitProvider.CompletedHabit / habitProvider.TotalHabit),
            ),
            Text(
              "completed percentage: ${habitProvider.CompletedHabit == 0 ? 0 : ((habitProvider.CompletedHabit / habitProvider.TotalHabit) * 100).toStringAsPrecision(3)}%",
            ),
            Expanded(
              child: ListView.builder(
                itemCount: habitProvider.habits.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: GestureDetector(
                      onLongPress: () {
                        habitProvider.removeHabit(
                          habitProvider.habits[index].id.toString(),
                        );
                      },
                      child: ListTile(
                        title: Text(habitProvider.habits[index].title),
                        trailing: Checkbox(
                          value: habitProvider.habits[index].IsCompleted,
                          onChanged: (v) {
                            habitProvider.onToggle(
                              habitProvider.habits[index].id,
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Column(
                children: [
                  TextField(controller: titleC),
                  SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      habitProvider.addHabit(titleC.text);
                      Navigator.pop(context);
                    },
                    child: Text("Add"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
