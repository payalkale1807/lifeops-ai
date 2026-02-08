/*import 'package:flutter/material.dart';
import '../state/task_store.dart';
import '../models/schedule_event.dart';
import '../models/task.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  DateTime selectedDate = DateTime.now();

  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  void _addEvent() {
    final ctrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Event"),
        content: TextField(
          controller: ctrl,
          decoration: const InputDecoration(
            hintText: "e.g. Wish Riya Happy Birthday",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              if (ctrl.text.trim().isEmpty) return;

              TaskStore.scheduleEvents.add(
                ScheduleEvent(
                  title: ctrl.text.trim(),
                  date: selectedDate,
                ),
              );

              await TaskStore.saveSchedule();
              Navigator.pop(context);
              setState(() {});
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tasksForDay = TaskStore.tasks
        .where((t) => _sameDay(t.createdAt, selectedDate))
        .toList();

    final eventsForDay = TaskStore.scheduleEvents
        .where((e) => _sameDay(e.date, selectedDate))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Schedule")),
      floatingActionButton: FloatingActionButton(
        onPressed: _addEvent,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [

          /// CALENDAR
          CalendarDatePicker(
            initialDate: selectedDate,
            firstDate: DateTime(2020),
            lastDate: DateTime(2030),
            onDateChanged: (d) {
              setState(() => selectedDate = d);
            },
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [

                /// TASKS
                const Text(
                  "Tasks",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),

                if (tasksForDay.isEmpty)
                  const Text("No tasks"),

                ...tasksForDay.map((Task t) => Card(
                      child: ListTile(
                        title: Text(t.title),
                        subtitle: Text(t.category.name),
                      ),
                    )),

                const SizedBox(height: 20),

                /// EVENTS
                const Text(
                  "Events",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),

                if (eventsForDay.isEmpty)
                  const Text("No events"),

                ...eventsForDay.map((e) => Card(
                      child: ListTile(
                        title: Text(e.title),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () async {
                            setState(() =>
                                TaskStore.scheduleEvents.remove(e));
                            await TaskStore.saveSchedule();
                          },
                        ),
                      ),
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
*/

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../state/task_store.dart';
import '../models/task.dart';
import '../models/schedule_event.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  DateTime selected = DateTime.now();

  List<Task> get dayTasks => TaskStore.tasks.where((t) {
    return t.createdAt.year == selected.year &&
        t.createdAt.month == selected.month &&
        t.createdAt.day == selected.day;
  }).toList();

  List<ScheduleEvent> get dayEvents => TaskStore.events.where((e) {
    return e.date.year == selected.year &&
        e.date.month == selected.month &&
        e.date.day == selected.day;
  }).toList();

  void _addEvent() {
    final ctrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Event"),
        content: TextField(
          controller: ctrl,
          decoration: const InputDecoration(hintText: "Event title"),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              TaskStore.events.add(
                ScheduleEvent(title: ctrl.text, date: selected),
              );
              await TaskStore.saveEvents();
              Navigator.pop(context);
              setState(() {});
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final daysInMonth = DateUtils.getDaysInMonth(selected.year, selected.month);

    return Scaffold(
      appBar: AppBar(title: const Text("Schedule")),
      floatingActionButton: FloatingActionButton(
        onPressed: _addEvent,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          // ---------- CALENDAR ----------
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: daysInMonth,
              itemBuilder: (_, i) {
                final d = DateTime(selected.year, selected.month, i + 1);
                final isSelected = d.day == selected.day;

                return GestureDetector(
                  onTap: () => setState(() => selected = d),
                  child: Container(
                    width: 60,
                    margin: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.deepPurple : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          DateFormat.E().format(d),
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "${d.day}",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // ---------- CONTENT ----------
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  "Tasks",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ...dayTasks.map((t) => ListTile(title: Text(t.title))),

                const SizedBox(height: 16),

                const Text(
                  "Events",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ...dayEvents.map((e) => ListTile(title: Text(e.title))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
