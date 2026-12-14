import 'package:flutter/material.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Mes tâches',
          style: TextStyle(fontWeight: FontWeight.bold),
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
          constraints: const BoxConstraints(maxWidth: 400),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              CheckboxListTile(
                title: const Text('Terminer atelier Wireframe'),
                subtitle: const Text('3 oct. 2026'),
                value: false,
                onChanged: (value) {},
                controlAffinity: ListTileControlAffinity.leading,
              ),
              CheckboxListTile(
                title: const Text('Réviser OSPF'),
                subtitle: const Text('5 oct. 2026'),
                value: false,
                onChanged: (value) {},
                controlAffinity: ListTileControlAffinity.leading,
              ),
              CheckboxListTile(
                title: const Text('Exercice SQL'),
                subtitle: const Text('10 oct. 2026'),
                value: false,
                onChanged: (value) {},
                controlAffinity: ListTileControlAffinity.leading,
              ),
              CheckboxListTile(
                title: const Text('Lire chapitre 4'),
                subtitle: const Text('12 oct. 2026'),
                value: false,
                onChanged: (value) {},
                controlAffinity: ListTileControlAffinity.leading,
              ),
              CheckboxListTile(
                title: const Text('Préparer présentation orale'),
                subtitle: const Text('13 oct. 2026'),
                value: false,
                onChanged: (value) {},
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}