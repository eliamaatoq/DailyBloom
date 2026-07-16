import 'package:flutter/material.dart';

import '../models/day_record.dart';
import '../services/storage_service.dart';

import 'day_details_screen.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({
    super.key,
  });

  @override
  State<CalendarScreen> createState() =>
      _CalendarScreenState();
}

class _CalendarScreenState
    extends State<CalendarScreen> {

List<DayRecord> records = [];

bool loading = true;

@override
void initState() {
super.initState();

loadHistory();
}

Future<void> loadHistory() async {

records =
await StorageService.getHistory();

if (!mounted) return;

setState(() {
loading = false;
});
}

Future<void> deleteDay(
DayRecord record,
) async {

await StorageService.deleteDay(
record.date,
);

await loadHistory();
}

Future<void> clearHistory() async {

await StorageService.clearHistory();

await loadHistory();
}
@override
Widget build(BuildContext context) {

final theme = Theme.of(context);
final colorScheme =
theme.colorScheme;

return Scaffold(

backgroundColor:
theme.scaffoldBackgroundColor,

appBar: AppBar(

title: const Text(
"History",
),

actions: [

if (records.isNotEmpty)

IconButton(

icon: const Icon(
Icons.delete_sweep,
),

onPressed: () {

showDialog(

context: context,

builder: (_) {

return AlertDialog(

title: const Text(
"Clear History",
),

content: const Text(
"Delete all saved days?",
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

style:
FilledButton.styleFrom(
backgroundColor:
Colors.red,
),

onPressed: () async {

Navigator.pop(
context,
);

await clearHistory();

},

child: const Text(
"Delete",
),
),

],
);
},
);
},
),

],
),

body: loading

? const Center(
child:
CircularProgressIndicator(),
)

: RefreshIndicator(

onRefresh: loadHistory,

child: records.isEmpty

? ListView(

children: [

SizedBox(

height:
MediaQuery.of(context)
.size
.height *
.65,

child: Column(

mainAxisAlignment:
MainAxisAlignment
.center,

children: [

const Text(
"🌱",
style: TextStyle(
fontSize: 90,
),
),

const SizedBox(
height: 20,
),

Text(
"No history yet",
style: TextStyle(
fontSize: 24,
fontWeight:
FontWeight.bold,
color: colorScheme
.onSurface,
),
),

const SizedBox(
height: 8,
),

Text(
"Complete a day to\nstart your journey.",
textAlign:
TextAlign.center,
style: TextStyle(
color: colorScheme
.onSurfaceVariant,
),
),

],
),
),

],
)
    : ListView.builder(

  padding:
  const EdgeInsets.all(
    16,
  ),

  itemCount:
  records.length,

  itemBuilder:
      (context, index) {

    final record =
    records[index];

    final completed =
        record.trackers
            .where(
              (tracker) =>
          tracker.completed,
        )
            .length;

    return Dismissible(

      key: ValueKey(
        record.date,
      ),

      direction:
      DismissDirection
          .endToStart,

      background:
      Container(

        margin:
        const EdgeInsets.only(
          bottom: 14,
        ),

        alignment:
        Alignment
            .centerRight,

        padding:
        const EdgeInsets.only(
          right: 24,
        ),

        decoration:
        BoxDecoration(
          color:
          Colors.red,
          borderRadius:
          BorderRadius.circular(
            22,
          ),
        ),

        child:
        const Icon(
          Icons.delete,
          color:
          Colors.white,
        ),
      ),

      onDismissed:
          (_) async {

        await deleteDay(
          record,
        );

      },

      child: Card(

        margin:
        const EdgeInsets.only(
          bottom: 14,
        ),

        child: ListTile(

          contentPadding:
          const EdgeInsets.all(
            18,
          ),

          leading:
          CircleAvatar(

            radius: 26,

            backgroundColor:
            colorScheme
                .primaryContainer,

            child: Text(
              "📅",
              style:
              const TextStyle(
                fontSize: 22,
              ),
            ),
          ),

          title: Text(
            record.date,
            style:
            TextStyle(
              fontSize: 18,
              fontWeight:
              FontWeight.bold,
              color:
              colorScheme
                  .onSurface,
            ),
          ),

          subtitle: Padding(

            padding:
            const EdgeInsets.only(
              top: 8,
            ),

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment
                  .start,

              children: [

                Text(
                  "🌱 $completed/${record.trackers.length} Trackers",
                  style:
                  TextStyle(
                    color:
                    colorScheme
                        .onSurfaceVariant,
                  ),
                ),

                const SizedBox(
                  height: 4,
                ),

                Text(
                  "💧 ${record.water}   🔥 ${record.calories}",
                  style:
                  TextStyle(
                    color:
                    colorScheme
                        .onSurfaceVariant,
                  ),
                ),

              ],
            ),
          ),

          trailing: Icon(
            Icons.chevron_right,
            color:
            colorScheme
                .onSurfaceVariant,
          ),

          onTap: () {

            Navigator.push(

              context,

              MaterialPageRoute(
                builder: (_) =>
                    DayDetailsScreen(
                      record:
                      record,
                    ),
              ),
            );
          },
        ),
      ),
    );
  },
),
),
);
}
}