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

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadNote();
  }

  Future<void> loadNote() async {
    final note = await NoteService.getNote(
      widget.courseName,
    );

    if (!mounted) return;

    setState(() {
      noteController.text = note;
      isLoading = false;
    });
  }

  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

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
          onPressed: () async {
            await NoteService.saveNote(
              widget.courseName,
              noteController.text,
            );

            if (!context.mounted) return;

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