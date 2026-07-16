import 'package:flutter/material.dart';

import '../models/habit.dart';

class AddTrackerScreen extends StatefulWidget {

  final Habit? habit;

  const AddTrackerScreen({
    super.key,
    this.habit,
  });

  @override
  State<AddTrackerScreen> createState() =>
      _AddTrackerScreenState();
}

class _AddTrackerScreenState
    extends State<AddTrackerScreen> {

late TextEditingController
nameController;

late TextEditingController
emojiController;

late TextEditingController
goalController;

@override
void initState() {
super.initState();

nameController =
TextEditingController(
text: widget.habit?.name ?? "",
);

emojiController =
TextEditingController(
text: widget.habit?.icon ?? "",
);

goalController =
TextEditingController(
text: widget.habit == null
? ""
: widget.habit!.target
.toString(),
);
}

Habit buildHabit() {

final name =
nameController.text.trim();

final icon =
emojiController.text.trim();

final goal =
int.tryParse(
goalController.text,
) ??
1;

return Habit(
name: name,

icon: icon.isEmpty
? "🌱"
: icon,

target:
goal < 1 ? 1 : goal,

progress:
widget.habit?.progress ??
0,

completed:
widget.habit?.completed ??
false,

isFixed:
widget.habit?.isFixed ??
false,

isCalories:
widget.habit
?.isCalories ??
false,
);
}
@override
Widget build(BuildContext context) {

  final editing =
      widget.habit != null;

  final theme =
  Theme.of(context);

  final colorScheme =
      theme.colorScheme;

  return Scaffold(

    backgroundColor:
    theme.scaffoldBackgroundColor,

    appBar: AppBar(

      title: Text(
        editing
            ? "Edit Tracker"
            : "New Tracker",
      ),

    ),

    body: Padding(

      padding:
      const EdgeInsets.all(20),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(
            "Tracker Name",
            style: TextStyle(
              fontSize: 18,
              fontWeight:
              FontWeight.bold,
              color:
              colorScheme.onSurface,
            ),
          ),

          const SizedBox(
            height: 10,
          ),

          TextField(
            controller:
            nameController,
            decoration:
            const InputDecoration(
              hintText:
              "Reading",
            ),
          ),

          const SizedBox(
            height: 20,
          ),

          Text(
            "Emoji",
            style: TextStyle(
              fontSize: 18,
              fontWeight:
              FontWeight.bold,
              color:
              colorScheme.onSurface,
            ),
          ),

          const SizedBox(
            height: 10,
          ),

          TextField(
            controller:
            emojiController,
            decoration:
            const InputDecoration(
              hintText: "📚",
            ),
          ),

          const SizedBox(
            height: 20,
          ),

          Text(
            "Goal",
            style: TextStyle(
              fontSize: 18,
              fontWeight:
              FontWeight.bold,
              color:
              colorScheme.onSurface,
            ),
          ),

          const SizedBox(
            height: 10,
          ),

          TextField(
            controller:
            goalController,
            keyboardType:
            TextInputType.number,
            decoration:
            const InputDecoration(
              hintText: "10",
            ),
          ),

          const Spacer(),

          SizedBox(

            width: double.infinity,

            child: ElevatedButton(

              onPressed: () {

                if (nameController.text
                    .trim()
                    .isEmpty) {
                  return;
                }

                Navigator.pop(
                  context,
                  buildHabit(),
                );

              },

              child: Text(

                editing
                    ? "Save Changes"
                    : "Create Tracker",

                style:
                const TextStyle(
                  fontSize: 18,
                  fontWeight:
                  FontWeight.bold,
                ),

              ),

            ),

          ),

        ],

      ),

    ),

  );

}

}