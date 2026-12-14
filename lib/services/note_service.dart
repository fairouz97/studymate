class NoteService {
  static final Map<String, String> notes = {};

  static String getNote(String courseName) {
    return notes[courseName] ?? '';
  }

  static void saveNote(String courseName, String note) {
    notes[courseName] = note;
  }
}