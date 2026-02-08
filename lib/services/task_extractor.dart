import '../models/task.dart';

class TaskExtractor {
  static Task extract(String text) {
    final lower = text.toLowerCase();

    TaskCategory category = TaskCategory.personal;

    if (lower.contains("study") || lower.contains("exam")) {
      category = TaskCategory.study;
    } else if (lower.contains("meeting") || lower.contains("office")) {
      category = TaskCategory.work;
    }

    return Task(title: text, category: category);
  }
}
