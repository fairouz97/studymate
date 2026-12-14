import 'package:flutter/material.dart';
import '../services/task_service.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final events = TaskService.tasks.where((task) {
      return task.date.day == selectedDate.day &&
          task.date.month == selectedDate.month &&
          task.date.year == selectedDate.year;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Calendrier',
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
              Container(
                color: const Color(0xFFE2F3F5),
                child: CalendarDatePicker(
                  initialDate: selectedDate,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2035),
                  onDateChanged: (date) {
                    setState(() {
                      selectedDate = date;
                    });
                  },
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'Événements du jour',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              if (events.isEmpty)
                const Text('Aucun événement pour cette date'),
              ...events.map((task) {
                return Card(
                  color: const Color(0xFFFAEDF0),
                  child: ListTile(
                    leading: const Icon(Icons.event),
                    title: Text(task.title),
                    subtitle: Text(task.status),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}