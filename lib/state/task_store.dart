/*import '../models/task.dart';

class TaskStore {
  static final List<Task> tasks = [];

  static void addAll(List<Task> newTasks) {
    tasks.addAll(newTasks);
  }
}
*/

/*import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class TaskStore {
  static final List<Task> tasks = [];

  /// INIT (called from main.dart)
  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('tasks');
    if (raw != null) {
      final decoded = jsonDecode(raw) as List;
      tasks
        ..clear()
        ..addAll(decoded.map((e) => Task.fromJson(e)));
    }
  }

  /// SAVE
  static Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'tasks',
      jsonEncode(tasks.map((e) => e.toJson()).toList()),
    );
  }

  /// ADD
  static void addTask(Task task) {
    tasks.add(task);
    save();
  }

  /// REMOVE
  static void remove(Task task) {
    tasks.remove(task);
    save();
  }

  /// TODAY TASKS
  static List<Task> get todayTasks {
    final now = DateTime.now();
    return tasks.where((t) =>
        t.createdAt.year == now.year &&
        t.createdAt.month == now.month &&
        t.createdAt.day == now.day).toList();
  }
}
*/

/*import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/task.dart';
import '../models/note.dart';
import '../models/schedule_event.dart';

class TaskStore {
  /// ================= TASKS =================
  static List<Task> tasks = [];

  static Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('tasks');
    if (data != null) {
      final List list = jsonDecode(data);
      tasks = list.map((e) => Task.fromJson(e)).toList();
    }
  }

  static Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'tasks',
      jsonEncode(tasks.map((e) => e.toJson()).toList()),
    );
  }

  /// ================= NOTES =================
  static List<Note> notes = [];

  static Future<void> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('notes');
    if (data != null) {
      final List list = jsonDecode(data);
      notes = list.map((e) => Note.fromJson(e)).toList();
    }
  }

  static Future<void> saveNotes() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'notes',
      jsonEncode(notes.map((e) => e.toJson()).toList()),
    );
  }

  /// ================= SCHEDULE =================
  static List<ScheduleEvent> scheduleEvents = [];

  static Future<void> loadSchedule() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('schedule');
    if (data != null) {
      final List list = jsonDecode(data);
      scheduleEvents =
          list.map((e) => ScheduleEvent.fromJson(e)).toList();
    }
  }

  static Future<void> saveSchedule() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'schedule',
      jsonEncode(scheduleEvents.map((e) => e.toJson()).toList()),
    );
  }

  /// ================= INIT =================
  static Future<void> init() async {
    await loadTasks();
    await loadNotes();
    await loadSchedule();
  }
}
*/

/*import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';
import '../models/note.dart';
import '../models/schedule_event.dart';

class TaskStore {
  static List<Task> tasks = [];
  static List<Note> notes = [];
  static List<ScheduleEvent> events = [];

  /* ---------- INIT ---------- */
  static Future<void> init() async {
    await loadTasks();
    await loadNotes();
    await loadEvents();
  }

  /* ---------- TASKS ---------- */
  static Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('tasks');
    if (data != null) {
      final decoded = jsonDecode(data) as List;
      tasks = decoded.map((e) => Task.fromJson(e)).toList();
    }
  }

  static Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'tasks',
      jsonEncode(tasks.map((e) => e.toJson()).toList()),
    );
  }

  static List<Task> get todayTasks {
    final now = DateTime.now();
    return tasks.where((t) =>
        t.createdAt.year == now.year &&
        t.createdAt.month == now.month &&
        t.createdAt.day == now.day).toList();
  }

  /* ---------- NOTES ---------- */
  static Future<void> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('notes');
    if (data != null) {
      final decoded = jsonDecode(data) as List;
      notes = decoded.map((e) => Note.fromJson(e)).toList();
    }
  }

  static Future<void> saveNotes() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'notes',
      jsonEncode(notes.map((e) => e.toJson()).toList()),
    );
  }

  /* ---------- EVENTS ---------- */
  static Future<void> loadEvents() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('events');
    if (data != null) {
      final decoded = jsonDecode(data) as List;
      events = decoded.map((e) => ScheduleEvent.fromJson(e)).toList();
    }
  }

  static Future<void> saveEvents() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'events',
      jsonEncode(events.map((e) => e.toJson()).toList()),
    );
  }
}

*/

/*import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';
import '../models/note.dart';
import '../models/schedule_event.dart';

class TaskStore {
  static late SharedPreferences _prefs;

  static List<Task> tasks = [];
  static List<Note> notes = [];
  static List<ScheduleEvent> events = [];

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    loadTasks();
    loadNotes();
    loadEvents();
  }

  // ---------- TASKS ----------
  static void loadTasks() {
    final raw = _prefs.getString('tasks');
    if (raw == null) return;
    tasks = (jsonDecode(raw) as List)
        .map((e) => Task.fromJson(e))
        .toList();
  }

  static Future<void> saveTasks() async {
    await _prefs.setString(
      'tasks',
      jsonEncode(tasks.map((e) => e.toJson()).toList()),
    );
  }

  static List<Task> tasksFor(DateTime date, TaskCategory category) {
    return tasks.where((t) {
      final sameDay =
          t.date.year == date.year &&
          t.date.month == date.month &&
          t.date.day == date.day;

      final matchCategory =
          category == TaskCategory.all || t.category == category;

      return sameDay && matchCategory;
    }).toList();
  }

  // ---------- NOTES ----------
  static void loadNotes() {
    final raw = _prefs.getString('notes');
    if (raw == null) return;
    notes = (jsonDecode(raw) as List)
        .map((e) => Note.fromJson(e))
        .toList();
  }

  static Future<void> saveNotes() async {
    await _prefs.setString(
      'notes',
      jsonEncode(notes.map((e) => e.toJson()).toList()),
    );
  }

  // ---------- EVENTS ----------
  static void loadEvents() {
    final raw = _prefs.getString('events');
    if (raw == null) return;
    events = (jsonDecode(raw) as List)
        .map((e) => ScheduleEvent.fromJson(e))
        .toList();
  }

  static Future<void> saveEvents() async {
    await _prefs.setString(
      'events',
      jsonEncode(events.map((e) => e.toJson()).toList()),
    );
  }
}*/

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';
import '../models/note.dart';
import '../models/schedule_event.dart';

class TaskStore {
  // ---------------- DATA ----------------
  static List<Task> tasks = [];
  static List<Note> notes = [];
  static List<ScheduleEvent> events = [];

  // ---------------- INIT ----------------
  static Future<void> init() async {
    await loadTasks();
    await loadNotes();
    await loadEvents();
  }

  // ---------------- TASKS ----------------
  static List<Task> tasksFor(DateTime date, {TaskCategory? category}) {
    return tasks.where((t) {
      final sameDay =
          t.createdAt.year == date.year &&
          t.createdAt.month == date.month &&
          t.createdAt.day == date.day;

      if (!sameDay) return false;
      if (category == null) return true;

      return t.category == category;
    }).toList();
  }

  static Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('tasks');
    if (raw == null) return;

    final list = jsonDecode(raw) as List;
    tasks = list.map((e) => Task.fromJson(e)).toList();
  }

  static Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'tasks',
      jsonEncode(tasks.map((e) => e.toJson()).toList()),
    );
  }

  // ---------------- NOTES ----------------
  static Future<void> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('notes');
    if (raw == null) return;

    final list = jsonDecode(raw) as List;
    notes = list.map((e) => Note.fromJson(e)).toList();
  }

  static Future<void> saveNotes() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'notes',
      jsonEncode(notes.map((e) => e.toJson()).toList()),
    );
  }

  // ---------------- EVENTS ----------------
  static Future<void> loadEvents() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('events');
    if (raw == null) return;

    final list = jsonDecode(raw) as List;
    events = list.map((e) => ScheduleEvent.fromJson(e)).toList();
  }

  static Future<void> saveEvents() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'events',
      jsonEncode(events.map((e) => e.toJson()).toList()),
    );
  }
}
