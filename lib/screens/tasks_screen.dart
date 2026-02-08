/*import 'package:flutter/material.dart';
import '../state/task_store.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 60, 16, 16),
      children: TaskStore.tasks.map((t) {
        return Card(
          child: ListTile(
            title: Text(t.title),
            leading: Checkbox(
              value: t.completed,
              onChanged: (v) {
                t.completed = v!;
                TaskStore.saveTasks();
                setState(() {});
              },
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                TaskStore.tasks.remove(t);
                TaskStore.saveTasks();
                setState(() {});
              },
            ),
          ),
        );
      }).toList(),
    );
  }
}
*/

/*import 'package:flutter/material.dart';
import '../state/task_store.dart';
import '../models/task.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {

  String _dateLabel(DateTime d) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final date = DateTime(d.year, d.month, d.day);

    final diff = today.difference(date).inDays;

    if (diff == 0) return "Today";
    if (diff == 1) return "Yesterday";
    return "${d.day}/${d.month}/${d.year}";
  }

  @override
  Widget build(BuildContext context) {
    final List<Task> tasks = [...TaskStore.tasks]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Tasks"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (_, i) {
            final task = tasks[i];

            final bool showHeader =
                i == 0 ||
                _dateLabel(task.createdAt) !=
                    _dateLabel(tasks[i - 1].createdAt);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// DATE HEADER
                if (showHeader)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      _dateLabel(task.createdAt),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                  ),

                /// TASK CARD
                Card(
                  elevation: 1,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: ListTile(
                    leading: Checkbox(
                      value: task.completed,
                      onChanged: (v) async {
                        setState(() => task.completed = v ?? false);
                        await TaskStore.saveTasks();
                      },
                    ),
                    title: Text(
                      task.title,
                      style: TextStyle(
                        decoration: task.completed
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    subtitle: Text(task.category.name),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        setState(() => TaskStore.tasks.remove(task));
                        await TaskStore.saveTasks();
                      },
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
*/

/*import 'package:flutter/material.dart';
import '../state/task_store.dart';
import '../models/task.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final categories = ["All", "Personal", "Work", "Study"];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: categories.length, vsync: this);
  }

  String dateLabel(DateTime d) {
    final now = DateTime.now();
    final diff = DateTime(now.year, now.month, now.day)
        .difference(DateTime(d.year, d.month, d.day))
        .inDays;

    if (diff == 0) return "Today";
    if (diff == 1) return "Yesterday";
    return "${d.day}/${d.month}/${d.year}";
  }

  List<Task> _filteredTasks(String category) {
    final list = [...TaskStore.tasks]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    if (category == "All") return list;
    return list.where((t) => t.category == category).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: const Text("Tasks"),
        bottom: TabBar(
          controller: _tabController,
          tabs: categories.map((c) => Tab(text: c)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: categories.map((cat) {
          final tasks = _filteredTasks(cat);

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: tasks.length,
            itemBuilder: (_, i) {
              final task = tasks[i];
              final showHeader = i == 0 ||
                  dateLabel(task.createdAt) !=
                      dateLabel(tasks[i - 1].createdAt);

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showHeader)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        dateLabel(task.createdAt),
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.grey),
                      ),
                    ),
                  Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    child: ListTile(
                      leading: Checkbox(
                        value: task.completed,
                        onChanged: (v) async {
                          setState(() => task.completed = v!);
                          await TaskStore.saveTasks();
                        },
                      ),
                      title: Text(
                        task.title,
                        style: TextStyle(
                          decoration: task.completed
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      subtitle: Text(task.category.name),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () async {
                          setState(() => TaskStore.tasks.remove(task));
                          await TaskStore.saveTasks();
                        },
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        }).toList(),
      ),
    );
  }
}
*/

import 'package:flutter/material.dart';
import '../state/task_store.dart';
import '../models/task.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
  }

  String dateLabel(DateTime d) {
    final now = DateTime.now();
    final diff = DateTime(
      now.year,
      now.month,
      now.day,
    ).difference(DateTime(d.year, d.month, d.day)).inDays;

    if (diff == 0) return "Today";
    if (diff == 1) return "Yesterday";
    return "${d.day}/${d.month}/${d.year}";
  }

  List<Task> filterTasks(int tab) {
    if (tab == 0) return TaskStore.tasks;

    final cat = TaskCategory.values[tab - 1];
    return TaskStore.tasks.where((t) => t.category == cat).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tasks"),
        bottom: TabBar(
          controller: tabController,
          tabs: const [
            Tab(text: "All"),
            Tab(text: "Personal"),
            Tab(text: "Work"),
            Tab(text: "Study"),
          ],
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: List.generate(4, (index) {
          final tasks = filterTasks(index)
            ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

          if (tasks.isEmpty) {
            return const Center(child: Text("No tasks"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: tasks.length,
            itemBuilder: (_, i) {
              final task = tasks[i];
              final showHeader =
                  i == 0 ||
                  dateLabel(task.createdAt) !=
                      dateLabel(tasks[i - 1].createdAt);

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showHeader)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        dateLabel(task.createdAt),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: ListTile(
                      leading: Checkbox(
                        value: task.completed,
                        onChanged: (v) async {
                          setState(() => task.completed = v!);
                          await TaskStore.saveTasks();
                        },
                      ),
                      title: Text(
                        task.title,
                        style: TextStyle(
                          decoration: task.completed
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      subtitle: Text(task.category.name.toUpperCase()),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () async {
                          setState(() => TaskStore.tasks.remove(task));
                          await TaskStore.saveTasks();
                        },
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        }),
      ),
    );
  }
}
