import 'package:flutter/material.dart';
import '../services/task_service.dart';

class CourseDetailsScreen extends StatelessWidget {
  final String courseName;
  final String courseCode;

  const CourseDetailsScreen({
    super.key,
    required this.courseName,
    required this.courseCode,
  });

  @override
  Widget build(BuildContext context) {
    final tasks = TaskService.tasks
        .where((task) => task.course == courseName)
        .toList();

    final completed = tasks
        .where((task) => task.status == 'Terminé')
        .length;

    final double progress =
        tasks.isEmpty ? 0.0 : completed / tasks.length;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text(
            courseName,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Cours'),
              Tab(text: 'Travaux'),
              Tab(text: 'Notes'),
            ],
          ),
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: TabBarView(
              children: [
                ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      color: const Color(0xFFE2F3F5),
                      child: Text(
                        '$courseName\n$courseCode',
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                    const SizedBox(height: 25),
                    const Text(
                      'Travaux à venir',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ...tasks
                        .where((task) => task.status != 'Terminé')
                        .map((task) => ListTile(
                              title: Text(task.title),
                              subtitle: Text(
                                '${task.date.day}/${task.date.month}/${task.date.year}',
                              ),
                            )),
                    const SizedBox(height: 25),
                    const Text(
                      'Ma progression',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    LinearProgressIndicator(
                      value: progress,
                      minHeight: 10,
                      color: Colors.deepPurple,
                      backgroundColor: Colors.black12,
                    ),
                    const SizedBox(height: 10),
                    Text('${(progress * 100).round()} %'),
                  ],
                ),
                ListView(
                  padding: const EdgeInsets.all(20),
                  children: tasks.map((task) {
                    return ListTile(
                      title: Text(task.title),
                      subtitle: Text(task.status),
                    );
                  }).toList(),
                ),
                const Center(
                  child: Text('Aucune note disponible'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}