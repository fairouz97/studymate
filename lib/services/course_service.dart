import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CourseService {
  static Future<void> saveCourses(
    List<Map<String, dynamic>> courses,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      'courses',
      jsonEncode(courses),
    );
  }

  static Future<List<Map<String, dynamic>>?> loadCourses() async {
    final prefs = await SharedPreferences.getInstance();

    final savedData = prefs.getString('courses');

    if (savedData == null) {
      return null;
    }

    final List<dynamic> data = jsonDecode(savedData);

    return data.map((item) {
      return Map<String, dynamic>.from(item);
    }).toList();
  }
}