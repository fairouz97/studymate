import 'package:flutter/material.dart';
import '../models/task.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final List<Task> tasks = [
    Task(
      title: 'Terminer atelier Wireframe',
      date: DateTime(2026, 10, 3),
    ),
    Task(
      title: 'Réviser OSPF',
      date: DateTime(2026, 10, 5),
    ),
    Task(
      title: 'Exercice SQL',
      date: DateTime(2026, 10, 10),
    ),
    Task(
      title: 'Lire chapitre 4',
      date: DateTime(2026, 10, 12),
    ),
    Task(
      title: 'Préparer présentation orale',
      date: DateTime(2026, 10, 13),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Mes tâches',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];

              return CheckboxListTile(
                title: Text(
                  task.title,
                  style: TextStyle(
                    decoration: task.status == 'Terminé'
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                subtitle: Text(
                  '${task.date.day}/${task.date.month}/${task.date.year}',
                ),
                value: task.status == 'Terminé',
                onChanged: (value) {
                  setState(() {
                    task.status =
                        value == true ? 'Terminé' : 'À faire';
                  });
                },
                controlAffinity:
                    ListTileControlAffinity.leading,
              );
            },
          ),
        ),
      ),
    );
  }
}