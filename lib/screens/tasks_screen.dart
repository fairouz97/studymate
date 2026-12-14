import 'package:flutter/material.dart';
import '../models/task.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  String selectedStatus = 'À faire';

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
    final filteredTasks = tasks.where(
      (task) => task.status == selectedStatus,
    ).toList();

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
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'À faire',
                      label: Text('À faire'),
                    ),
                    ButtonSegment(
                      value: 'En cours',
                      label: Text('En cours'),
                    ),
                    ButtonSegment(
                      value: 'Terminé',
                      label: Text('Terminé'),
                    ),
                  ],
                  selected: {selectedStatus},
                  onSelectionChanged: (selection) {
                    setState(() {
                      selectedStatus = selection.first;
                    });
                  },
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: filteredTasks.isEmpty
                      ? const Center(
                          child: Text('Aucune tâche'),
                        )
                      : ListView.builder(
                          itemCount: filteredTasks.length,
                          itemBuilder: (context, index) {
                            final task = filteredTasks[index];

                            return CheckboxListTile(
                              title: Text(
                                task.title,
                                style: TextStyle(
                                  decoration:
                                      task.status == 'Terminé'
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
                                  task.status = value == true
                                      ? 'Terminé'
                                      : 'À faire';
                                });
                              },
                              controlAffinity:
                                  ListTileControlAffinity.leading,
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}