/*class Task {
  final String title;
  final String category;
  final String? due;

  Task({
    required this.title,
    required this.category,
    this.due,
  });
}*/






/*class Task {
  final String title;
  final String category;
  final String? due;
  final DateTime createdAt;
  bool completed;

  Task({
    required this.title,
    required this.category,
    this.due,
    DateTime? createdAt,
    this.completed = false,
  }) : createdAt = createdAt ?? DateTime.now();
}

*/






class Task {
  final String title;
  final String category;
  final String? due;
  final DateTime createdAt;
  bool completed;

  Task({
    required this.title,
    required this.category,
    this.due,
    DateTime? createdAt,
    this.completed = false,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'title': title,
        'category': category,
        'due': due,
        'createdAt': createdAt.toIso8601String(),
        'completed': completed,
      };

  static Task fromJson(Map<String, dynamic> json) => Task(
        title: json['title'],
        category: json['category'],
        due: json['due'],
        createdAt: DateTime.parse(json['createdAt']),
        completed: json['completed'],
      );
}
