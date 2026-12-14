import 'package:flutter/material.dart';
import 'add_course_screen.dart';
import 'course_details_screen.dart';
import '../services/course_service.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  String searchQuery = '';

  List<Map<String, dynamic>> courses = [
    {
      'name': 'Réseautique',
      'code': 'INFxxxx',
    },
    {
      'name': 'Base de données',
      'code': 'INFxxxx',
    },
    {
      'name': "Développement d'applications",
      'code': 'INFxxxx',
    },
    {
      'name': 'Communication professionnelle',
      'code': 'ENG1011',
    },
  ];

  final List<Color> colors = [
    const Color(0xFFE2F3F5),
    const Color(0xFFFAEDF0),
    const Color(0xFFD9E2F3),
    const Color(0xFFE2F3F5),
  ];

  final List<IconData> icons = [
    Icons.laptop,
    Icons.storage,
    Icons.code,
    Icons.description,
  ];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCourses();
  }

  Future<void> loadCourses() async {
    final savedCourses = await CourseService.loadCourses();

    if (!mounted) return;

    setState(() {
      if (savedCourses != null) {
        courses = savedCourses;
      }
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredCourses = courses.where((course) {
      return course['name']
              .toString()
              .toLowerCase()
              .contains(searchQuery.toLowerCase()) ||
          course['code']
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
            onPressed: isLoading ? null : () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddCourseScreen(),
                ),
              );

              if (result is Map && mounted) {
                final name = result['name'] ?? result['title'];
                final code = result['code'];

                if (name == null || code == null) return;

                setState(() {
                  courses.add({
                    'name': name.toString(),
                    'code': code.toString(),
                  });
                  searchQuery = '';
                });

                await CourseService.saveCourses(courses);
              }
            },
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Center(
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

                    if (filteredCourses.isEmpty)
                      const Center(
                        child: Text('Aucun cours trouvé'),
                      ),

                    ...filteredCourses.map((course) {
                      final index = courses.indexOf(course);

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 15),
                        child: Card(
                          color: colors[index % colors.length],
                          child: ListTile(
                            leading: Icon(
                              index < icons.length
                                  ? icons[index]
                                  : Icons.book,
                            ),
                            title: Text(course['name']),
                            subtitle: Text(course['code']),
                            trailing: const Icon(
                              Icons.chevron_right,
                            ),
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