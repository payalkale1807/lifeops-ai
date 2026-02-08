/*import 'package:flutter/material.dart';
import '../services/notification_service.dart';
import '../state/task_store.dart';
import '../models/task.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = TextEditingController();

  void addTask(String text) {
    if (text.trim().isEmpty) return;
    TaskStore.tasks.add(Task(
  title: text,
  category: "Personal",
)
);
    TaskStore.saveTasks();
    NotificationService.show(text);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final today = TaskStore.tasks.where((t) {
      final now = DateTime.now();
      return t.createdAt.year == now.year &&
          t.createdAt.month == now.month &&
          t.createdAt.day == now.day;
    }).toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 60, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("LifeOps AI",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),

          // Input Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: "Paste messages, notes, reminders...",
                    border: InputBorder.none,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    addTask(controller.text);
                    controller.clear();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18)),
                  ),
                  child: const Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                    child: Text("Process"),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text("Quick Actions",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _quick(Icons.add, "Add Task",
                  () => addTask("New Task")),
              _quick(Icons.notes, "Notes", () {}),
              _quick(Icons.alarm, "Reminder",
                  () => NotificationService.show("Reminder")),
              _quick(Icons.calendar_month, "Schedule", () {}),
            ],
          ),

          const SizedBox(height: 24),

          const Text("Today's Tasks",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

          Expanded(
            child: today.isEmpty
                ? const Center(child: Text("No tasks for today"))
                : ListView(
                    children: today.map((t) {
                      return CheckboxListTile(
                        title: Text(t.title),
                        value: t.completed,
                        onChanged: (v) {
                          t.completed = v!;
                          TaskStore.saveTasks();
                          setState(() {});
                        },
                      );
                    }).toList(),
                  ),
          )
        ],
      ),
    );
  }

  Widget _quick(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.deepPurple.withOpacity(0.12),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.deepPurple),
            const SizedBox(height: 6),
            Text(label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}*/

/*import 'package:flutter/material.dart';
import '../state/task_store.dart';
import '../models/task.dart';
import '../state/app_store.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();

  void _processText() async {
    if (_controller.text.trim().isEmpty) return;

    TaskStore.addTask(
      Task(
        title: _controller.text.trim(),
        category: TaskCategory.personal,
      ),
    );

    _controller.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final todayTasks = TaskStore.todayTasks;
    final pending = todayTasks.where((t) => !t.completed).length;
    final completed = todayTasks.where((t) => t.completed).length;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 50, 16, 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          const Text(
            "LifeOps AI",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 16),

          /// PASTE INPUT CARD
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                TextField(
                  controller: _controller,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    hintText: "Paste messages, notes, reminders...",
                    border: InputBorder.none,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _processText,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text("Process"),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          /// QUICK ACTIONS
          const Text(
            "Quick Actions",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _QuickAction(
                icon: Icons.add,
                label: "Add Task",
                onTap: () => AppStore.navIndex.value = 1,
              ),
              _QuickAction(
                icon: Icons.notes,
                label: "Notes",
                onTap: () => AppStore.navIndex.value = 3,
              ),
              _QuickAction(
                icon: Icons.alarm,
                label: "Reminder",
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Reminder coming next")),
                  );
                },
              ),
              _QuickAction(
                icon: Icons.calendar_month,
                label: "Schedule",
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Schedule coming next")),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 24),

          /// TODAY OVERVIEW
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Today's Overview",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text("Pending: $pending"),
                Text("Completed: $completed"),
                Text("All Tasks: ${todayTasks.length}"),
              ],
            ),
          ),

          const SizedBox(height: 24),

          /// TODAY TASKS
          const Text(
            "Today's Tasks",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          if (todayTasks.isEmpty)
            const Text("No tasks for today 🎉")
          else
            Column(
              children: todayTasks.map((task) {
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: Checkbox(
                      value: task.completed,
                      onChanged: (v) {
                        setState(() {
                          task.completed = v!;
                          TaskStore.save();
                        });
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
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        setState(() {
                          TaskStore.remove(task);
                        });
                      },
                    ),
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}

/// QUICK ACTION TILE
class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 78,
        height: 78,
        decoration: BoxDecoration(
          color: Colors.deepPurple.withOpacity(0.1),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.deepPurple),
            const SizedBox(height: 6),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
*/

/*import 'package:flutter/material.dart';
import '../state/task_store.dart';
import '../models/task.dart';
import 'notes_screen.dart';
import 'schedule_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();

  bool _isToday(Task t) {
    final now = DateTime.now();
    return t.createdAt.year == now.year &&
        t.createdAt.month == now.month &&
        t.createdAt.day == now.day;
  }

  @override
  Widget build(BuildContext context) {
    final todayTasks =
        TaskStore.tasks.where(_isToday).toList();

    final pending =
        todayTasks.where((t) => !t.completed).length;
    final completed =
        todayTasks.where((t) => t.completed).length;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 60, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// HEADER
            const Text(
              "LifeOps AI",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            /// INPUT CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _controller,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: "Paste messages, notes, reminders…",
                      border: InputBorder.none,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () async {
                        if (_controller.text.trim().isEmpty) return;

                        TaskStore.tasks.add(
                          Task(
                            title: _controller.text.trim(),
                            category: TaskCategory.personal

                          ),
                        );

                        _controller.clear();
                        await TaskStore.saveTasks();
                        setState(() {});
                      },
                      child: const Padding(
                        padding: EdgeInsets.all(12),
                        child: Text("Process"),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// TODAY OVERVIEW
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Today's Overview",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text("Pending: $pending"),
                        Text("Completed: $completed"),
                        Text("All Tasks: ${todayTasks.length}"),
                      ],
                    ),
                  ),
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.deepPurple.withValues(alpha: 0.12),
                    child: Text(
                      todayTasks.isEmpty
                          ? "0%"
                          : "${((completed / todayTasks.length) * 100).round()}%",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 28),

            /// QUICK ACTIONS
            const Text(
              "Quick Actions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _actionTile(Icons.add, "Add Task"),
                _actionTile(Icons.notes, "Notes", onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const NotesScreen()),
                  );
                }),
                _actionTile(Icons.alarm, "Reminder"),
                _actionTile(Icons.calendar_month, "Schedule", onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const ScheduleScreen()),
  );
}),

              ],
            ),

            const SizedBox(height: 28),

            /// TODAY TASKS
            const Text(
              "Today's Tasks",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            if (todayTasks.isEmpty)
              const Text("No tasks for today."),
            
            ...todayTasks.map((task) {
              return Card(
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
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () async {
                      setState(() => TaskStore.tasks.remove(task));
                      await TaskStore.saveTasks();
                    },
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _actionTile(IconData icon, String label, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 78,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.deepPurple.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.deepPurple),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
*/

/*class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 4, vsync: this);
  }

  List<Task> filter(TaskCategory? c) =>
      TaskStore.tasksByCategory(c)..sort((a, b) => b.date.compareTo(a.date));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Tasks"),
        bottom: TabBar(
          controller: _tab,
          tabs: const [
            Tab(text: "All"),
            Tab(text: "Personal"),
            Tab(text: "Work"),
            Tab(text: "Study"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tab,
        children: [
          buildList(filter(null)),
          buildList(filter(TaskCategory.personal)),
          buildList(filter(TaskCategory.work)),
          buildList(filter(TaskCategory.study)),
        ],
      ),
    );
  }

  Widget buildList(List<Task> tasks) {
    if (tasks.isEmpty) {
      return const Center(child: Text("No tasks"));
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: tasks.map((t) {
        return Card(
          child: ListTile(
            leading: Checkbox(
              value: t.completed,
              onChanged: (v) {
                setState(() => t.completed = v!);
                TaskStore.saveTasks();
              },
            ),
            title: Text(t.title),
            subtitle: Text(
              "${t.category.name} • ${t.date.day}/${t.date.month}",
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                setState(() => TaskStore.removeTask(t));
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
import 'notes_screen.dart';
import 'tasks_screen.dart';
import 'schedule_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _pasteCtrl = TextEditingController();
  String filter = "All";

  // ---------- HELPERS ----------
  bool _isToday(DateTime d) {
    final n = DateTime.now();
    return d.year == n.year && d.month == n.month && d.day == n.day;
  }

  List<Task> get _todayTasks {
    return TaskStore.tasks.where((t) {
      final matchDate = _isToday(t.createdAt);
      final matchCat = filter == "All" || t.category == filter;
      return matchDate && matchCat;
    }).toList();
  }

  void _addFromPaste() async {
    if (_pasteCtrl.text.trim().isEmpty) return;

    TaskStore.tasks.add(
      Task(
        title: _pasteCtrl.text.trim(),
        category.name: "Personal",
      ),
    );

    await TaskStore.saveTasks();
    _pasteCtrl.clear();
    setState(() {});
  }

  // ---------- UI ----------
  @override
  Widget build(BuildContext context) {
    final pending = _todayTasks.where((t) => !t.completed).length;
    final completed = _todayTasks.where((t) => t.completed).length;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            // ---------- HEADER ----------
            const Text(
              "LifeOps",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            // ---------- PASTE BOX ----------
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _pasteCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: "Paste messages, reminders, notes…",
                      border: InputBorder.none,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: _addFromPaste,
                      child: const Text("Add"),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ---------- QUICK ACTIONS ----------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _QuickAction(
                  icon: Icons.note,
                  label: "Notes",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const NotesScreen()),
                  ),
                ),
                _QuickAction(
                  icon: Icons.task,
                  label: "Tasks",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TasksScreen()),
                  ),
                ),
                _QuickAction(
                  icon: Icons.calendar_month,
                  label: "Schedule",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ScheduleScreen()),
                  ),
                ),
                _QuickAction(
                  icon: Icons.smart_toy,
                  label: "AI",
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 24),

            // ---------- TODAY OVERVIEW ----------
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Today’s Overview",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text("Pending: $pending"),
                        Text("Completed: $completed"),
                      ],
                    ),
                  ),
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.deepPurple.withOpacity(0.1),
                    child: Text(
                      "$pending",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ---------- CATEGORY FILTER ----------
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: ["All", "Personal", "Work", "Study"].map((c) {
                  final active = filter == c;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(c),
                      selected: active,
                      onSelected: (_) => setState(() => filter = c),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 12),

            // ---------- TODAY TASKS ----------
            ..._todayTasks.map((task) {
              return Card(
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
              );
            }),

            if (_todayTasks.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(
                  child: Text(
                    "No tasks for today 🎉",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ---------- QUICK ACTION WIDGET ----------
class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: Colors.deepPurple),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}






*/

import 'package:flutter/material.dart';
import '../state/task_store.dart';
import '../models/task.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController pasteCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();

    final todayTasks = TaskStore.tasksFor(today);
    final completed = todayTasks.where((t) => t.completed).length;
    final pending = todayTasks.length - completed;
    final progress = todayTasks.isEmpty ? 0.0 : completed / todayTasks.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------------- HEADER ----------------
              const Text(
                "LifeOps AI",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              // ---------------- PASTE BOX ----------------
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: pasteCtrl,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        hintText: "Paste messages, notes, reminders...",
                        border: InputBorder.none,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          // AI parsing comes later (Step 6)
                          pasteCtrl.clear();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6C43CE),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text(
                          "Process",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // ---------------- OVERVIEW ----------------
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Today's Overview",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text("Pending: $pending"),
                          Text("Completed: $completed"),
                          Text("All Tasks: ${todayTasks.length}"),
                        ],
                      ),
                    ),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 60,
                          height: 60,
                          child: CircularProgressIndicator(
                            value: progress,
                            strokeWidth: 6,
                            backgroundColor: Colors.grey.shade200,
                            valueColor: const AlwaysStoppedAnimation(
                              Color(0xFF6C43CE),
                            ),
                          ),
                        ),
                        Text(
                          "${(progress * 100).round()}%",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // ---------------- QUICK ACTIONS ----------------
              const Text(
                "Quick Actions",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _quickAction(
                    icon: Icons.add,
                    label: "Add Task",
                    onTap: () {
                      // handled in Tasks tab
                    },
                  ),
                  _quickAction(
                    icon: Icons.notes,
                    label: "Notes",
                    onTap: () {
                      // switch bottom nav to Notes
                    },
                  ),
                  _quickAction(
                    icon: Icons.alarm,
                    label: "Reminder",
                    onTap: () {},
                  ),
                  _quickAction(
                    icon: Icons.calendar_month,
                    label: "Schedule",
                    onTap: () {},
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // ---------------- TODAY TASKS ----------------
              const Text(
                "Today's Tasks",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              if (todayTasks.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    "No tasks for today",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),

              ...todayTasks.map((task) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4F0FA),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: Checkbox(
                      value: task.completed,
                      onChanged: (v) async {
                        setState(() => task.completed = v!);
                        await TaskStore.saveTasks();
                      },
                    ),
                    title: Text(task.title),
                    subtitle: Text(
                      task.category.name,
                      style: const TextStyle(color: Colors.grey),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () async {
                        setState(() => TaskStore.tasks.remove(task));
                        await TaskStore.saveTasks();
                      },
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- QUICK ACTION WIDGET ----------------
  Widget _quickAction({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFEDE7F6),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFF6C43CE)),
            const SizedBox(height: 6),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
