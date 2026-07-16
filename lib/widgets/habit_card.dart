import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/habit.dart';
import '../screens/daily_tasks_screen.dart';
import '../services/app_data.dart';

class HabitCard extends StatelessWidget {
final Habit habit;

final ValueChanged<double>
onSliderChanged;

final VoidCallback onDelete;

final VoidCallback onEdit;

final VoidCallback
onCaloriesEdit;

final VoidCallback
onWaterEdit;

const HabitCard({
super.key,
required this.habit,
required this.onSliderChanged,
required this.onDelete,
required this.onEdit,
required this.onCaloriesEdit,
required this.onWaterEdit,
});

Color get cardColor {
if (habit.name ==
"Water") {
return Colors.blue;
}

if (habit.isCalories) {
return Colors.orange;
}

if (habit.name ==
"Daily Tasks") {
return Colors.teal;
}

return Colors.green;
}

bool get showSlider =>
habit.name !=
"Daily Tasks";

void openDailyTasks(
BuildContext context,
) {
Navigator.push(
context,
MaterialPageRoute(
builder: (_) =>
const DailyTasksScreen(),
),
);
}

@override
Widget build(
BuildContext context) {

final app =
context.watch<AppData>();

final theme =
Theme.of(context);

final colorScheme =
theme.colorScheme;

final maxValue =
habit.target <= 0
? 1.0
: habit.target
.toDouble();

final progressText =
habit.name ==
"Daily Tasks"
? "${app.completedTasks}/${app.totalTasks}"
: habit.isCalories
? "${habit.progress}/${habit.target} kcal"
: "${habit.progress}/${habit.target}";

return Card(
elevation: 6,

margin:
const EdgeInsets.symmetric(
horizontal: 16,
vertical: 8,
),

shape:
RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(
28,
),
side: BorderSide(
color: cardColor
.withOpacity(.25),
width: 2,
),
),

child: InkWell(
borderRadius:
BorderRadius.circular(
28,
),

onTap: () {
if (habit.name ==
"Daily Tasks") {
openDailyTasks(
context,
);
}
},

child: Padding(
padding:
const EdgeInsets.all(
18,
),

child: Column(
crossAxisAlignment:
CrossAxisAlignment
.start,

children: [

Row(
crossAxisAlignment:
CrossAxisAlignment
.start,

children: [

CircleAvatar(
radius: 26,
backgroundColor:
cardColor
.withOpacity(
.15,
),
child: Text(
habit.icon,
style:
const TextStyle(
fontSize: 28,
),
),
),

const SizedBox(
width: 15,
),

Expanded(
child: Column(
crossAxisAlignment:
CrossAxisAlignment
.start,

children: [

Text(
habit.name,
style:
TextStyle(
fontSize: 20,
fontWeight:
FontWeight
.bold,
color:
colorScheme
.onSurface,
),
),

const SizedBox(
height: 6,
),

Text(
progressText,
style:
TextStyle(
fontSize: 16,
color:
colorScheme
.onSurfaceVariant,
),
),

],
),
),
PopupMenuButton<String>(
icon: Icon(
Icons.more_vert,
color:
colorScheme.onSurface,
),

onSelected:
(value) async {

switch (value) {

case "tasks":
openDailyTasks(
context,
);
break;

case "water":
onWaterEdit();
break;

case "calories":
onCaloriesEdit();
break;

case "edit":
onEdit();
break;

case "delete":

final delete =
await showDialog<
bool>(
context: context,
builder: (_) {
return AlertDialog(
title:
const Text(
"Delete Tracker",
),

content:
Text(
'Delete "${habit.name}"?',
),

actions: [

TextButton(
onPressed: () {
Navigator.pop(
context,
false,
);
},
child:
const Text(
"Cancel",
),
),

FilledButton(
style:
FilledButton.styleFrom(
backgroundColor:
Colors.red,
),
onPressed: () {
Navigator.pop(
context,
true,
);
},
child:
const Text(
"Delete",
),
),

],
);
},
);

if (delete ==
true) {
onDelete();
}

break;
}
},

itemBuilder: (_) {

final menu =
<PopupMenuEntry<String>>[];

if (habit.name ==
"Daily Tasks") {

menu.add(
const PopupMenuItem(
value: "tasks",
child: Row(
children: [

Icon(
Icons.checklist,
),

SizedBox(
width: 10,
),

Text(
"Open Tasks",
),

],
),
),
);
}

if (habit.name ==
"Water") {

menu.add(
const PopupMenuItem(
value: "water",
child: Row(
children: [

Icon(
Icons.water_drop,
color: Colors.blue,
),

SizedBox(
width: 10,
),

Text(
"Edit Water Goal",
),

],
),
),
);
}

if (habit.isCalories) {

menu.add(
const PopupMenuItem(
value:
"calories",
child: Row(
children: [

Icon(
Icons.local_fire_department,
color:
Colors.orange,
),

SizedBox(
width: 10,
),

Text(
"Edit Calorie Goal",
),

],
),
),
);
}

if (!habit.isFixed) {

menu.add(
const PopupMenuItem(
value: "edit",
child: Row(
children: [

Icon(
Icons.edit,
),

SizedBox(
width: 10,
),

Text(
"Edit Tracker",
),

],
),
),
);

menu.add(
const PopupMenuItem(
value:
"delete",
child: Row(
children: [

Icon(
Icons.delete,
color: Colors.red,
),

SizedBox(
width: 10,
),

Text(
"Delete Tracker",
),

],
),
),
);
}

return menu;
},
),

],
),

const SizedBox(
height: 18,
),
  if (showSlider)
    SliderTheme(
      data: SliderTheme.of(context).copyWith(
        trackHeight: 8,
        activeTrackColor: cardColor,
        inactiveTrackColor:
        cardColor.withOpacity(.20),
        thumbColor: cardColor,
        thumbShape:
        const RoundSliderThumbShape(
          enabledThumbRadius: 10,
        ),
      ),
      child: Slider(
        value: habit.progress
            .toDouble()
            .clamp(
          0,
          maxValue,
        ),
        min: 0,
        max: maxValue,
        divisions:
        maxValue.toInt(),
        onChanged:
        onSliderChanged,
      ),
    ),

  if (habit.name ==
      "Daily Tasks") ...[

    ClipRRect(
      borderRadius:
      BorderRadius.circular(
        20,
      ),
      child:
      LinearProgressIndicator(
        value: app.totalTasks == 0
            ? 0
            : app.completedTasks /
            app.totalTasks,
        minHeight: 12,
        backgroundColor:
        cardColor.withOpacity(
          .15,
        ),
        valueColor:
        AlwaysStoppedAnimation(
          cardColor,
        ),
      ),
    ),

    const SizedBox(
      height: 12,
    ),

    Text(
      app.totalTasks == 0
          ? "No tasks yet"
          : "${app.completedTasks} of ${app.totalTasks} completed",
      style: TextStyle(
        color: colorScheme
            .onSurfaceVariant,
        fontWeight:
        FontWeight.w600,
      ),
    ),
  ],

  if (habit.isCalories &&
      habit.progress >
          habit.target)
    const Padding(
      padding:
      EdgeInsets.only(
        top: 12,
      ),
      child: Row(
        children: [

          Icon(
            Icons
                .warning_amber_rounded,
            color: Colors.red,
          ),

          SizedBox(
            width: 8,
          ),

          Expanded(
            child: Text(
              "You are above today's calorie goal.",
              style: TextStyle(
                color:
                Colors.red,
                fontWeight:
                FontWeight.bold,
              ),
            ),
          ),

        ],
      ),
    ),

  if (habit.completed &&
      habit.name !=
          "Daily Tasks")
    const Padding(
      padding:
      EdgeInsets.only(
        top: 12,
      ),
      child: Row(
        children: [

          Icon(
            Icons.check_circle,
            color: Colors.green,
          ),

          SizedBox(
            width: 8,
          ),

          Text(
            "Completed",
            style: TextStyle(
              color:
              Colors.green,
              fontWeight:
              FontWeight.bold,
            ),
          ),

        ],
      ),
    ),

],
),
),
),
);
}
}