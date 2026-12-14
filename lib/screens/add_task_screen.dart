import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/task_service.dart';

class AddTaskScreen extends StatefulWidget {
  final Task? task;

  const AddTaskScreen({super.key, this.task});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  String? selectedCourse;
  DateTime? selectedDate;
  String priority = 'Moyenne';
  String status = 'À faire';

  @override
  void initState() {
    super.initState();

    if (widget.task != null) {
      final task = widget.task!;

      titleController.text = task.title;
      descriptionController.text = task.description;
      selectedCourse = task.course.isEmpty ? null : task.course;
      selectedDate = task.date;
      priority = task.priority;
      status = task.status;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final courses = <String>{
      'Réseautique',
      'Base de données',
      "Développement d'applications",
      'Communication professionnelle',
      if (selectedCourse != null) selectedCourse!,
    };

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          widget.task == null
              ? 'Nouvelle tâche'
              : 'Modifier la tâche',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 450),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Titre de la tâche *'),
                const SizedBox(height: 10),
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    hintText: 'Ex : Réviser OSPF',
                    filled: true,
                    fillColor: Color(0xFFD9E2F3),
                    border: InputBorder.none,
                  ),
                ),
                const SizedBox(height: 20),

                const Text('Cours'),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: selectedCourse,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Color(0xFFD9E2F3),
                    border: InputBorder.none,
                  ),
                  hint: const Text('Sélectionner un cours'),
                  items: courses.map((course) {
                    return DropdownMenuItem(
                      value: course,
                      child: Text(course),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCourse = value;
                    });
                  },
                ),
                const SizedBox(height: 20),

                const Text('Date limite *'),
                const SizedBox(height: 10),

                ElevatedButton(
                  onPressed: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: selectedDate ?? DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2035),
                    );

                    if (date != null && mounted) {
                      setState(() {
                        selectedDate = date;
                      });
                    }
                  },
                  child: Text(
                    selectedDate == null
                        ? 'Choisir une date'
                        : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                  ),
                ),
                const SizedBox(height: 20),

                const Text('Priorité'),
                const SizedBox(height: 10),

                Wrap(
                  spacing: 10,
                  children: ['Basse', 'Moyenne', 'Haute']
                      .map((value) {
                    return ChoiceChip(
                      label: Text(value),
                      selected: priority == value,
                      onSelected: (selected) {
                        setState(() {
                          priority = value;
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),

                if (widget.task != null) ...[
                  const Text('Statut'),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: status,
                    decoration: const InputDecoration(
                      filled: true,
                      fillColor: Color(0xFFD9E2F3),
                      border: InputBorder.none,
                    ),
                    items: ['À faire', 'En cours', 'Terminé']
                        .map((value) {
                      return DropdownMenuItem(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        status = value!;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                ],

                const Text('Description (optionnelle)'),
                const SizedBox(height: 10),
                TextField(
                  controller: descriptionController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    hintText: 'Ajouter une description...',
                    filled: true,
                    fillColor: Color(0xFFD9E2F3),
                    border: InputBorder.none,
                  ),
                ),
                const SizedBox(height: 30),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE2F3F5),
                  ),
                  onPressed: () async {
                    if (titleController.text.trim().isEmpty ||
                        selectedDate == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Veuillez remplir les champs obligatoires',
                          ),
                        ),
                      );
                      return;
                    }

                    if (widget.task == null) {
                      final newTask = Task(
                        title: titleController.text.trim(),
                        date: selectedDate!,
                        course: selectedCourse ?? '',
                        priority: priority,
                        description: descriptionController.text.trim(),
                        status: 'À faire',
                      );

                      TaskService.tasks.add(newTask);
                    } else {
                      final task = widget.task!;

                      task.title = titleController.text.trim();
                      task.date = selectedDate!;
                      task.course = selectedCourse ?? '';
                      task.priority = priority;
                      task.description =
                          descriptionController.text.trim();
                      task.status = status;
                    }

                    await TaskService.saveTasks();

                    if (context.mounted) {
                      Navigator.pop(context, true);
                    }
                  },
                  child: const Text('Enregistrer'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}