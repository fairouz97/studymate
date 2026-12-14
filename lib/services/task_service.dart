import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class TaskService {
  static final List<Task> tasks = [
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

  static Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();

    final data = tasks.map((task) {
      return {
        'title': task.title,
        'date': task.date.toIso8601String(),
        'course': task.course,
        'priority': task.priority,
        'description': task.description,
        'status': task.status,
      };
    }).toList();

    await prefs.setString('tasks', jsonEncode(data));
  }

  static Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();

    final savedData = prefs.getString('tasks');

    if (savedData != null) {
      final List<dynamic> data = jsonDecode(savedData);

      tasks.clear();

      for (final item in data) {
        tasks.add(
          Task(
            title: item['title'],
            date: DateTime.parse(item['date']),
            course: item['course'],
            priority: item['priority'],
            description: item['description'],
            status: item['status'],
          ),
        );
      }
    }
  }
}