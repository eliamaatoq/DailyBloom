class Habit {
  String name;
  String icon;

  bool isFixed;
  bool isCalories;

  int target;
  int progress;

  bool completed;

  Habit({
    required this.name,
    required this.icon,
    this.isFixed = false,
    this.isCalories = false,
    this.target = 1,
    this.progress = 0,
    this.completed = false,
  });

  void updateProgress(int value) {
    progress = value;

    completed = progress >= target;
  }

  void increase() {
    progress++;

    if (progress >= target) {
      completed = true;
    }
  }

  void decrease() {
    if (progress > 0) {
      progress--;
    }

    completed = progress >= target;
  }

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "icon": icon,
      "isFixed": isFixed,
      "isCalories": isCalories,
      "target": target,
      "progress": progress,
      "completed": completed,
    };
  }

  factory Habit.fromJson(
      Map<String, dynamic> json,
      ) {
    return Habit(
      name: json["name"] ?? "",
      icon: json["icon"] ?? "🌱",
      isFixed: json["isFixed"] ?? false,
      isCalories: json["isCalories"] ?? false,
      target: json["target"] ?? 1,
      progress: json["progress"] ?? 0,
      completed: json["completed"] ?? false,
    );
  }

  Habit copyWith({
    String? name,
    String? icon,
    bool? isFixed,
    bool? isCalories,
    int? target,
    int? progress,
    bool? completed,
  }) {
    return Habit(
      name: name ?? this.name,
      icon: icon ?? this.icon,
      isFixed: isFixed ?? this.isFixed,
      isCalories: isCalories ?? this.isCalories,
      target: target ?? this.target,
      progress: progress ?? this.progress,
      completed: completed ?? this.completed,
    );
  }
}