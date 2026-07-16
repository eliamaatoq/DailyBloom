import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/habit.dart';
import '../services/app_data.dart';

import '../widgets/habit_card.dart';
import '../widgets/plant_widget.dart';

import 'add_tracker_screen.dart';
import 'calendar_screen.dart';
import 'diary_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

Future<void> addTracker() async {

final Habit? habit =
await Navigator.push(
context,
MaterialPageRoute(
builder: (_) =>
const AddTrackerScreen(),
),
);

if (habit == null) {
return;
}

await context
.read<AppData>()
.addHabit(habit);
}

Future<void> editTracker(
Habit habit,
int index,
) async {

final Habit? edited =
await Navigator.push(
context,
MaterialPageRoute(
builder: (_) =>
AddTrackerScreen(
habit: habit,
),
),
);

if (edited == null) {
return;
}

await context
.read<AppData>()
.editHabit(
index,
edited,
);
}

Future<void> deleteTracker(
int index,
) async {

await context
.read<AppData>()
.deleteHabit(index);
}

void editWaterGoal() {

final controller =
TextEditingController();

controller.text =
context
.read<AppData>()
.waterGoal
.toString();

showDialog(
context: context,
builder: (_) {

return AlertDialog(

title: const Text(
"Water Goal",
),

content: TextField(
controller:
controller,
keyboardType:
TextInputType.number,
decoration:
const InputDecoration(
hintText: "8",
),
),

actions: [

TextButton(
onPressed: () {
Navigator.pop(
context,
);
},
child: const Text(
"Cancel",
),
),

FilledButton(
onPressed: () async {

final goal =
int.tryParse(
controller.text,
) ??
8;

await context
.read<AppData>()
.updateWaterGoal(
goal,
);

if (!mounted) {
return;
}

Navigator.pop(
context,
);
},
child: const Text(
"Save",
),
),

],
);
},
);
}

void editCalories() {

final controller =
TextEditingController();

controller.text =
context
.read<AppData>()
.calorieGoal
.toString();

showDialog(
context: context,
builder: (_) {

return AlertDialog(

title: const Text(
"Calorie Goal",
),

content: TextField(
controller:
controller,
keyboardType:
TextInputType.number,
decoration:
const InputDecoration(
hintText: "1600",
),
),

actions: [

TextButton(
onPressed: () {
Navigator.pop(
context,
);
},
child: const Text(
"Cancel",
),
),

FilledButton(
onPressed: () async {

final goal =
int.tryParse(
controller.text,
) ??
1600;

await context
.read<AppData>()
.updateCalorieGoal(
goal,
);

if (!mounted) {
return;
}

Navigator.pop(
context,
);
},
child: const Text(
"Save",
),
),

],
);
},
);
}
@override
Widget build(BuildContext context) {
final app =
context.watch<AppData>();

final habits = app.habits;

final visibleHabits = habits
.where(
(habit) =>
habit.name != "Diary",
)
.toList();

final completed =
visibleHabits
.where(
(habit) =>
habit.completed,
)
.length;

final growth =
visibleHabits.isEmpty
? 0
: ((completed /
visibleHabits
.length) *
100)
.round();

final theme =
Theme.of(context);

final colorScheme =
theme.colorScheme;

return Scaffold(
backgroundColor:
theme.scaffoldBackgroundColor,

bottomNavigationBar:
SafeArea(
child: Padding(
padding:
const EdgeInsets.fromLTRB(
16,
10,
16,
16,
),
child: Row(
children: [

Expanded(
child:
FilledButton.icon(
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (_) =>
const DiaryScreen(),
),
);
},
icon: const Icon(
Icons.menu_book,
),
label: const Text(
"Diary",
),
),
),

const SizedBox(
width: 14,
),

Expanded(
child:
FilledButton.icon(
onPressed:
addTracker,
icon: const Icon(
Icons.add,
),
label: const Text(
"New Tracker",
),
),
),

],
),
),
),

body: SafeArea(
child:
CustomScrollView(
physics:
const BouncingScrollPhysics(),

slivers: [

SliverAppBar(
backgroundColor:
Colors.transparent,
elevation: 0,
floating: true,
centerTitle: true,

title: Text(
"DailyBloom 🌱",
style: TextStyle(
fontSize: 28,
fontWeight:
FontWeight.bold,
color:
colorScheme
.onSurface,
),
),

leading: Padding(
padding:
const EdgeInsets.only(
left: 12,
),
child:
CircleAvatar(
backgroundColor:
colorScheme
.primaryContainer,
child:
IconButton(
icon: Icon(
Icons.person,
color:
colorScheme
.primary,
),
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (_) =>
const ProfileScreen(),
),
);
},
),
),
),

actions: [

IconButton(
icon: Icon(
Icons
.calendar_month,
color:
colorScheme
.primary,
),
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (_) =>
const CalendarScreen(),
),
);
},
),

const SizedBox(
width: 12,
),

],
),
SliverToBoxAdapter(
child: Padding(
padding: const EdgeInsets.fromLTRB(
18,
10,
18,
18,
),
child: Container(
padding: const EdgeInsets.all(24),

decoration: BoxDecoration(
gradient: LinearGradient(
colors: theme.brightness ==
Brightness.dark
? const [
Color(0xFF1B4332),
Color(0xFF2D6A4F),
]
: const [
Color(0xFF66BB6A),
Color(0xFF43A047),
],
begin: Alignment.topLeft,
end: Alignment.bottomRight,
),

borderRadius:
BorderRadius.circular(
30,
),

boxShadow: [
BoxShadow(
color: theme.brightness ==
Brightness.dark
? Colors.black45
: Colors.green
.withOpacity(.25),
blurRadius: 20,
offset:
const Offset(
0,
10,
),
),
],
),

child: Column(
children: [

const Text(
"Your Garden",
style: TextStyle(
color: Colors.white70,
fontSize: 18,
),
),

const SizedBox(
height: 18,
),

PlantWidget(
growth: growth,
),

const SizedBox(
height: 20,
),

Text(
"$growth% Complete Today",
style:
const TextStyle(
color: Colors.white,
fontSize: 24,
fontWeight:
FontWeight.bold,
),
),

const SizedBox(
height: 18,
),

ClipRRect(
borderRadius:
BorderRadius.circular(
20,
),
child:
LinearProgressIndicator(
value:
growth / 100,
minHeight: 14,
backgroundColor:
Colors.white24,
valueColor:
const AlwaysStoppedAnimation(
Colors.white,
),
),
),

const SizedBox(
height: 26,
),

Row(
children: [

Expanded(
child: Container(
padding:
const EdgeInsets.symmetric(
vertical: 20,
),

decoration:
BoxDecoration(
color: theme
.brightness ==
Brightness.dark
? Colors.white10
: Colors.white24,

borderRadius:
BorderRadius.circular(
22,
),

border: Border.all(
color: Colors.white24,
),
),

child: Column(
children: [

const Icon(
Icons.spa,
color:
Colors.white,
size: 34,
),

const SizedBox(
height: 10,
),

Text(
visibleHabits.length
.toString(),
style:
const TextStyle(
color:
Colors.white,
fontSize: 28,
fontWeight:
FontWeight.bold,
),
),

const SizedBox(
height: 5,
),

const Text(
"Trackers",
style:
TextStyle(
color:
Colors.white70,
),
),
],
),
),
),

const SizedBox(
width: 14,
),

Expanded(
child: Container(
padding:
const EdgeInsets.symmetric(
vertical: 20,
),

decoration:
BoxDecoration(
color: theme
.brightness ==
Brightness.dark
? Colors.white10
: Colors.white24,

borderRadius:
BorderRadius.circular(
22,
),

border: Border.all(
color: Colors.white24,
),
),

child: Column(
children: [

const Icon(
Icons.check_circle,
color:
Colors.white,
size: 34,
),

const SizedBox(
height: 10,
),

Text(
completed.toString(),
style:
const TextStyle(
color:
Colors.white,
fontSize: 28,
fontWeight:
FontWeight.bold,
),
),

const SizedBox(
height: 5,
),

const Text(
"Completed",
style:
TextStyle(
color:
Colors.white70,
),
),
],
),
),
),

],
),
],
),
),
),
),
const SliverToBoxAdapter(
child: Padding(
padding: EdgeInsets.fromLTRB(
20,
24,
20,
12,
),
child: Text(
"Today's Trackers",
style: TextStyle(
fontSize: 24,
fontWeight:
FontWeight.bold,
),
),
),
),

SliverList(
delegate:
SliverChildBuilderDelegate(

(context, index) {

final habit =
visibleHabits[index];

final realIndex =
app.habits.indexOf(
habit,
);

return HabitCard(

habit: habit,

onSliderChanged:
(value) async {

await app
.updateHabitProgress(
realIndex,
value.round(),
);
},

onDelete: () async {

final delete =
await showDialog<bool>(
context: context,
builder: (_) {

return AlertDialog(

title: const Text(
"Delete Tracker",
),

content: Text(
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
child: const Text(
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
child: const Text(
"Delete",
),
),

],
);
},
);

if (delete == true) {
await deleteTracker(
realIndex,
);
}
},

onEdit: () async {
await editTracker(
habit,
realIndex,
);
},

onCaloriesEdit:
editCalories,

onWaterEdit:
editWaterGoal,
);

},

childCount:
visibleHabits.length,
),
),
],
),
),
);
}
}