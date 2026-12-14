import 'package:flutter/material.dart';
import '../services/task_service.dart';
import 'add_task_screen.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  String selectedStatus = 'À faire';

  @override
  Widget build(BuildContext context) {
    final filteredTasks = TaskService.tasks.where(
      (task) => task.status == selectedStatus,
    ).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Mes tâches',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddTaskScreen(),
                ),
              );

              if (result == true && mounted) {
                setState(() {
                  selectedStatus = 'À faire';
                });
              }
            },
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 450),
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
                              controlAffinity:
                                  ListTileControlAffinity.leading,
                              onChanged: (value) async {
                                setState(() {
                                  task.status = value == true
                                      ? 'Terminé'
                                      : 'À faire';
                                });

                                await TaskService.saveTasks();
                              },
                              secondary: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit),
                                    onPressed: () async {
                                      final result =
                                          await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              AddTaskScreen(task: task),
                                        ),
                                      );

                                      if (result == true && mounted) {
                                        setState(() {
                                          selectedStatus = task.status;
                                        });
                                      }
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete_outline,
                                    ),
                                    color: Colors.red,
                                    onPressed: () async {
                                      final confirm =
                                          await showDialog<bool>(
                                        context: context,
                                        builder: (context) =>
                                            AlertDialog(
                                          title: const Text(
                                            'Supprimer la tâche',
                                          ),
                                          content: Text(
                                            'Voulez-vous supprimer ${task.title} ?',
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(
                                                context,
                                                false,
                                              ),
                                              child: const Text(
                                                'Annuler',
                                              ),
                                            ),
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(
                                                context,
                                                true,
                                              ),
                                              child: const Text(
                                                'Supprimer',
                                                style: TextStyle(
                                                  color: Colors.red,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );

                                      if (confirm == true && mounted) {
                                        setState(() {
                                          TaskService.tasks.remove(task);
                                        });

                                        await TaskService.saveTasks();
                                      }
                                    },
                                  ),
                                ],
                              ),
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