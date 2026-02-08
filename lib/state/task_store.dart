/*import '../models/task.dart';

class TaskStore {
  static final List<Task> tasks = [];

  static void addAll(List<Task> newTasks) {
    tasks.addAll(newTasks);
  }
}
*/





import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class TaskStore {
  static List<Task> tasks = [];

  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('tasks');
    if (data != null) {
      final List decoded = jsonDecode(data);
      tasks = decoded.map((e) => Task.fromJson(e)).toList();
    }
  }

  static Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    final data = jsonEncode(tasks.map((e) => e.toJson()).toList());
    await prefs.setString('tasks', data);
  }
}
