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
        completed: json['completed'] ?? false,
      );
}
*/

/*enum TaskCategory {
  personal,
  work,
  study,
}

class Task {
  final String title;
  final TaskCategory category;
  final DateTime createdAt;
  final DateTime? dueDate;
  bool completed;

  Task({
    required this.title,
    required this.category,
    DateTime? createdAt,
    this.dueDate,
    this.completed = false,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'title': title,
        'category': category.name,
        'createdAt': createdAt.toIso8601String(),
        'dueDate': dueDate?.toIso8601String(),
        'completed': completed,
      };

  static Task fromJson(Map<String, dynamic> json) => Task(
        title: json['title'],
        category: TaskCategory.values.firstWhere(
          (e) => e.name == json['category'],
        ),
        createdAt: DateTime.parse(json['createdAt']),
        dueDate:
            json['dueDate'] != null ? DateTime.parse(json['dueDate']) : null,
        completed: json['completed'],
      );
}
*/

/*enum TaskCategory { personal, work, study }

class Task {
  final String title;
  final TaskCategory category;
  final DateTime createdAt;
  bool completed;

  Task({
    required this.title,
    required this.category,
    DateTime? createdAt,
    this.completed = false,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'title': title,
        'category': category.name,
        'createdAt': createdAt.toIso8601String(),
        'completed': completed,
      };

  static Task fromJson(Map<String, dynamic> json) => Task(
        title: json['title'],
        category: TaskCategory.values.firstWhere(
          (e) => e.name == json['category'],
          orElse: () => TaskCategory.personal,
        ),
        createdAt: DateTime.parse(json['createdAt']),
        completed: json['completed'] ?? false,
      );
}
*/

/*enum TaskCategory { all, personal, work, study }

class Task {
  final String id;
  final String title;
  final DateTime date;
  final TaskCategory category;
  bool completed;

  Task({
    required this.id,
    required this.title,
    required this.date,
    required this.category,
    this.completed = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'date': date.toIso8601String(),
        'category': category.name,
        'completed': completed,
      };

  factory Task.fromJson(Map<String, dynamic> json) => Task(
        id: json['id'],
        title: json['title'],
        date: DateTime.parse(json['date']),
        category: TaskCategory.values.firstWhere(
          (c) => c.name == json['category'],
          orElse: () => TaskCategory.personal,
        ),
        completed: json['completed'] ?? false,
      );
}
*/

/*enum TaskCategory { all, personal, work, study }

class Task {
  final String id;
  final String title;
  final DateTime date;
  final TaskCategory category;
  bool completed;

  Task({
    required this.id,
    required this.title,
    required this.date,
    required this.category,
    this.completed = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'date': date.toIso8601String(),
        'category': category.name,
        'completed': completed,
      };

  factory Task.fromJson(Map<String, dynamic> json) => Task(
        id: json['id'],
        title: json['title'],
        date: DateTime.parse(json['date']),
        category: TaskCategory.values.firstWhere(
          (c) => c.name == json['category'],
          orElse: () => TaskCategory.personal,
        ),
        completed: json['completed'] ?? false,
      );
}
*/

enum TaskCategory { personal, work, study }

class Task {
  String title;
  TaskCategory category;
  DateTime createdAt;
  bool completed;

  Task({
    required this.title,
    required this.category,
    DateTime? createdAt,
    this.completed = false,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'title': title,
    'category': category.name,
    'createdAt': createdAt.toIso8601String(),
    'completed': completed,
  };

  static Task fromJson(Map<String, dynamic> json) => Task(
    title: json['title'],
    category: TaskCategory.values.firstWhere(
      (e) => e.name == json['category'],
      orElse: () => TaskCategory.personal,
    ),
    createdAt: DateTime.parse(json['createdAt']),
    completed: json['completed'] ?? false,
  );
}
