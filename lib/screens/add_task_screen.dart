import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/task_service.dart';
class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  String? selectedCourse;
  DateTime? selectedDate;
  String priority = 'Moyenne';

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Nouvelle tâche',
          style: TextStyle(fontWeight: FontWeight.bold),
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
                const Text('Nom de la tâche*'),
                const SizedBox(height: 10),
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    hintText: 'Ex : Réviser OSPF',
                    filled: true,
                    fillColor: Color(0xFFD9E2EE),
                    border: InputBorder.none,
                  ),
                ),
                const SizedBox(height: 20),
                const Text('Cours'),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Color(0xFFD9E2EE),
                    border: InputBorder.none,
                  ),
                  hint: const Text('Sélectionner un cours'),
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(
                      value: 'Réseautique',
                      child: Text('Réseautique'),
                    ),
                    DropdownMenuItem(
                      value: 'Base de données',
                      child: Text('Base de données'),
                    ),
                    DropdownMenuItem(
                      value: "Développement d'applications",
                      child: Text("Développement d'applications"),
                    ),
                    DropdownMenuItem(
                      value: 'Communication professionnelle',
                      child: Text('Communication professionnelle'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedCourse = value;
                    });
                  },
                ),
                const SizedBox(height: 20),
                const Text('Date limite*'),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: selectedDate ?? DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                    );

                    if (date != null && mounted) {
                      setState(() {
                        selectedDate = date;
                      });
                    }
                  },
                  icon: const Icon(Icons.calendar_today),
                  label: Text(
                    selectedDate == null
                        ? 'jj/mm/aaaa'
                        : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                  ),
                ),
                const SizedBox(height: 20),
                const Text('Priorité'),
                const SizedBox(height: 10),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    for (final item in [
                      'Faible',
                      'Moyenne',
                      'Élevée',
                    ])
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Radio<String>(
                            value: item,
                            groupValue: priority,
                            onChanged: (value) {
                              setState(() {
                                priority = value!;
                              });
                            },
                          ),
                          Text(item),
                        ],
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                const Text('Description (optionnel)'),
                const SizedBox(height: 10),
                TextField(
                  controller: descriptionController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    hintText: 'Ajouter des détails...',
                    filled: true,
                    fillColor: Color(0xFFE2F3F5),
                    border: InputBorder.none,
                  ),
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE2F3F5),
                    foregroundColor: Colors.blueGrey,
                    padding: const EdgeInsets.all(18),
                  ),
                 onPressed: () {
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

  final newTask = Task(
    title: titleController.text.trim(),
    date: selectedDate!,
    course: selectedCourse ?? '',
    priority: priority,
    description: descriptionController.text.trim(),
  );

  TaskService.tasks.add(newTask);

  Navigator.pop(context, true);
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