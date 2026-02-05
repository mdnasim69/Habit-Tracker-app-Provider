import 'package:flutter/material.dart';
import 'package:habit/Model/HabitModel.dart';

class HabitProvider with ChangeNotifier {
  List<Habit> habits = [];

  int get CompletedHabit => habits.where((habit) => habit.IsCompleted).length;

  int get TotalHabit => habits.length;

  addHabit(String title) {
    Habit habit = Habit(
      id: DateTime.now().toString(),
      title: title,
      IsCompleted: false,
    );
    habits.insert(0, habit);
    notifyListeners();
  }

  onToggle(String id){
    int index =habits.indexWhere((habit)=>habit.id==id);
    if(index!=-1){
      habits[index].IsCompleted =!habits[index].IsCompleted;
    }
    notifyListeners();
  }

  resetHabit(){
    habits.forEach((habit){
      habit.IsCompleted=false;
    });
    notifyListeners();
  }
  removeHabit(String id){
    habits.removeWhere((habit)=>habit.id==id);
    notifyListeners();
  }
}
