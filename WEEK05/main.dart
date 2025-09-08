import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/note.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: NotesApp(),
    );
  }
}

class NotesApp extends StatefulWidget {
  const NotesApp({super.key});

  @override
  State<NotesApp> createState() => _NotesAppState();
}

class _NotesAppState extends State<NotesApp> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  List<Note> _notes = [];

  Future<void> saveNote() async {
    final prefs = await SharedPreferences.getInstance();

    Note newNote = Note(
      title: _titleController.text,
      content: _contentController.text,
    );

    _notes.add(newNote);

    List<String> notesJson =
        _notes.map((note) => jsonEncode(note.toJson())).toList();

    await prefs.setStringList('notes', notesJson);

    _titleController.clear();
    _contentController.clear();
    setState(() {});
  }

  Future<void> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? notesJson = prefs.getStringList('notes');

    if (notesJson != null) {
      _notes = notesJson
          .map((noteStr) => Note.fromJson(jsonDecode(noteStr)))
          .toList();
    }

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadNotes(); // Automatically load on start
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Personal Notes')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: _contentController,
              decoration: const InputDecoration(labelText: 'Content'),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                ElevatedButton(
                  onPressed: saveNote,
                  child: const Text('Save'),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: loadNotes,
                  child: const Text('Load'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Saved Notes:', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: _notes.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(_notes[index].title),
                      subtitle: Text(_notes[index].content),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
