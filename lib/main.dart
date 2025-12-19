import 'package:flutter/material.dart';
import 'notes_screen.dart';

void main() {

  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyNotesApp());
}

class MyNotesApp extends StatelessWidget {
  const MyNotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'lab13',
      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),
      home: const NotesScreen(),
    );
  }
}
