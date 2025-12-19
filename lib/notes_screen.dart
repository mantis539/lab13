import 'package:flutter/material.dart';
import 'database_helper.dart';
import 'package:intl/intl.dart';
import 'note.dart';


class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();
  List<Note> _notes = [];

  @override
  void initState() {
    super.initState();
    _refreshNotes();
  }


  Future<void> _refreshNotes() async {
    final data = await DatabaseHelper.instance.readAllNotes();
    setState(() {
      _notes = data;
    });
  }


  Future<void> _addNote() async {
    if (_controller.text.isEmpty) return;

    final newNote = Note(
      content: _controller.text,
      date: DateFormat('dd.MM.yyyy HH:mm').format(DateTime.now()),
    );

    await DatabaseHelper.instance.createNote(newNote);

    _controller.clear();

    _refreshNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('lab13')),
      body: Column(
        children: [
          _buildInputArea(),
          Expanded(
            child: _notes.isEmpty
                ? const Center(child: Text('notes is empty'))
                : _buildNotesList(),
          ),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Form(
        key: _formKey,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextFormField(
                controller: _controller,
                decoration: const InputDecoration(
                  hintText: 'Note something...',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'field is empty';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 75,
              height: 55, //
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _addNote();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                ),
                child: const Text('add'),
              ),
            )
          ],
        ),
      ),
    );
  }


  Widget _buildNotesList() {
    return ListView.builder(
      itemCount: _notes.length,
      itemBuilder: (context, index) {
        final note = _notes[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: ListTile(
            title: Text(note.content),
            subtitle: Text(note.date),
            leading: const CircleAvatar(child: Icon(Icons.edit_note)),
          ),
        );
      },
    );
  }
}