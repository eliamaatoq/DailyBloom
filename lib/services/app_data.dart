import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/day_record.dart';
import '../models/habit.dart';

import 'storage_service.dart';



class TaskItem {

  String title;

  bool completed;


  TaskItem({

    required this.title,

    this.completed = false,

  });



  Map<String, dynamic> toJson() {

    return {

      "title": title,

      "completed": completed,

    };

  }



  factory TaskItem.fromJson(
      Map<String, dynamic> json,
      ) {

    return TaskItem(

      title: json["title"] ?? "",

      completed:
      json["completed"] ?? false,

    );

  }

}





class AppData extends ChangeNotifier {



// =========================
// HABITS
// =========================

List<Habit> habits = [];



// =========================
// TASKS
// =========================

List<TaskItem> tasks = [];



// =========================
// WATER
// =========================

int water = 0;

int waterGoal = 8;



// =========================
// CALORIES
// =========================

int calories = 0;

int calorieGoal = 1600;



// =========================
// DIARY
// =========================

String diary = "";



// =========================
// DATE
// =========================

String lastOpenedDate = "";




AppData() {

loadData();

}





Future<void> loadData() async {


final prefs =

await SharedPreferences.getInstance();




lastOpenedDate =

prefs.getString(
"lastOpenedDate",
)

??

"";




final savedHabits =

prefs.getString(
"habits",
);



if (savedHabits != null) {


final decoded =

jsonDecode(savedHabits)

as List;



habits = decoded

.map(

(e) => Habit.fromJson(e),

)

.toList();


} else {


habits = [


Habit(

name: "Water",

icon: "💧",

target: 8,

isFixed: true,

),



Habit(

name: "Calories",

icon: "🔥",

target: 1600,

isCalories: true,

isFixed: true,

),



Habit(

name: "Daily Tasks",

icon: "✅",

target: 0,

progress: 0,

isFixed: true,

),



Habit(

name: "Diary",

icon: "📖",

isFixed: true,

),


];

}
final savedTasks =

prefs.getString(
"tasks",
);



if (savedTasks != null) {


final decoded =

jsonDecode(savedTasks)

as List;



tasks = decoded

.map(

(e) => TaskItem.fromJson(e),

)

.toList();


}




water =

prefs.getInt(
"water",
)

??

0;




waterGoal =

prefs.getInt(
"waterGoal",
)

??

8;




calories =

prefs.getInt(
"calories",
)

??

0;




calorieGoal =

prefs.getInt(
"calorieGoal",
)

??

1600;




diary =

prefs.getString(
"diary",
)

??

"";





for (final habit in habits) {


if (habit.name == "Water") {


habit.target = waterGoal;


habit.updateProgress(
water,
);


}



if (habit.isCalories) {


habit.target = calorieGoal;


habit.updateProgress(
calories,
);


}



}



// FIX DAILY TASKS COUNT

refreshDailyTasksHabit();




await checkNewDay();



notifyListeners();


}





void refreshDailyTasksHabit() {


final habit = tasksHabit;



if (habit == null) {

return;

}



habit.target = tasks.length;



habit.progress = completedTasks;



habit.completed =

tasks.isNotEmpty &&

completedTasks == tasks.length;



}





Future<void> checkNewDay() async {


final prefs =

await SharedPreferences.getInstance();



final now = DateTime.now();



final today =

"${now.year}-${now.month}-${now.day}";




if (lastOpenedDate.isEmpty) {


lastOpenedDate = today;



await prefs.setString(

"lastOpenedDate",

today,

);



return;


}



if (lastOpenedDate == today) {

return;

}
await StorageService.saveDay(

DayRecord(

date: lastOpenedDate,

water: water,

calories: calories,

diary: diary,


tasks:

tasks

.where(

(task) => task.completed,

)

.map(

(task) => task.title,

)

.toList(),



trackers:

habits

.where(

(habit) =>

habit.name != "Diary",

)

.map(

(habit) =>

TrackerSnapshot(

name: habit.name,

icon: habit.icon,

progress: habit.progress,

goal: habit.target,

completed:

habit.completed,

),

)

.toList(),


),

);




await resetForNewDay();




lastOpenedDate = today;




await prefs.setString(

"lastOpenedDate",

today,

);


}





Future<void> resetForNewDay() async {



water = 0;



calories = 0;



diary = "";




for (final task in tasks) {


task.completed = false;


}





for (final habit in habits) {



if (habit.name == "Diary") {

continue;

}




if (habit.name == "Water") {


habit.updateProgress(0);


continue;

}




if (habit.isCalories) {


habit.updateProgress(0);


continue;

}




if (habit.name == "Daily Tasks") {


refreshDailyTasksHabit();


habit.progress = 0;


habit.completed = false;


continue;

}




habit.updateProgress(0);


}





final prefs =

await SharedPreferences.getInstance();




await prefs.setInt(

"water",

0,

);



await prefs.setInt(

"calories",

0,

);



await prefs.setString(

"diary",

"",

);



await saveTasks();



await saveHabits();



notifyListeners();


}





Future<void> saveHabits() async {


final prefs =

await SharedPreferences.getInstance();



await prefs.setString(

"habits",


jsonEncode(

habits

.map(

(habit) => habit.toJson(),

)

.toList(),

),


);


}





Future<void> saveTasks() async {


final prefs =

await SharedPreferences.getInstance();



await prefs.setString(

"tasks",


jsonEncode(

tasks

.map(

(task) => task.toJson(),

)

.toList(),


),


);


}
// =========================
// HABITS
// =========================


Future<void> addHabit(

Habit habit,

) async {


habits.add(habit);



await saveHabits();



notifyListeners();


}





Future<void> editHabit(

int index,

Habit habit,

) async {


if (index < 0 ||

index >= habits.length) {

return;

}



habits[index] = habit;



await saveHabits();



notifyListeners();


}





Future<void> deleteHabit(

int index,

) async {


if (index < 0 ||

index >= habits.length) {

return;

}



if (habits[index].isFixed) {

return;

}



habits.removeAt(index);



await saveHabits();



notifyListeners();


}





Future<void> updateHabitProgress(

int index,

int progress,

) async {


if (index < 0 ||

index >= habits.length) {

return;

}




habits[index].updateProgress(

progress,

);





if (habits[index].name == "Water") {


water = progress;


}





if (habits[index].isCalories) {


calories = progress;


}





if (habits[index].name == "Daily Tasks") {


for (

int i = 0;

i < tasks.length;

i++

) {


tasks[i].completed =

i < progress;


}



refreshDailyTasksHabit();



await saveTasks();


}





final prefs =

await SharedPreferences.getInstance();




await prefs.setInt(

"water",

water,

);




await prefs.setInt(

"calories",

calories,

);





await saveHabits();



notifyListeners();


}





Future<void> updateWaterGoal(

int goal,

) async {


waterGoal = goal;



final habit = waterHabit;



if (habit != null) {


habit.target = goal;


habit.updateProgress(

water,

);


}




final prefs =

await SharedPreferences.getInstance();




await prefs.setInt(

"waterGoal",

goal,

);





await saveHabits();



notifyListeners();


}





Future<void> updateCalorieGoal(

int goal,

) async {


calorieGoal = goal;



final habit = caloriesHabit;



if (habit != null) {


habit.target = goal;


habit.updateProgress(

calories,

);


}





final prefs =

await SharedPreferences.getInstance();




await prefs.setInt(

"calorieGoal",

goal,

);





await saveHabits();



notifyListeners();


}
// =========================
// DAILY TASKS
// =========================



Future<void> addTask(

String title,

) async {


final text =

title.trim();



if (text.isEmpty) {

return;

}




tasks.add(

TaskItem(

title: text,

),

);




refreshDailyTasksHabit();




await saveTasks();



await saveHabits();



notifyListeners();


}





Future<void> deleteTask(

int index,

) async {



if (index < 0 ||

index >= tasks.length) {

return;

}




tasks.removeAt(index);




refreshDailyTasksHabit();




await saveTasks();



await saveHabits();



notifyListeners();


}





Future<void> clearTasks() async {


tasks.clear();




refreshDailyTasksHabit();




await saveTasks();



await saveHabits();



notifyListeners();


}





Future<void> toggleTask(

int index,

) async {



if (index < 0 ||

index >= tasks.length) {

return;

}




tasks[index].completed =

!tasks[index].completed;




refreshDailyTasksHabit();




await saveTasks();



await saveHabits();



notifyListeners();


}





int get completedTasks {


return tasks

.where(

(task) => task.completed,

)

.length;


}





int get totalTasks {


return tasks.length;


}





// =========================
// DIARY
// =========================



Future<void> updateDiary(

String text,

) async {


diary = text;



final prefs =

await SharedPreferences.getInstance();




await prefs.setString(

"diary",

diary,

);




notifyListeners();


}





// =========================
// GETTERS
// =========================



Habit? get waterHabit {


try {


return habits.firstWhere(

(habit) =>

habit.name == "Water",

);


} catch (_) {


return null;


}


}





Habit? get caloriesHabit {


try {


return habits.firstWhere(

(habit) =>

habit.isCalories,

);


} catch (_) {


return null;


}


}





Habit? get tasksHabit {


try {


return habits.firstWhere(

(habit) =>

habit.name == "Daily Tasks",

);


} catch (_) {


return null;


}


}





Habit? get diaryHabit {


try {


return habits.firstWhere(

(habit) =>

habit.name == "Diary",

);


} catch (_) {


return null;


}


}
  int get completedHabits {

    return habits

        .where(

          (habit) {

        if (habit.name == "Diary") {

          return false;

        }


        return habit.completed;


      },

    )

        .length;


  }





  int get totalHabits {


    return habits

        .where(

          (habit) =>

      habit.name != "Diary",

    )

        .length;


  }





  double get completionPercent {


    if (totalHabits == 0) {

      return 0;

    }



    return completedHabits /

        totalHabits;


  }





  int get totalXP {


    int xp = 0;



    for (final habit in habits) {


      if (habit.completed) {


        xp += 25;


      }


    }



    return xp;


  }





  int get currentLevel {


    if (totalXP < 100) {

      return 1;

    }


    if (totalXP < 300) {

      return 2;

    }


    if (totalXP < 600) {

      return 3;

    }


    if (totalXP < 1000) {

      return 4;

    }



    return 5;


  }





  String get levelName {


    switch(currentLevel) {


      case 1:

        return "🌱 Seed";


      case 2:

        return "🌿 Sprout";


      case 3:

        return "🪴 Growing Plant";


      case 4:

        return "🌳 Tree";


      default:

        return "🌸 Bloom";


    }


  }





  bool get allTasksCompleted {


    if (tasks.isEmpty) {

      return false;

    }



    return completedTasks == totalTasks;


  }





  bool get allHabitsCompleted {


    if (totalHabits == 0) {

      return false;

    }



    return completedHabits == totalHabits;


  }





  Future<void> resetEverything() async {


    habits = [


      Habit(

        name: "Water",

        icon: "💧",

        target: 8,

        isFixed: true,

      ),



      Habit(

        name: "Calories",

        icon: "🔥",

        target: 1600,

        isCalories: true,

        isFixed: true,

      ),



      Habit(

        name: "Daily Tasks",

        icon: "✅",

        target: 0,

        progress: 0,

        isFixed: true,

      ),



      Habit(

        name: "Diary",

        icon: "📖",

        isFixed: true,

      ),


    ];



    tasks.clear();


    water = 0;

    waterGoal = 8;


    calories = 0;

    calorieGoal = 1600;


    diary = "";


    lastOpenedDate = "";




    final prefs =

    await SharedPreferences.getInstance();



    await prefs.remove("habits");

    await prefs.remove("tasks");

    await prefs.remove("water");

    await prefs.remove("waterGoal");

    await prefs.remove("calories");

    await prefs.remove("calorieGoal");

    await prefs.remove("diary");

    await prefs.remove("lastOpenedDate");




    await saveHabits();


    notifyListeners();


  }


}