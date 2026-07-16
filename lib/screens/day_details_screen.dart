import 'package:flutter/material.dart';

import '../models/day_record.dart';

class DayDetailsScreen extends StatelessWidget {

final DayRecord record;

const DayDetailsScreen({

super.key,

required this.record,

});

Widget infoCard({

required String title,

required Widget child,

}) {

return Card(

margin: const EdgeInsets.only(
bottom: 18,
),

shape: RoundedRectangleBorder(

borderRadius:
BorderRadius.circular(20),

),

child: Padding(

padding:
const EdgeInsets.all(18),

child: Column(

crossAxisAlignment:
CrossAxisAlignment.start,

children: [

Text(

title,

style: const TextStyle(

fontSize: 20,

fontWeight:
FontWeight.bold,

),

),

const SizedBox(
height: 14,
),

child,

],

),

),

);

}

@override
Widget build(BuildContext context) {

return Scaffold(

appBar: AppBar(

title: Text(
record.date,
),

),

body: ListView(

padding:
const EdgeInsets.all(20),

children: [          infoCard(

title: "💧 Water",

child: Text(

"${record.water} / 8 glasses",

style: const TextStyle(
fontSize: 18,
),

),

),

infoCard(

title: "🔥 Calories",

child: Text(

"${record.calories} kcal",

style: const TextStyle(
fontSize: 18,
),

),

),

infoCard(

title: "🌱 Trackers",

child: record.trackers.isEmpty

? const Text(
"No tracker data.",
)

: Column(

children: record.trackers

.map(

(tracker) => ListTile(

contentPadding:
EdgeInsets.zero,

leading: Text(

tracker.icon,

style:
const TextStyle(
fontSize: 28,
),

),

title: Text(
tracker.name,
),

subtitle: Text(

"${tracker.progress}/${tracker.goal}",

),

trailing: Icon(

tracker.completed

? Icons.check_circle

: Icons.radio_button_unchecked,

color: tracker.completed

? Colors.green

: Colors.grey,

),

),

)

.toList(),

),

),

infoCard(

title: "✅ Tasks",

child: record.tasks.isEmpty

? const Text(
"No completed tasks.",
)

: Column(

crossAxisAlignment:
CrossAxisAlignment.start,

children: record.tasks

.map(

(task) => Padding(

padding:
const EdgeInsets.only(
bottom: 6,
),

child: Text(

"• $task",

style:
const TextStyle(
fontSize: 17,
),

),

),

)

.toList(),

),

),

infoCard(

title: "📖 Diary",

child: Text(

record.diary.isEmpty

? "No diary entry."

: record.diary,

style: const TextStyle(
fontSize: 17,
),

),

),
],

),

);

}

}