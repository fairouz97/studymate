import 'package:flutter/material.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Mes cours',
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
          ),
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
    constraints: const BoxConstraints(maxWidth: 450),
    child: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          color: const Color(0xFFE2F3F5),
          child: const ListTile(
            leading: Icon(Icons.laptop),
            title: Text('Réseautique'),
            subtitle: Text('INFxxxx'),
            trailing: Icon(Icons.chevron_right),
          ),
        ),
        const SizedBox(height: 20),
        Card(
          color: const Color(0xFFFAEDF0),
          child: const ListTile(
            leading: Icon(Icons.storage),
            title: Text('Base de données'),
            subtitle: Text('INFxxxx'),
            trailing: Icon(Icons.chevron_right),
          ),
        ),
        const SizedBox(height: 20),
        Card(
          color: const Color(0xFFE4E7F5),
          child: const ListTile(
            leading: Icon(Icons.code),
            title: Text("Développement d'applications"),
            subtitle: Text('INFxxxx'),
            trailing: Icon(Icons.chevron_right),
          ),
        ),
        const SizedBox(height: 20),
        Card(
          color: const Color(0xFFE3EBF4),
          child: const ListTile(
            leading: Icon(Icons.description),
            title: Text('Communication professionnelle'),
            subtitle: Text('ENG1011'),
            trailing: Icon(Icons.chevron_right),
          ),
        ),
      ],
    ),
  ),
),
    );
  }
}