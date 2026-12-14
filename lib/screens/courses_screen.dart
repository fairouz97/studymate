import 'package:flutter/material.dart';
import 'add_course_screen.dart';
import 'course_details_screen.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  String searchQuery = '';

  static final List<Map<String, dynamic>> courses = [
    {
      'name': 'Réseautique',
      'code': 'INFxxxx',
      'color': const Color(0xFFE2F3F5),
      'icon': Icons.laptop,
    },
    {
      'name': 'Base de données',
      'code': 'INFxxxx',
      'color': const Color(0xFFFAEDF0),
      'icon': Icons.storage,
    },
    {
      'name': "Développement d'applications",
      'code': 'INFxxxx',
      'color': const Color(0xFFE4E7F5),
      'icon': Icons.code,
    },
    {
      'name': 'Communication professionnelle',
      'code': 'ENG1011',
      'color': const Color(0xFFE3EBF4),
      'icon': Icons.description,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredCourses = courses.where((course) {
      return course['name']
          .toString()
          .toLowerCase()
          .contains(searchQuery.toLowerCase());
    }).toList();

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
            icon: const Icon(Icons.add),
            onPressed: () async {
              final result =
                  await Navigator.push<Map<String, String>>(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const AddCourseScreen(),
                ),
              );

              if (result != null && mounted) {
                setState(() {
                  courses.add({
                    'name': result['name'],
                    'code': result['code'],
                    'color': const Color(0xFFE2F3F5),
                    'icon': Icons.book,
                  });

                  searchQuery = '';
                });
              }
            },
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 450),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              TextFormField(
                key: ValueKey(courses.length),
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
              ...filteredCourses.map((course) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Card(
                    color: course['color'],
                    child: ListTile(
                      leading: Icon(course['icon']),
                      title: Text(course['name']),
                      subtitle: Text(course['code']),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                CourseDetailsScreen(
                              courseName: course['name'],
                              courseCode: course['code'],
                            ),
                          ),
                        );
                      },
                    ),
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