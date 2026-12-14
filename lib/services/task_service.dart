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
}