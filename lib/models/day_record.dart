class TrackerSnapshot {

  final String name;

  final String icon;

  final int progress;

  final int goal;

  final bool completed;

  const TrackerSnapshot({

    required this.name,

    required this.icon,

    required this.progress,

    required this.goal,

    required this.completed,

  });

  Map<String, dynamic> toJson() {

    return {

      "name": name,

      "icon": icon,

      "progress": progress,

      "goal": goal,

      "completed": completed,

    };

  }

  factory TrackerSnapshot.fromJson(

      Map<String, dynamic> json,

      ) {

    return TrackerSnapshot(

      name: json["name"] ?? "",

      icon: json["icon"] ?? "🌱",

      progress: json["progress"] ?? 0,

      goal: json["goal"] ?? 0,

      completed:
      json["completed"] ?? false,

    );

  }

}
class DayRecord {

  final String date;

  final int water;

  final int calories;

  final String diary;

  final List<String> tasks;

  final List<TrackerSnapshot> trackers;

  const DayRecord({

    required this.date,

    required this.water,

    required this.calories,

    required this.diary,

    required this.tasks,

    required this.trackers,

  });

  Map<String, dynamic> toJson() {

    return {

      "date": date,

      "water": water,

      "calories": calories,

      "diary": diary,

      "tasks": tasks,

      "trackers":

      trackers

          .map(
            (tracker) =>
            tracker.toJson(),
      )

          .toList(),

    };

  }

  factory DayRecord.fromJson(

      Map<String, dynamic> json,

      ) {

    return DayRecord(

      date:
      json["date"] ?? "",

      water:
      json["water"] ?? 0,

      calories:
      json["calories"] ?? 0,

      diary:
      json["diary"] ?? "",

      tasks:

      List<String>.from(

        json["tasks"] ?? [],

      ),

      trackers:

      (json["trackers"] as List?)

          ?.map(

            (e) =>

            TrackerSnapshot
                .fromJson(e),

      )

          .toList() ??

          [],

    );

  }

}