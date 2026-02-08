/*import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/note.dart';
import '../state/task_store.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  void _createNote() {
    final titleCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("New Note"),
        content: TextField(
          controller: titleCtrl,
          decoration: const InputDecoration(hintText: "Title"),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              if (titleCtrl.text.isEmpty) return;

              TaskStore.notes.add(
                Note(title: titleCtrl.text, content: ""),
              );

              await TaskStore.saveNotes();
              Navigator.pop(context);
              setState(() {});
            },
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  void _openEditor(Note note) async {
    final ctrl = TextEditingController(text: note.content);

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(
            title: Text(note.title),
            actions: [
              IconButton(
                icon: const Icon(Icons.copy),
                onPressed: () {
                  Clipboard.setData(
                    ClipboardData(text: "${note.title}\n\n${ctrl.text}"),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () async {
                  TaskStore.notes.remove(note);
                  await TaskStore.saveNotes();
                  Navigator.pop(context);
                },
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: ctrl,
              maxLines: null,
              decoration: const InputDecoration(
                hintText: "Write here...",
                border: InputBorder.none,
              ),
              onChanged: (value) async {
                final index = TaskStore.notes.indexOf(note);
                TaskStore.notes[index] =
                    Note(title: note.title, content: value);
                await TaskStore.saveNotes();
              },
            ),
          ),
        ),
      ),
    );

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notes")),
      floatingActionButton: FloatingActionButton(
        onPressed: _createNote,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: TaskStore.notes.length,
        itemBuilder: (_, i) {
          final note = TaskStore.notes[i];
          return Card(
            child: ListTile(
              title: Text(note.title),
              onTap: () => _openEditor(note),
            ),
          );
        },
      ),
    );
  }
}
*/

/*import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/note.dart';
import '../state/task_store.dart';
import 'dart:math';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  Note? selectedNote;
  final TextEditingController contentCtrl = TextEditingController();

  /// ADD NOTE (TITLE ONLY)
  void _addNote() {
    final titleCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("New Note"),
        content: TextField(
          controller: titleCtrl,
          decoration: const InputDecoration(hintText: "Title"),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final note = Note(
                id: Random().nextInt(999999).toString(),
                title: titleCtrl.text.trim(),
              );

              TaskStore.notes.add(note);
              await TaskStore.saveNotes();

              setState(() => selectedNote = note);
              contentCtrl.text = "";

              Navigator.pop(context);
            },
            child: const Text("Create"),
          )
        ],
      ),
    );
  }

  /// SAVE CONTENT
  Future<void> _saveContent() async {
    if (selectedNote == null) return;
    selectedNote!.content = contentCtrl.text;
    await TaskStore.saveNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notes")),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNote,
        child: const Icon(Icons.add),
      ),
      body: Row(
        children: [
          /// LEFT: NOTES LIST
          Expanded(
            flex: 2,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: TaskStore.notes.map((note) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedNote = note;
                      contentCtrl.text = note.content;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: selectedNote == note
                          ? Colors.deepPurple.withOpacity(0.1)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(note.title),
                  ),
                );
              }).toList(),
            ),
          ),

          /// RIGHT: NOTE EDITOR
          Expanded(
            flex: 3,
            child: selectedNote == null
                ? const Center(child: Text("Select a note"))
                : Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text(
                          selectedNote!.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Expanded(
                          child: TextField(
                            controller: contentCtrl,
                            maxLines: null,
                            expands: true,
                            decoration: const InputDecoration(
                              hintText: "Write here...",
                              border: OutlineInputBorder(),
                            ),
                            onChanged: (_) => _saveContent(),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.copy),
                              onPressed: () {
                                Clipboard.setData(
                                  ClipboardData(
                                    text:
                                        "${selectedNote!.title}\n\n${selectedNote!.content}",
                                  ),
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () async {
                                TaskStore.notes.remove(selectedNote);
                                await TaskStore.saveNotes();
                                setState(() {
                                  selectedNote = null;
                                  contentCtrl.clear();
                                });
                              },
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
*/

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/note.dart';
import '../state/task_store.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  // ---------- ADD NOTE (TITLE ONLY) ----------
  void _createNote() {
    final titleCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("New Note"),
        content: TextField(
          controller: titleCtrl,
          decoration: const InputDecoration(hintText: "Title"),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              if (titleCtrl.text.trim().isEmpty) return;

              final note = Note(title: titleCtrl.text.trim(), content: "");

              TaskStore.notes.add(note);
              await TaskStore.saveNotes();

              if (mounted) {
                Navigator.pop(context);
                _openNote(note);
              }
            },
            child: const Text("Create"),
          ),
        ],
      ),
    );
  }

  // ---------- OPEN NOTE ----------
  void _openNote(Note note) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => NoteEditor(note: note)),
    );

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notes")),
      floatingActionButton: FloatingActionButton(
        onPressed: _createNote,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: TaskStore.notes.length,
        itemBuilder: (_, i) {
          final note = TaskStore.notes[i];

          return GestureDetector(
            onTap: () => _openNote(note),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(note.title, style: const TextStyle(fontSize: 16)),
              ),
            ),
          );
        },
      ),
    );
  }
}

/* ===========================================================
   NOTE EDITOR SCREEN (INLINE – NO EXTRA FILE)
   =========================================================== */

class NoteEditor extends StatefulWidget {
  final Note note;

  const NoteEditor({super.key, required this.note});

  @override
  State<NoteEditor> createState() => _NoteEditorState();
}

class _NoteEditorState extends State<NoteEditor> {
  late TextEditingController contentCtrl;

  @override
  void initState() {
    super.initState();
    contentCtrl = TextEditingController(text: widget.note.content);
  }

  @override
  void dispose() {
    contentCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    widget.note.content = contentCtrl.text;
    await TaskStore.saveNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.copy),
            onPressed: () {
              Clipboard.setData(
                ClipboardData(
                  text: "${widget.note.title}\n\n${contentCtrl.text}",
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: contentCtrl.text));
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              TaskStore.notes.remove(widget.note);
              await TaskStore.saveNotes();
              if (mounted) Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: TextField(
          controller: contentCtrl,
          maxLines: null,
          keyboardType: TextInputType.multiline,
          decoration: const InputDecoration(
            hintText: "Start writing...",
            border: InputBorder.none,
          ),
          onChanged: (_) => _save(),
        ),
      ),
    );
  }
}
