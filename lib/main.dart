/*import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const LifeOpsApp());
}

class LifeOpsApp extends StatelessWidget {
  const LifeOpsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _textController = TextEditingController();
  File? _image;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (picked != null) {
      setState(() {
        _image = File(picked.path);
      });
    }
  }

  void _process() {
    // For now, just preview input.
    // Next step: OCR (if image) → AI extraction.
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Input Preview"),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_textController.text.isNotEmpty) ...[
                const Text("Text:", style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(_textController.text),
                const SizedBox(height: 12),
              ],
              if (_image != null) ...[
                const Text("Image:", style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Image.file(_image!, height: 180),
              ],
              if (_textController.text.isEmpty && _image == null)
                const Text("Nothing to process."),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK"))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("LifeOps AI")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Paste anything",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _textController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Messages, notes, reminders…",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              "Or add a screenshot",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: _pickImage,
                  icon: const Icon(Icons.image),
                  label: const Text("Pick Image"),
                ),
                const SizedBox(width: 12),
                if (_image != null)
                  const Text("Image selected", style: TextStyle(color: Colors.green)),
              ],
            ),

            if (_image != null) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(_image!, height: 140),
              ),
            ],

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _process,
                child: const Text("Process"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
*/

/*import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

void main() {
  runApp(const LifeOpsApp());
}

/* ===================== APP ===================== */

class LifeOpsApp extends StatelessWidget {
  const LifeOpsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

/* ===================== MODEL ===================== */

class Task {
  final String title;
  final String category;
  final String? due;

  Task({required this.title, required this.category, this.due});
}

/* ===================== AI EXTRACTOR ===================== */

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

    final timeMatch = RegExp(r'\d{1,2}\s?(am|pm)').firstMatch(lower);
    if (timeMatch != null) due = timeMatch.group(0);

    return Task(title: line, category: category, due: due);
  }
}

/* ===================== UI ===================== */

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _textController = TextEditingController();
  File? _image;
  bool _processing = false;

  final ImagePicker _picker = ImagePicker();
  final TextRecognizer _textRecognizer =
      TextRecognizer(script: TextRecognitionScript.latin);

  Future<void> _pickImage() async {
    final XFile? picked =
        await _picker.pickImage(source: ImageSource.gallery, imageQuality: 85);
    if (picked != null) {
      setState(() => _image = File(picked.path));
    }
  }

  Future<void> _process() async {
    if (_textController.text.isEmpty && _image == null) {
      _showTasks([]);
      return;
    }

    setState(() => _processing = true);

    String extractedText = _textController.text;

    // OCR if image exists
    if (_image != null) {
      final inputImage = InputImage.fromFile(_image!);
      final recognizedText =
          await _textRecognizer.processImage(inputImage);
      extractedText +=
          (extractedText.isNotEmpty ? "\n" : "") + recognizedText.text;
    }

    final tasks = TaskExtractor.extract(extractedText);

    setState(() => _processing = false);

    _showTasks(tasks);
  }

  void _showTasks(List<Task> tasks) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Tasks Created"),
        content: SizedBox(
          width: double.maxFinite,
          child: tasks.isEmpty
              ? const Text("No tasks detected.")
              : ListView.builder(
                  shrinkWrap: true,
                  itemCount: tasks.length,
                  itemBuilder: (_, i) {
                    final t = tasks[i];
                    return ListTile(
                      title: Text(t.title),
                      subtitle: Text(
                        "${t.category}${t.due != null ? " • ${t.due}" : ""}",
                      ),
                    );
                  },
                ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    _textRecognizer.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("LifeOps AI")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Paste text",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _textController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Messages, notes, reminders…",
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              "Or add a screenshot",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: _pickImage,
                  icon: const Icon(Icons.image),
                  label: const Text("Pick Image"),
                ),
                const SizedBox(width: 12),
                if (_image != null)
                  const Text("Image selected",
                      style: TextStyle(color: Colors.green)),
              ],
            ),

            if (_image != null) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(_image!, height: 140),
              ),
            ],

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _processing ? null : _process,
                child: _processing
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Process"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
*/

/*import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

void main() {
  runApp(const LifeOpsApp());
}

/* ===================== MODELS ===================== */

class Task {
  final String title;
  final String category;
  final String? due;

  Task({required this.title, required this.category, this.due});
}

class TaskStore {
  static final List<Task> tasks = [];
}

/* ===================== AI ===================== */

class TaskExtractor {
  static List<Task> extract(String text) {
    final lines = text
        .split(RegExp(r'[.\n]'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    return lines.map(_parse).toList();
  }

  static Task _parse(String line) {
    final l = line.toLowerCase();
    String category = "Personal";

    if (l.contains("assignment") || l.contains("exam")) category = "Study";
    else if (l.contains("meeting")) category = "Work";
    else if (l.contains("bill") || l.contains("pay")) category = "Finance";

    String? due;
    if (l.contains("tomorrow")) due = "Tomorrow";
    if (l.contains("friday")) due = "Friday";

    final time = RegExp(r'\d{1,2}:\d{2}\s?(am|pm)').firstMatch(l);
    if (time != null) due = time.group(0);

    return Task(title: line, category: category, due: due);
  }
}

/* ===================== APP ===================== */

class LifeOpsApp extends StatelessWidget {
  const LifeOpsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
      ),
      home: const MainShell(),
    );
  }
}

/* ===================== SHELL ===================== */

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  final pages = const [
    HomeScreen(),
    TasksScreen(),
    AddScreen(),
    ChatScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.task), label: "Tasks"),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle, size: 32), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: "AI"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

/* ===================== HOME ===================== */

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController controller = TextEditingController();
  final picker = ImagePicker();
  final recognizer = TextRecognizer(script: TextRecognitionScript.latin);

  Future<void> processText(String text) async {
    final tasks = TaskExtractor.extract(text);
    TaskStore.tasks.addAll(tasks);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 60, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("LifeOps AI", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          TextField(
            controller: controller,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: "Paste messages, notes, reminders…",
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => processText(controller.text),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: const Padding(
              padding: EdgeInsets.all(14),
              child: Text("Process"),
            ),
          ),
        ],
      ),
    );
  }
}

/* ===================== TASKS ===================== */

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 60, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Your Tasks", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: TaskStore.tasks.length,
              itemBuilder: (_, i) {
                final t = TaskStore.tasks[i];
                return Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: ListTile(
                    title: Text(t.title),
                    subtitle: Text("${t.category}${t.due != null ? " • ${t.due}" : ""}"),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}

/* ===================== PLACEHOLDERS ===================== */

class AddScreen extends StatelessWidget {
  const AddScreen({super.key});
  @override Widget build(BuildContext c) => const Center(child: Text("Quick Add"));
}

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});
  @override Widget build(BuildContext c) => const Center(child: Text("AI Chat"));
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override Widget build(BuildContext c) => const Center(child: Text("Profile"));
}
*/

/*import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();
  runApp(const LifeOpsApp());
}

/* ===================== NOTIFICATIONS ===================== */

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await _plugin.initialize(settings);
  }

  static Future<void> schedule(String title) async {
    await _plugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      "LifeOps Reminder",
      title,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'lifeops',
          'LifeOps Tasks',
          importance: Importance.max,
        ),
      ),
    );
  }
}

/* ===================== MODELS ===================== */

class Task {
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
}

class TaskStore {
  static final List<Task> tasks = [];
}

/* ===================== AI ===================== */

class TaskExtractor {
  static List<Task> extract(String text) {
    final lines = text
        .split(RegExp(r'[.\n]'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    return lines.map(_parse).toList();
  }

  static Task _parse(String line) {
    final l = line.toLowerCase();
    String category = "Personal";

    if (l.contains("assignment") || l.contains("exam")) category = "Study";
    else if (l.contains("meeting")) category = "Work";
    else if (l.contains("bill") || l.contains("pay")) category = "Finance";

    String? due;
    if (l.contains("tomorrow")) due = "Tomorrow";
    if (l.contains("today")) due = "Today";

    final time = RegExp(r'\d{1,2}(:\d{2})?\s?(am|pm)').firstMatch(l);
    if (time != null) due = time.group(0);

    return Task(title: line, category: category, due: due);
  }
}

/* ===================== HELPERS ===================== */

String dateLabel(DateTime date) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final taskDay = DateTime(date.year, date.month, date.day);
  final diff = today.difference(taskDay).inDays;

  if (diff == 0) return "Today";
  if (diff == 1) return "Yesterday";
  return "${date.day}/${date.month}/${date.year}";
}

/* ===================== APP ===================== */

class LifeOpsApp extends StatelessWidget {
  const LifeOpsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
        primaryColor: Colors.deepPurple,
      ),
      home: const MainShell(),
    );
  }
}

/* ===================== SHELL ===================== */

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  final pages = const [
    HomeScreen(),
    TasksScreen(),
    AddScreen(),
    ChatScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepPurple,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.task), label: "Tasks"),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle, size: 36), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: "AI"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

/* ===================== HOME ===================== */

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = TextEditingController();

  void processText() {
    final tasks = TaskExtractor.extract(controller.text);
    TaskStore.tasks.addAll(tasks);

    for (final t in tasks) {
      NotificationService.schedule(t.title);
    }

    controller.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final pending = TaskStore.tasks.where((t) => !t.completed).length;
    final completed = TaskStore.tasks.where((t) => t.completed).length;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 60, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("LifeOps AI",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),

          TextField(
            controller: controller,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: "Paste messages, notes, reminders…",
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),

          const SizedBox(height: 16),

          ElevatedButton(
            onPressed: processText,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Padding(
              padding: EdgeInsets.all(14),
              child: Text("Process"),
            ),
          ),

          const SizedBox(height: 24),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Today’s Status",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text("Pending tasks: $pending"),
                Text("Completed tasks: $completed"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/* ===================== TASKS ===================== */

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  @override
  Widget build(BuildContext context) {
    final tasks = TaskStore.tasks;
    tasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 60, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Your Tasks",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),

          Expanded(
            child: ListView.builder(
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

                    Dismissible(
                      key: ValueKey(task),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        color: Colors.redAccent,
                        child:
                            const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (_) {
                        setState(() => TaskStore.tasks.remove(task));
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                        child: ListTile(
                          leading: Checkbox(
                            value: task.completed,
                            onChanged: (v) =>
                                setState(() => task.completed = v!),
                          ),
                          title: Text(
                            task.title,
                            style: TextStyle(
                              decoration: task.completed
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          subtitle: Text(
                            "${task.category}${task.due != null ? " • ${task.due}" : ""}",
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/* ===================== PLACEHOLDERS ===================== */

class AddScreen extends StatelessWidget {
  const AddScreen({super.key});
  @override
  Widget build(BuildContext c) =>
      const Center(child: Text("Quick Add (Image OCR next)"));
}

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});
  @override
  Widget build(BuildContext c) =>
      const Center(child: Text("AI Chat (Coming Soon)"));
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext c) =>
      const Center(child: Text("Profile"));
}
*/

/*import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();
  await TaskStore.load();
  runApp(const LifeOpsApp());
}

/* ===================== NOTIFICATIONS ===================== */

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await _plugin.initialize(settings);
  }

  static Future<void> notify(String title) async {
    await _plugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      "LifeOps Reminder",
      title,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'lifeops',
          'LifeOps Tasks',
          importance: Importance.max,
        ),
      ),
    );
  }
}

/* ===================== MODEL ===================== */

class Task {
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
        completed: json['completed'],
      );
}

/* ===================== STORE ===================== */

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
    await prefs.setString(
      'tasks',
      jsonEncode(tasks.map((e) => e.toJson()).toList()),
    );
  }
}

/* ===================== AI PARSER ===================== */

class TaskExtractor {
  static List<Task> extract(String text) {
    final lines = text
        .split(RegExp(r'[.\n]'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    return lines.map(_parse).toList();
  }

  static Task _parse(String line) {
    final l = line.toLowerCase();
    String category = "Personal";

    if (l.contains("assignment") || l.contains("exam")) category = "Study";
    else if (l.contains("meeting")) category = "Work";
    else if (l.contains("bill") || l.contains("pay")) category = "Finance";

    String? due;
    if (l.contains("today")) due = "Today";
    if (l.contains("tomorrow")) due = "Tomorrow";

    final time = RegExp(r'\d{1,2}(:\d{2})?\s?(am|pm)').firstMatch(l);
    if (time != null) due = time.group(0);

    return Task(title: line, category: category, due: due);
  }
}

/* ===================== HELPERS ===================== */

bool isToday(DateTime d) {
  final now = DateTime.now();
  return d.year == now.year && d.month == now.month && d.day == now.day;
}

String dateLabel(DateTime date) {
  final now = DateTime.now();
  final diff = DateTime(now.year, now.month, now.day)
      .difference(DateTime(date.year, date.month, date.day))
      .inDays;

  if (diff == 0) return "Today";
  if (diff == 1) return "Yesterday";
  return "${date.day}/${date.month}/${date.year}";
}

/* ===================== APP ===================== */

class LifeOpsApp extends StatelessWidget {
  const LifeOpsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
        primaryColor: Colors.deepPurple,
      ),
      home: const MainShell(),
    );
  }
}

/* ===================== SHELL ===================== */

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  final pages = const [
    HomeScreen(),
    TasksScreen(),
    SizedBox(),
    ChatScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) async {
          if (i == 2) {
            final picker = ImagePicker();
            final file = await picker.pickImage(source: ImageSource.gallery);
            if (file != null) {
              final recognizer =
                  TextRecognizer(script: TextRecognitionScript.latin);
              final input = InputImage.fromFilePath(file.path);
              final result = await recognizer.processImage(input);
              final tasks = TaskExtractor.extract(result.text);

              TaskStore.tasks.addAll(tasks);
              await TaskStore.save();

              for (final t in tasks) {
                NotificationService.notify(t.title);
              }

              setState(() => index = 1);
            }
          } else {
            setState(() => index = i);
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepPurple,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.task), label: "Tasks"),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle, size: 36), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: "AI"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

/* ===================== HOME ===================== */

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = TextEditingController();

  void processText() async {
    final tasks = TaskExtractor.extract(controller.text);
    TaskStore.tasks.addAll(tasks);
    await TaskStore.save();

    for (final t in tasks) {
      NotificationService.notify(t.title);
    }

    controller.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final todayTasks =
        TaskStore.tasks.where((t) => isToday(t.createdAt)).toList();
    final pending = todayTasks.where((t) => !t.completed).length;
    final completed = todayTasks.where((t) => t.completed).length;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 60, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("LifeOps AI",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),

          TextField(
            controller: controller,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: "Paste messages, notes, reminders…",
              filled: true,
              fillColor: Colors.white,
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),

          const SizedBox(height: 16),

          ElevatedButton(
            onPressed: processText,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            child: const Padding(
              padding: EdgeInsets.all(14),
              child: Text("Process"),
            ),
          ),

          const SizedBox(height: 24),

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
                        const Text("Today’s Status",
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text("Pending: $pending"),
                        Text("Completed: $completed"),
                      ]),
                ),
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.deepPurple.withOpacity(0.1),
                  child: Text(
                    "$pending",
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple),
                  ),
                )
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text("Today’s Tasks",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),

          Expanded(
            child: ListView(
              children: todayTasks.map((task) {
                return Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: ListTile(
                    leading: Checkbox(
                      value: task.completed,
                      onChanged: (v) async {
                        setState(() => task.completed = v!);
                        await TaskStore.save();
                      },
                    ),
                    title: Text(
                      task.title,
                      style: TextStyle(
                          decoration: task.completed
                              ? TextDecoration.lineThrough
                              : null),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        setState(() => TaskStore.tasks.remove(task));
                        await TaskStore.save();
                      },
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

/* ===================== TASKS ===================== */

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});
  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  @override
  Widget build(BuildContext context) {
    final tasks = [...TaskStore.tasks]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 60, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Your Tasks",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),

          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (_, i) {
                final task = tasks[i];
                final header = i == 0 ||
                    dateLabel(task.createdAt) !=
                        dateLabel(tasks[i - 1].createdAt);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (header)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Text(dateLabel(task.createdAt),
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey)),
                      ),
                    Dismissible(
                      key: ValueKey(task),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        color: Colors.redAccent,
                        child:
                            const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (_) async {
                        setState(() => TaskStore.tasks.remove(task));
                        await TaskStore.save();
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                        child: ListTile(
                          leading: Checkbox(
                            value: task.completed,
                            onChanged: (v) async {
                              setState(() => task.completed = v!);
                              await TaskStore.save();
                            },
                          ),
                          title: Text(
                            task.title,
                            style: TextStyle(
                                decoration: task.completed
                                    ? TextDecoration.lineThrough
                                    : null),
                          ),
                          subtitle: Text(
                              "${task.category}${task.due != null ? " • ${task.due}" : ""}"),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/* ===================== PLACEHOLDERS ===================== */

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});
  @override
  Widget build(BuildContext c) =>
      const Center(child: Text("AI Chat (next)"));
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext c) =>
      const Center(child: Text("Profile"));
}
*/

/*import 'package:flutter/material.dart';
import 'state/task_store.dart';
import 'services/notification_service.dart';
import 'screens/home_screen.dart';
import 'screens/tasks_screen.dart';
import 'screens/notes_screen.dart';
import 'screens/ai_chat_screen.dart';
import 'screens/profile_screen.dart';
import 'state/notes_store.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await TaskStore.init();
  await NotificationService.init();
  runApp(const LifeOpsApp());
}

class LifeOpsApp extends StatelessWidget {
  const LifeOpsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
        primaryColor: Colors.deepPurple,
        fontFamily: 'Roboto',
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  final pages = const [
    HomeScreen(),
    TasksScreen(),
    AIChatScreen(),
    NotesScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.task), label: "Tasks"),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: "AI"),
          BottomNavigationBarItem(icon: Icon(Icons.notes), label: "Notes"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
*/

/*import 'package:flutter/material.dart';
import 'state/task_store.dart';

import 'screens/home_screen.dart';
import 'screens/tasks_screen.dart';
import 'screens/notes_screen.dart';
import 'screens/schedule_screen.dart';
import 'screens/ai_chat_screen.dart';
import 'screens/profile_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await TaskStore.init(); // VERY IMPORTANT
  runApp(const LifeOpsApp());
}

class LifeOpsApp extends StatelessWidget {
  const LifeOpsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LifeOps AI',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
        primaryColor: const Color(0xFF6C4AB6),
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    TasksScreen(),
    AIScreen(),
    NotesScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_index],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _index,
          onTap: (i) => setState(() => _index = i),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF6C4AB6),
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.checklist_rounded),
              label: "Tasks",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.smart_toy_rounded),
              label: "AI",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notes_rounded),
              label: "Notes",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
*/

/*import 'package:flutter/material.dart';
import 'state/task_store.dart';
import 'screens/home_screen.dart';
import  'state/schedule_store.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await TaskStore.loadTasks();
  await TaskStore.loadNotes();
  await ScheduleStore.loadEvents();

  runApp(const LifeOpsApp());
}

class LifeOpsApp extends StatelessWidget {
  const LifeOpsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LifeOps AI',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: const HomeScreen(),
    );
  }
}
*/

import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/tasks_screen.dart';
import 'screens/notes_screen.dart';
import 'screens/schedule_screen.dart';
import 'screens/ai_chat_screen.dart';
import 'screens/profile_screen.dart';
import 'state/task_store.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await TaskStore.init();
  runApp(const LifeOpsApp());
}

class LifeOpsApp extends StatelessWidget {
  const LifeOpsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF6F6FA),
        primaryColor: const Color(0xFF6C4AB6),
        useMaterial3: true,
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  final screens = const [
    HomeScreen(),
    TasksScreen(),
    AIChatScreen(),
    NotesScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: "Home"),
          NavigationDestination(icon: Icon(Icons.check_circle), label: "Tasks"),
          NavigationDestination(icon: Icon(Icons.auto_awesome), label: "AI"),
          NavigationDestination(icon: Icon(Icons.notes), label: "Notes"),
          NavigationDestination(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
