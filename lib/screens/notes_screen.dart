import 'package:flutter/material.dart';
import '../services/note_service.dart';

class NotesScreen extends StatefulWidget {
  final String courseName;

  const NotesScreen({
    super.key,
    required this.courseName,
  });

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    noteController.text =
        NoteService.getNote(widget.courseName);
  }

  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Mes notes',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        TextField(
          controller: noteController,
          maxLines: 10,
          decoration: const InputDecoration(
            hintText: 'Écrire mes notes ici...',
            filled: true,
            fillColor: Color(0xFFE2F3F5),
            border: InputBorder.none,
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFD9E2F3),
          ),
          onPressed: () {
            NoteService.saveNote(
              widget.courseName,
              noteController.text,
            );

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Notes enregistrées'),
              ),
            );
          },
          child: const Text('Enregistrer'),
        ),
      ],
    );
  }
}