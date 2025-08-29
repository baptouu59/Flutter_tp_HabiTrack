class Habit {
  final String id;
  String name;
  final Set<String> completedDates;

  Habit({required this.id, required this.name, Set<String>? completedDates})
    : completedDates = completedDates ?? <String>{};

  static String dateKey(DateTime d) {
    final y = d.year.toString().padLeft(4, '0');
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return "$y-$m-$day";
  }

  bool isCompletedOn(DateTime date) {
    return completedDates.contains(dateKey(date));
  }

  bool get isCompletedToday => isCompletedOn(DateTime.now());

  void toggleForDate([DateTime? date]) {
    final d = date ?? DateTime.now();
    final key = dateKey(d);
    if (completedDates.contains(key)) {
      completedDates.remove(key);
    } else {
      completedDates.add(key);
    }
  }

  int consecutiveStreak({DateTime? start}) {
    DateTime cursor = DateTime(
      start?.year ?? DateTime.now().year,
      start?.month ?? DateTime.now().month,
      start?.day ?? DateTime.now().day,
    );
    int streak = 0;
    while (completedDates.contains(dateKey(cursor))) {
      streak += 1;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'completedDates': completedDates.toList(),
  };

  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      id: json['id'] as String,
      name: json['name'] as String,
      completedDates: Set<String>.from(json['completedDates'] ?? const []),
    );
  }
}
