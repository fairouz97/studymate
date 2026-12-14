import 'package:flutter/material.dart';
import '../services/task_service.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = TaskService.tasks;

    final total = tasks.length;

    final completed = tasks.where(
      (task) => task.status == 'Terminé',
    ).length;

    final inProgress = tasks.where(
      (task) => task.status == 'En cours',
    ).length;

    final pending = tasks.where(
      (task) => task.status == 'À faire',
    ).length;

    final double progress =
        total == 0 ? 0.0 : completed / total;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Ma progression',
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 450),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text(
                'Progression générale',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 25),
              Center(
                child: SizedBox(
                  width: 150,
                  height: 150,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 14,
                        backgroundColor: Colors.black12,
                        color: Colors.deepPurple,
                      ),
                      Center(
                        child: Text(
                          '${(progress * 100).round()} %',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Card(
                color: const Color(0xFFE2F3F5),
                child: ListTile(
                  leading: const Icon(Icons.list_alt),
                  title: const Text('Total des tâches'),
                  trailing: Text('$total'),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                color: const Color(0xFFDDF2E1),
                child: ListTile(
                  leading: const Icon(Icons.check_circle),
                  title: const Text('Tâches terminées'),
                  trailing: Text('$completed'),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                color: const Color(0xFFE4E7F5),
                child: ListTile(
                  leading: const Icon(Icons.timelapse),
                  title: const Text('Tâches en cours'),
                  trailing: Text('$inProgress'),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                color: const Color(0xFFFAEDF0),
                child: ListTile(
                  leading: const Icon(Icons.pending_actions),
                  title: const Text('Tâches à faire'),
                  trailing: Text('$pending'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}