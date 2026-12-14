class Task {
  String title;
  DateTime date;
  String status;
  String course;
  String priority;
  String description;

  Task({
    required this.title,
    required this.date,
    this.status = 'À faire',
    this.course = '',
    this.priority = 'Moyenne',
    this.description = '',
  });
}