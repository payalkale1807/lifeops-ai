/*class ScheduleEvent {
  final String title;
  final DateTime date;

  ScheduleEvent({
    required this.title,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
        'title': title,
        'date': date.toIso8601String(),
      };

  static ScheduleEvent fromJson(Map<String, dynamic> json) {
    return ScheduleEvent(
      title: json['title'],
      date: DateTime.parse(json['date']),
    );
  }
}
*/

class ScheduleEvent {
  final DateTime date;
  final String title;
  final String description;

  ScheduleEvent({
    required this.date,
    required this.title,
    this.description = '',
  });

  Map<String, dynamic> toJson() => {
    'date': date.toIso8601String(),
    'title': title,
    'description': description,
  };

  factory ScheduleEvent.fromJson(Map<String, dynamic> json) {
    return ScheduleEvent(
      date: DateTime.parse(json['date']),
      title: json['title'],
      description: json['description'] ?? '',
    );
  }
}
