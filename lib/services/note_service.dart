import 'package:shared_preferences/shared_preferences.dart';

class NoteService {
  static Future<String> getNote(String courseName) async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString('note_$courseName') ?? '';
  }

  static Future<void> saveNote(
    String courseName,
    String note,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('note_$courseName', note);
  }
}