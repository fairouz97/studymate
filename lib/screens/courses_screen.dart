import 'package:flutter/material.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  String searchQuery = '';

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
              TextField(
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: const InputDecoration(
                  hintText: 'Rechercher un cours...',
                  prefixIcon: Icon(Icons.search),
                  filled: true,
                  fillColor: Color(0xFFD9E2F3),
                  border: InputBorder.none,
                ),
              ),
              const SizedBox(height: 20),

              if ('Réseautique'.toLowerCase()
                  .contains(searchQuery.toLowerCase())) ...[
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
              ],

              if ('Base de données'.toLowerCase()
                  .contains(searchQuery.toLowerCase())) ...[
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
              ],

              if ("Développement d'applications".toLowerCase()
                  .contains(searchQuery.toLowerCase())) ...[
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
              ],

              if ('Communication professionnelle'.toLowerCase()
                  .contains(searchQuery.toLowerCase())) ...[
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
            ],
          ),
        ),
      ),
    );
  }
}