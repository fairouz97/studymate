class Task {
  String title;
  DateTime date;
  String status;

  Task({
    required this.title,
    required this.date,
    this.status = 'À faire',
  });
}