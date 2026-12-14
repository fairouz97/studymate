import 'package:flutter/material.dart';
import 'tasks_screen.dart';
import 'add_task_screen.dart';
import 'courses_screen.dart';
import 'calendar_screen.dart';
import 'progress_screen.dart';
import '../services/task_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  Future<void> openPage(Widget page) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );

    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final pendingTasks = TaskService.tasks.where(
      (task) => task.status != 'Terminé',
    ).length;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'StudyMate',
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Bonjour fairouz! 👋',
                  style: TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 15),

                GestureDetector(
                  onTap: () {
                    openPage(const CoursesScreen());
                  },
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    color: const Color(0xFFE2F3F5),
                    child: const Text(
                      "Prochains cours\n2 cours aujourd'hui",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                GestureDetector(
                  onTap: () {
                    openPage(const TasksScreen());
                  },
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    color: const Color(0xFFFAEDF0),
                    child: Text(
                      'Devoirs à faire\n$pendingTasks tâches en attente',
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                GestureDetector(
                  onTap: () {
                    openPage(const CalendarScreen());
                  },
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    color: const Color(0xFFE4E7F5),
                    child: const Text(
                      'Examens à venir\n1 examen ce mois-ci',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE2F3F5),
                  ),
                  onPressed: () {
                    openPage(const AddTaskScreen());
                  },
                  child: const Text('+ Ajouter une tâche'),
                ),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        onTap: (index) {
          if (index == 1) {
            openPage(const CalendarScreen());
          } else if (index == 2) {
            openPage(const TasksScreen());
          } else if (index == 3) {
            openPage(const ProgressScreen());
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Calendrier',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.checklist),
            label: 'Tâches',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.show_chart),
            label: 'Progression',
          ),
        ],
      ),
    );
  }
}