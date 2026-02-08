import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/schedule_event.dart';

class ScheduleStore {
  static List<ScheduleEvent> events = [];

  static Future<void> loadEvents() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('schedule_events');
    if (raw == null) return;

    final List decoded = jsonDecode(raw);
    events = decoded.map((e) => ScheduleEvent.fromJson(e)).toList();
  }

  static Future<void> saveEvents() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'schedule_events',
      jsonEncode(events.map((e) => e.toJson()).toList()),
    );
  }

  static void addEvent(ScheduleEvent event) {
    events.add(event);
    saveEvents();
  }

  static List<ScheduleEvent> eventsForDay(DateTime day) {
    return events
        .where(
          (e) =>
              e.date.year == day.year &&
              e.date.month == day.month &&
              e.date.day == day.day,
        )
        .toList();
  }
}
