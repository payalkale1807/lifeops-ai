import '../models/task.dart';

class TaskExtractor {
  static List<Task> extract(String text) {
    final lines = text
        .split(RegExp(r'[.\n]'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    return lines.map(_parseLine).toList();
  }

  static Task _parseLine(String line) {
    final lower = line.toLowerCase();

    String category = "Personal";
    if (lower.contains("assignment") || lower.contains("exam")) {
      category = "Study";
    } else if (lower.contains("meeting") || lower.contains("office")) {
      category = "Work";
    } else if (lower.contains("bill") || lower.contains("pay")) {
      category = "Finance";
    }

    String? due;
    if (lower.contains("today")) due = "Today";
    if (lower.contains("tomorrow")) due = "Tomorrow";
    if (lower.contains("friday")) due = "Friday";
    if (lower.contains("am") || lower.contains("pm")) {
      final match = RegExp(r'\d{1,2}\s?(am|pm)').firstMatch(lower);
      if (match != null) due = match.group(0);
    }

    /*return Task(
      title: line,
      category: category,
      due: due,
    );*/

    return Task(
      title: line,
      category: category,
      due: due,
    );

  }
}
