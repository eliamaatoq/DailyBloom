import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/app_data.dart';

class DailyTasksScreen extends StatefulWidget {
  const DailyTasksScreen({
    super.key,
  });

  @override
  State<DailyTasksScreen> createState() =>
      _DailyTasksScreenState();
}

class _DailyTasksScreenState
    extends State<DailyTasksScreen> {

final TextEditingController controller =
TextEditingController();

@override
void dispose() {
controller.dispose();
super.dispose();
}

Future<void> addTask() async {

final text =
controller.text.trim();

if (text.isEmpty) return;

await context
.read<AppData>()
.addTask(text);

controller.clear();

if (mounted) {
Navigator.pop(context);
}
}

void showAddDialog() {

showDialog(
context: context,
builder: (_) {

return AlertDialog(

title: const Text(
"New Task",
),

content: TextField(
controller: controller,
autofocus: true,
textInputAction:
TextInputAction.done,
onSubmitted: (_) {
addTask();
},
decoration:
const InputDecoration(
hintText:
"Study Flutter",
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
onPressed: addTask,
child: const Text(
"Add",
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

final theme =
Theme.of(context);

final colorScheme =
theme.colorScheme;

return Scaffold(

backgroundColor:
theme.scaffoldBackgroundColor,

appBar: AppBar(

backgroundColor:
Colors.transparent,

elevation: 0,

centerTitle: true,

title: Text(
"Daily Tasks",
style: TextStyle(
color:
colorScheme.onSurface,
fontWeight:
FontWeight.bold,
),
),

actions: [

IconButton(
icon: const Icon(
Icons.add,
),
onPressed:
showAddDialog,
),

],
),

body: Column(

children: [

Padding(

padding:
const EdgeInsets.all(
20,
),

child: Container(

padding:
const EdgeInsets.all(
20,
),

decoration:
BoxDecoration(

gradient:
LinearGradient(

colors: theme.brightness ==
Brightness.dark
? const [
Color(
0xFF1B4332),
Color(
0xFF2D6A4F),
]
: const [
Color(
0xff66BB6A),
Color(
0xff43A047),
],

begin:
Alignment.topLeft,

end: Alignment
.bottomRight,

),

borderRadius:
BorderRadius.circular(
28,
),

boxShadow: [

BoxShadow(

color: theme
.brightness ==
Brightness.dark
? Colors.black45
: Colors.green
.withOpacity(
.25),

blurRadius: 18,

offset:
const Offset(
0,
8,
),

),

],

),

child: Column(

children: [

const Text(

"Today's Progress",

style: TextStyle(
color:
Colors.white70,
fontSize: 18,
),

),

const SizedBox(
height: 20,
),

LinearProgressIndicator(

value:
app.totalTasks == 0
? 0
: app.completedTasks /
app.totalTasks,

minHeight: 12,

backgroundColor:
Colors.white24,

valueColor:
const AlwaysStoppedAnimation(
Colors.white,
),

),

const SizedBox(
height: 18,
),

Text(

app.totalTasks == 0
? "No Tasks Yet"
: "${app.completedTasks}/${app.totalTasks} Completed",

style:
const TextStyle(

color:
Colors.white,

fontSize: 22,

fontWeight:
FontWeight.bold,

),

),

],

),

),

),

Expanded(

child: app.tasks.isEmpty

? Center(

child: Column(

mainAxisAlignment:
MainAxisAlignment
.center,

children: [

Icon(

Icons.task_alt,

size: 90,

color: colorScheme
.primary,

),

const SizedBox(
height: 20,
),

Text(

"No tasks yet",

style: TextStyle(

fontSize: 24,

fontWeight:
FontWeight.bold,

color:
colorScheme
.onSurface,

),

),

const SizedBox(
height: 8,
),

Text(

"Press + to add your first task.",

style: TextStyle(

color: colorScheme
.onSurfaceVariant,

),

),

],

),

)
    : ListView.builder(

  padding:
  const EdgeInsets.fromLTRB(
    18,
    0,
    18,
    20,
  ),

  itemCount:
  app.tasks.length,

  itemBuilder:
      (context, index) {

    final task =
    app.tasks[index];

    return Card(

      margin:
      const EdgeInsets.only(
        bottom: 14,
      ),

      child: ListTile(

        contentPadding:
        const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 8,
        ),

        leading: Checkbox(

          value:
          task.completed,

          activeColor:
          colorScheme.primary,

          onChanged: (_) async {
            await app.toggleTask(
              index,
            );
          },

        ),

        title: Text(

          task.title,

          style: TextStyle(

            fontSize: 17,

            fontWeight:
            FontWeight.w600,

            decoration:
            task.completed
                ? TextDecoration
                .lineThrough
                : null,

            color: task.completed
                ? colorScheme
                .onSurfaceVariant
                : colorScheme
                .onSurface,

          ),

        ),

        trailing:
        IconButton(

          icon: const Icon(
            Icons.delete,
            color: Colors.red,
          ),

          onPressed:
              () async {

            final delete =
            await showDialog<
                bool>(
              context: context,
              builder: (_) {

                return AlertDialog(

                  title:
                  const Text(
                    "Delete Task",
                  ),

                  content:
                  Text(
                    'Delete "${task.title}"?',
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

                      onPressed:
                          () {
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

            if (delete !=
                true) {
              return;
            }

            await app
                .deleteTask(
              index,
            );

          },

        ),

      ),

    );

  },

),

),

],

),

  floatingActionButton:
  FloatingActionButton.extended(

    onPressed:
    showAddDialog,

    icon: const Icon(
      Icons.add,
    ),

    label: const Text(
      "Add Task",
    ),

  ),

);

}

}